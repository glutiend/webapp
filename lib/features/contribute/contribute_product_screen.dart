// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:easy_localization/easy_localization.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/theme/theme.dart';
import '../../core/utils/utils.dart';
import '../../core/widgets/widgets.dart';
import '../../models/models.dart';
import '../../services/analyzer/analyzer.dart';
import '../product_detail/widgets/section_card.dart';
import 'perspective_crop_screen.dart';
import 'services/off_contribute_service.dart';
import 'services/product_ocr_service.dart';
import 'widgets/widgets.dart';

enum _PhotoSlot { front, ingredients }

class ContributeProductScreen extends StatefulWidget {
  final String barcode;
  final UserSettings userSettings;
  final bool useResponsiveWrapper;

  const ContributeProductScreen({
    super.key,
    required this.barcode,
    required this.userSettings,
    this.useResponsiveWrapper = true,
  });

  @override
  State<ContributeProductScreen> createState() =>
      _ContributeProductScreenState();
}

class _ContributeProductScreenState extends State<ContributeProductScreen> {
  final PageController _pageController = PageController();
  final ImagePicker _imagePicker = ImagePicker();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final _IngredientsHighlightController _ingredientsController =
      _IngredientsHighlightController();

  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _brandFocusNode = FocusNode();
  final FocusNode _quantityFocusNode = FocusNode();

  int _currentPage = 0;

  ContributePhotoData? _frontPhoto;
  ContributePhotoData? _ingredientsPhoto;
  Uint8List? _frontRawBytes;
  Uint8List? _ingredientsRawBytes;
  int? _frontRawWidth;
  int? _frontRawHeight;
  int? _ingredientsRawWidth;
  int? _ingredientsRawHeight;
  List<Offset>? _frontCropCorners;
  List<Offset>? _ingredientsCropCorners;
  String? _frontPhotoError;
  String? _ingredientsPhotoError;

  bool _isGlutenFree = false;
  bool _ccBySaAccepted = false;
  bool _hasOcrPrefill = false;
  int _ocrRunId = 0;
  bool _isPickingPhoto = false;
  bool _isSubmitting = false;

  final List<AllergenSelectionOption> _selectedAllergens = [];

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onFormChanged);
    _brandController.addListener(_onFormChanged);
    _ingredientsController.addListener(_onFormChanged);
  }

  @override
  void dispose() {
    _nameController.removeListener(_onFormChanged);
    _brandController.removeListener(_onFormChanged);
    _ingredientsController.removeListener(_onFormChanged);
    _nameController.dispose();
    _brandController.dispose();
    _quantityController.dispose();
    _ingredientsController.dispose();
    _nameFocusNode.dispose();
    _brandFocusNode.dispose();
    _quantityFocusNode.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _onFormChanged() {
    if (_hasOcrPrefill && _ingredientsController.text.trim().isEmpty) {
      _hasOcrPrefill = false;
    }
    if (mounted) setState(() {});
  }

  bool get _hasUnsavedChanges {
    return _frontPhoto != null ||
        _ingredientsPhoto != null ||
        _nameController.text.trim().isNotEmpty ||
        _brandController.text.trim().isNotEmpty ||
        _quantityController.text.trim().isNotEmpty ||
        _ingredientsController.text.trim().isNotEmpty ||
        _selectedAllergens.isNotEmpty ||
        _isGlutenFree;
  }

  static const Set<String> _unconditionalGlutenKeys = {
    'gluten',
    'rye',
    'spelt',
  };

  static const Set<String> _doubtfulGlutenKeys = {'barley', 'oat', 'wheat'};

  static const List<String> _deglutinatedWheatPhrases = [
    'amido di frumento deglutinato',
    'amido di grano deglutinato',
    'deglutinated wheat starch',
    'wheat starch deglutinated',
    'amidon de blé déglutiné',
    'almidón de trigo deglutenizado',
    'glutenfreie weizenstärke',
  ];

  bool _isWheatExplainedByDeglutinated(String normalizedLowerText) {
    final hasDeglutinated = _deglutinatedWheatPhrases.any(
      (p) => normalizedLowerText.contains(p),
    );
    if (!hasDeglutinated) return false;
    final sanitized = GlutenRules.sanitizeForGluten(normalizedLowerText);
    return !const [
      'frumento',
      'grano',
      'wheat',
      'blé',
      'froment',
      'trigo',
      'weizen',
      'semolina',
    ].any((k) => GlutenRules.containsKeyword(sanitized, k));
  }

  bool get _hasGlutenAllergenConflict {
    if (!_isGlutenFree) return false;
    // Allergeni dubbi come Orzo (malto d'orzo), Avena (certificata GF) e
    // Frumento (amido deglutinato) possono coesistere con l'etichetta Senza
    // Glutine e vengono verificati nello Step 4 insieme agli ingredienti.
    return _selectedAllergens.any(
      (a) => _unconditionalGlutenKeys.contains(a.canonicalKey),
    );
  }

  bool get _hasDoubtfulGlutenAllergenWarning {
    if (!_isGlutenFree) return false;
    return _selectedAllergens.any(
      (a) => _doubtfulGlutenKeys.contains(a.canonicalKey),
    );
  }

  bool get _hasDoubtfulGlutenIngredientsWarning {
    if (!_isGlutenFree) return false;
    final rawIngredients = _ingredientsController.text.trim();
    if (rawIngredients.isEmpty) return false;

    final normalizedLower = GlutenRules.normalizeOcrText(
      '$rawIngredients ${_nameController.text}',
    ).toLowerCase();
    final hasBarleyMalt =
        GlutenRules.barleyMaltPhrases.any(
          (p) => normalizedLower.contains(p.toLowerCase()),
        ) &&
        GlutenRules.isBarleyOnlyFromMalt(normalizedLower);
    final hasOats = GlutenRules.oatKeywords.any(
      (oat) => GlutenRules.containsKeyword(normalizedLower, oat),
    );
    return hasBarleyMalt ||
        hasOats ||
        _isWheatExplainedByDeglutinated(normalizedLower);
  }

  bool get _hasGlutenIngredientsConflict {
    if (!_isGlutenFree) return false;
    final ingredients = _ingredientsController.text.trim();
    if (ingredients.isEmpty) return false;

    final normalizedLower = GlutenRules.normalizeOcrText(
      '$ingredients ${_nameController.text}',
    ).toLowerCase();
    final bool allowWheatDeglutinated = _isWheatExplainedByDeglutinated(
      normalizedLower,
    );

    final effectiveAllergensForCheck = _selectedAllergens
        .where((a) => !(allowWheatDeglutinated && a.canonicalKey == 'wheat'))
        .map((a) => a.offTag)
        .toList();

    final analysis = AnalyzerService.analyzeGlutenSafety(
      name: _nameController.text.trim(),
      brand: _brandController.text.trim(),
      ingredients: ingredients,
      allergensList: effectiveAllergensForCheck,
      reportCount: 0,
      categoriesTags: const [],
      offTags: OffTags(
        labelsTags: const ['en:gluten-free'],
        allergensTags: effectiveAllergensForCheck,
        tracesTags: const [],
        ingredientsAnalysisTags: const [],
      ),
      strictMode: true,
      warnAdditives: false,
      alertLactose: false,
      preferredLanguage: widget.userSettings.preferredLanguage,
    );
    return analysis.status == GlutenSafetyStatus.nonAdatto ||
        analysis.ingredientsAnalyzed.any((i) => i.dangerLevel == 'danger');
  }

  int get _maxAllowedPage {
    final bool step1Valid =
        (_frontPhoto?.isValidResolution ?? false) &&
        (_ingredientsPhoto?.isValidResolution ?? false);
    if (!step1Valid) return 0;

    final bool step2Valid =
        _nameController.text.trim().isNotEmpty &&
        _brandController.text.trim().isNotEmpty;
    if (!step2Valid) return 1;

    if (_hasGlutenAllergenConflict) return 2;

    return 3;
  }

  bool _canAdvanceFrom(int page) {
    switch (page) {
      case 0:
        return (_frontPhoto?.isValidResolution ?? false) &&
            (_ingredientsPhoto?.isValidResolution ?? false);
      case 1:
        return _nameController.text.trim().isNotEmpty &&
            _brandController.text.trim().isNotEmpty;
      case 2:
        return !_hasGlutenAllergenConflict;
      default:
        return false;
    }
  }

  bool get _canSubmit {
    return (_frontPhoto?.isValidResolution ?? false) &&
        (_ingredientsPhoto?.isValidResolution ?? false) &&
        _nameController.text.trim().isNotEmpty &&
        _brandController.text.trim().isNotEmpty &&
        !_hasGlutenAllergenConflict &&
        _ingredientsController.text.trim().isNotEmpty &&
        !_hasGlutenIngredientsConflict &&
        _ccBySaAccepted &&
        !_isSubmitting;
  }

  String _stepTitle(int page) {
    switch (page) {
      case 0:
        return "contribute.appBar.step1Title".tr();
      case 1:
        return "contribute.appBar.step2Title".tr();
      case 2:
        return "contribute.appBar.step3Title".tr();
      case 3:
      default:
        return "contribute.appBar.step4Title".tr();
    }
  }

  Future<void> _handleBackNavigation() async {
    if (_isSubmitting) return;
    if (!_hasUnsavedChanges) {
      if (mounted) Navigator.pop(context);
      return;
    }
    await showAppConfirmDialog(
      context: context,
      icon: Icons.exit_to_app_rounded,
      title: "contribute.exitDialog.title".tr(),
      message: "contribute.exitDialog.message".tr(),
      confirmLabel: "contribute.exitDialog.confirm".tr(),
      isDestructive: true,
      onConfirm: () {
        if (mounted) Navigator.pop(context);
      },
    );
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<bool> _canUseCamera() async {
    if (kIsWeb) return false;
    if (!_imagePicker.supportsImageSource(ImageSource.camera)) return false;
    try {
      final status = await Permission.camera.status;
      return status.isGranted;
    } catch (_) {
      return false;
    }
  }

  void _removePhoto(_PhotoSlot slot) {
    setState(() {
      if (slot == _PhotoSlot.front) {
        _frontPhoto = null;
        _frontRawBytes = null;
        _frontRawWidth = null;
        _frontRawHeight = null;
        _frontCropCorners = null;
        _frontPhotoError = null;
      } else {
        _ocrRunId++;
        if (_hasOcrPrefill) {
          _ingredientsController.clear();
        }
        _ingredientsPhoto = null;
        _ingredientsRawBytes = null;
        _ingredientsRawWidth = null;
        _ingredientsRawHeight = null;
        _ingredientsCropCorners = null;
        _ingredientsPhotoError = null;
        _hasOcrPrefill = false;
      }
    });
  }

  Future<void> _pickPhoto(_PhotoSlot slot) async {
    final bool cameraAvailable = await _canUseCamera();
    if (!mounted) return;

    final ContributePhotoData? existingPhoto = slot == _PhotoSlot.front
        ? _frontPhoto
        : _ingredientsPhoto;
    final bool hasValidPhoto =
        existingPhoto != null && existingPhoto.isValidResolution;

    // Caso A (vuota) senza fotocamera disponibile/permessi: apri subito file picker
    if (!hasValidPhoto && !cameraAvailable) {
      await _acquireFromSource(slot, ImageSource.gallery);
      return;
    }

    final String slotTitle = slot == _PhotoSlot.front
        ? "contribute.step1.frontCardTitle".tr()
        : "contribute.step1.ingredientsCardTitle".tr();

    final colorScheme = context.colorScheme;
    await showModalBottomSheet<void>(
      context: context,
      isDismissible: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 500),
      builder: (sheetCtx) {
        return Container(
          decoration: BoxDecoration(
            color: sheetCtx.modalBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: colorScheme.outline.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              Text(
                slotTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 24),
              if (!hasValidPhoto) ...[
                AppPrimaryButton(
                  onPressed: () {
                    Navigator.pop(sheetCtx);
                    _acquireFromSource(slot, ImageSource.camera);
                  },
                  icon: Icons.camera_alt_outlined,
                  label: "contribute.actions.takeWithCamera".tr(),
                  fullWidth: true,
                ),
                const SizedBox(height: 12),
                AppTertiaryButton(
                  onPressed: () {
                    Navigator.pop(sheetCtx);
                    _acquireFromSource(slot, ImageSource.gallery);
                  },
                  icon: Icons.photo_library_outlined,
                  label: "contribute.actions.chooseGallery".tr(),
                  fullWidth: true,
                ),
              ] else ...[
                if (cameraAvailable) ...[
                  AppPrimaryButton(
                    onPressed: () {
                      Navigator.pop(sheetCtx);
                      _acquireFromSource(slot, ImageSource.camera);
                    },
                    icon: Icons.camera_alt_outlined,
                    label: "contribute.actions.takeNewPhoto".tr(),
                    fullWidth: true,
                  ),
                  const SizedBox(height: 12),
                  AppTertiaryButton(
                    onPressed: () {
                      Navigator.pop(sheetCtx);
                      _acquireFromSource(slot, ImageSource.gallery);
                    },
                    icon: Icons.photo_library_outlined,
                    label: "contribute.actions.chooseGallery".tr(),
                    fullWidth: true,
                  ),
                ] else
                  AppPrimaryButton(
                    onPressed: () {
                      Navigator.pop(sheetCtx);
                      _acquireFromSource(slot, ImageSource.gallery);
                    },
                    icon: Icons.photo_library_outlined,
                    label: "contribute.actions.chooseGallery".tr(),
                    fullWidth: true,
                  ),
                const SizedBox(height: 12),
                AppDestructiveActionButton(
                  onPressed: () {
                    Navigator.pop(sheetCtx);
                    _removePhoto(slot);
                  },
                  icon: Icons.delete_outline,
                  label: "contribute.actions.removePhoto".tr(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _acquireFromSource(_PhotoSlot slot, ImageSource source) async {
    if (_isPickingPhoto) return;
    _isPickingPhoto = true;

    Uint8List? bytes;
    ({int width, int height})? dims;
    try {
      final XFile? file = await _imagePicker.pickImage(
        source: source,
        preferredCameraDevice: CameraDevice.rear,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 85,
      );
      if (file == null || !mounted) return;

      bytes = await file.readAsBytes();
      dims = await _decodeImageDimensions(bytes);
    } on PlatformException catch (e) {
      if (e.code == 'already_active' || e.code == 'multiple_request') {
        return;
      }
      if (!mounted) return;
      AppSnackBar.show(
        context,
        "contribute.step1.errorPickFailed".tr(),
        isError: true,
        icon: Icons.error_outline,
      );
      return;
    } catch (_) {
      if (!mounted) return;
      AppSnackBar.show(
        context,
        "contribute.step1.errorPickFailed".tr(),
        isError: true,
        icon: Icons.error_outline,
      );
      return;
    } finally {
      _isPickingPhoto = false;
    }

    if (!mounted) return;

    if (dims == null) {
      setState(() {
        if (slot == _PhotoSlot.front) {
          _frontPhoto = null;
          _frontPhotoError = "contribute.step1.errorInvalidImage".tr();
        } else {
          _ocrRunId++;
          if (_hasOcrPrefill) {
            _ingredientsController.clear();
          }
          _ingredientsPhoto = null;
          _ingredientsPhotoError = "contribute.step1.errorInvalidImage".tr();
          _hasOcrPrefill = false;
        }
      });
      return;
    }

    if (slot == _PhotoSlot.front) {
      _frontRawBytes = bytes;
      _frontRawWidth = dims.width;
      _frontRawHeight = dims.height;
      _frontCropCorners = null;
    } else {
      _ingredientsRawBytes = bytes;
      _ingredientsRawWidth = dims.width;
      _ingredientsRawHeight = dims.height;
      _ingredientsCropCorners = null;
    }

    _applyPhotoBytes(slot, bytes, dims.width, dims.height);
  }

  Future<void> _openCropForSlot(_PhotoSlot slot) async {
    final Uint8List? sourceBytes = slot == _PhotoSlot.front
        ? (_frontRawBytes ?? _frontPhoto?.bytes)
        : (_ingredientsRawBytes ?? _ingredientsPhoto?.bytes);
    final int? sourceW = slot == _PhotoSlot.front
        ? (_frontRawWidth ?? _frontPhoto?.width)
        : (_ingredientsRawWidth ?? _ingredientsPhoto?.width);
    final int? sourceH = slot == _PhotoSlot.front
        ? (_frontRawHeight ?? _frontPhoto?.height)
        : (_ingredientsRawHeight ?? _ingredientsPhoto?.height);

    if (sourceBytes == null || sourceW == null || sourceH == null) return;

    final List<Offset>? savedCorners = slot == _PhotoSlot.front
        ? _frontCropCorners
        : _ingredientsCropCorners;

    final PerspectiveCropResult? cropResult =
        await Navigator.push<PerspectiveCropResult>(
          context,
          PageRouteBuilder<PerspectiveCropResult>(
            transitionDuration: const Duration(milliseconds: 160),
            reverseTransitionDuration: const Duration(milliseconds: 140),
            pageBuilder: (_, _, _) => PerspectiveCropScreen(
              rawImageBytes: sourceBytes,
              imageWidth: sourceW,
              imageHeight: sourceH,
              initialCorners: savedCorners,
            ),
            transitionsBuilder: (_, animation, _, child) =>
                FadeTransition(opacity: animation, child: child),
          ),
        );
    if (cropResult == null || !mounted) return;

    final dims = await _decodeImageDimensions(cropResult.bytes);
    if (!mounted || dims == null) return;

    if (slot == _PhotoSlot.front) {
      _frontCropCorners = cropResult.corners;
    } else {
      _ingredientsCropCorners = cropResult.corners;
    }

    _applyPhotoBytes(slot, cropResult.bytes, dims.width, dims.height);
  }

  void _applyPhotoBytes(
    _PhotoSlot slot,
    Uint8List bytes,
    int width,
    int height,
  ) {
    final photoData = ContributePhotoData(
      bytes: bytes,
      width: width,
      height: height,
    );

    if (!photoData.isValidResolution) {
      final errText = "contribute.step1.errorTooSmall".tr(
        namedArgs: {
          'width': width.toString(),
          'height': height.toString(),
          'minWidth': ContributePhotoData.minWidth.toString(),
          'minHeight': ContributePhotoData.minHeight.toString(),
        },
      );
      setState(() {
        if (slot == _PhotoSlot.front) {
          _frontPhoto = photoData;
          _frontPhotoError = errText;
        } else {
          _ocrRunId++;
          if (_hasOcrPrefill) {
            _ingredientsController.clear();
          }
          _ingredientsPhoto = photoData;
          _ingredientsPhotoError = errText;
          _hasOcrPrefill = false;
        }
      });
      return;
    }

    final bool canReplaceIngredients =
        _ingredientsController.text.trim().isEmpty || _hasOcrPrefill;

    int? activeOcrRunId;
    setState(() {
      if (slot == _PhotoSlot.front) {
        _frontPhoto = photoData;
        _frontPhotoError = null;
      } else {
        _ocrRunId++;
        activeOcrRunId = _ocrRunId;
        if (_hasOcrPrefill) {
          _ingredientsController.clear();
        }
        _ingredientsPhoto = photoData;
        _ingredientsPhotoError = null;
        _hasOcrPrefill = false;
      }
    });

    if (slot == _PhotoSlot.ingredients && activeOcrRunId != null) {
      unawaited(
        _runOcrPrefill(
          bytes,
          runId: activeOcrRunId!,
          canReplaceIngredients: canReplaceIngredients,
        ),
      );
    }
  }

  Future<void> _runOcrPrefill(
    Uint8List croppedBytes, {
    required int runId,
    required bool canReplaceIngredients,
  }) async {
    final result = await ProductOcrService.extractFromImageBytes(
      croppedBytes,
      preferredLanguage: widget.userSettings.preferredLanguage,
    );
    if (!mounted || runId != _ocrRunId || result == null) return;

    setState(() {
      if (result.ingredientsText.isNotEmpty && canReplaceIngredients) {
        _ingredientsController.text = result.ingredientsText;
        _hasOcrPrefill = true;
      }
      for (final alg in result.detectedAllergens) {
        if (!_selectedAllergens.any(
          (e) => e.canonicalKey == alg.canonicalKey,
        )) {
          _selectedAllergens.add(alg);
        }
      }
    });
  }

  Future<({int width, int height})?> _decodeImageDimensions(
    Uint8List bytes,
  ) async {
    try {
      final ui.Codec codec = await ui.instantiateImageCodec(bytes);
      final ui.FrameInfo frame = await codec.getNextFrame();
      final int w = frame.image.width;
      final int h = frame.image.height;
      frame.image.dispose();
      codec.dispose();
      return (width: w, height: h);
    } catch (_) {
      return null;
    }
  }

  Future<void> _openAllergenSheet() async {
    final selectedKeys = _selectedAllergens.map((e) => e.canonicalKey).toSet();
    final chosen = await showContributeAllergenSheet(
      context: context,
      preferredLanguage: widget.userSettings.preferredLanguage,
      alreadySelectedKeys: selectedKeys,
    );
    if (chosen != null && mounted) {
      setState(() {
        if (!_selectedAllergens.any(
          (a) => a.canonicalKey == chosen.canonicalKey,
        )) {
          _selectedAllergens.add(chosen);
        }
      });
    }
  }

  Future<void> _submitProduct() async {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();

    setState(() => _isSubmitting = true);

    try {
      final updatedProduct = await OffContributeService.submitAndReloadProduct(
        barcode: widget.barcode,
        productName: _nameController.text.trim(),
        brands: _brandController.text.trim(),
        quantity: _quantityController.text.trim(),
        ingredientsText: _ingredientsController.text.trim(),
        allergensAndTraces: _selectedAllergens.map((a) => a.offTag).toList(),
        isGlutenFree: _isGlutenFree,
        ccBySaAccepted: _ccBySaAccepted,
        frontImageBytes: _frontPhoto!.bytes,
        ingredientsImageBytes: _ingredientsPhoto!.bytes,
        userSettings: widget.userSettings,
      );

      if (!mounted) return;
      AppSnackBar.show(
        context,
        "contribute.messages.success".tr(),
        icon: Icons.check_circle_outline,
      );
      Navigator.pop(context, updatedProduct);
    } on ContributeException catch (e) {
      if (!mounted) return;
      final String msgKey = switch (e.type) {
        ContributeErrorType.unauthorized =>
          "contribute.messages.errorUnauthorized",
        ContributeErrorType.conflict => "contribute.messages.errorConflict",
        ContributeErrorType.rateLimited =>
          "contribute.messages.errorRateLimited",
        ContributeErrorType.network => "contribute.messages.errorNetwork",
        ContributeErrorType.generic => "contribute.messages.errorGeneric",
      };
      AppSnackBar.show(
        context,
        msgKey.tr(),
        isError: true,
        icon: Icons.error_outline,
      );
    } catch (_) {
      if (!mounted) return;
      AppSnackBar.show(
        context,
        "contribute.messages.errorGeneric".tr(),
        isError: true,
        icon: Icons.error_outline,
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  InputDecoration _buildInputDecoration(
    ColorScheme colorScheme, {
    required String hint,
    Color? borderColor,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: borderColor != null
          ? BorderSide(color: borderColor, width: 1.5)
          : BorderSide.none,
    );
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: colorScheme.textTertiary),
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest,
      border: border,
      enabledBorder: border,
      focusedBorder: border,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  Widget _buildProgressBar(ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Row(
        children: List.generate(4, (index) {
          final bool active = index <= _currentPage;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: index < 3 ? 6 : 0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                height: 4,
                decoration: BoxDecoration(
                  color: active
                      ? colorScheme.primary
                      : colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBarcodePill(ColorScheme colorScheme) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.qr_code, size: 16, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: 8),
            SelectableText(
              widget.barcode,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter({required int page}) {
    if (page == 0) {
      return SizedBox(
        height: 50,
        width: double.infinity,
        child: AppPrimaryButton(
          onPressed: _canAdvanceFrom(0) ? () => _goToPage(1) : null,
          label: "contribute.actions.continue".tr(),
          fullWidth: true,
        ),
      );
    }

    if (page == 1 || page == 2) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 50,
            width: double.infinity,
            child: AppPrimaryButton(
              onPressed: _canAdvanceFrom(page)
                  ? () => _goToPage(page + 1)
                  : null,
              label: "contribute.actions.continue".tr(),
              fullWidth: true,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: AppTextButton(
              onPressed: () => _goToPage(page - 1),
              label: "contribute.actions.back".tr(),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 50,
          width: double.infinity,
          child: AppPrimaryButton(
            onPressed: _canSubmit ? _submitProduct : null,
            isLoading: _isSubmitting,
            label: "contribute.actions.saveProduct".tr(),
            fullWidth: true,
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: AppTextButton(
            onPressed: _isSubmitting ? null : () => _goToPage(2),
            label: "contribute.actions.back".tr(),
          ),
        ),
      ],
    );
  }

  Widget _buildSlide1(ColorScheme colorScheme) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "contribute.step1.title".tr(),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "contribute.step1.privacyReminder".tr(),
                  style: TextStyle(
                    fontSize: 14,
                    color: colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                ContributePhotoCard(
                  title: "contribute.step1.frontCardTitle".tr(),
                  subtitle: "contribute.step1.frontCardSubtitle".tr(),
                  isFrontSlot: true,
                  photo: _frontPhoto,
                  errorMessage: _frontPhotoError,
                  onTap: () => _pickPhoto(_PhotoSlot.front),
                  onImageTap: () {
                    if (_frontPhoto == null) return;
                    showContributeImageFullscreenDialog(
                      context: context,
                      imageBytes: _frontPhoto!.bytes,
                      title: "contribute.step1.frontCardTitle".tr(),
                    );
                  },
                  onCropTap: () => _openCropForSlot(_PhotoSlot.front),
                  onMoreTap: () => _pickPhoto(_PhotoSlot.front),
                ),
                const SizedBox(height: 16),
                ContributePhotoCard(
                  title: "contribute.step1.ingredientsCardTitle".tr(),
                  subtitle: "contribute.step1.ingredientsCardSubtitle".tr(),
                  isFrontSlot: false,
                  photo: _ingredientsPhoto,
                  errorMessage: _ingredientsPhotoError,
                  onTap: () => _pickPhoto(_PhotoSlot.ingredients),
                  onImageTap: () {
                    if (_ingredientsPhoto == null) return;
                    showContributeImageFullscreenDialog(
                      context: context,
                      imageBytes: _ingredientsPhoto!.bytes,
                      title: "contribute.step1.ingredientsCardTitle".tr(),
                    );
                  },
                  onCropTap: () => _openCropForSlot(_PhotoSlot.ingredients),
                  onMoreTap: () => _pickPhoto(_PhotoSlot.ingredients),
                ),
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: _buildFooter(page: 0),
          ),
        ),
      ],
    );
  }

  Widget _buildInlineFeedback({
    required bool visible,
    required String message,
    required bool isWarning,
    required ColorScheme colorScheme,
    double topPadding = 10,
  }) {
    final fgColor = isWarning
        ? colorScheme.statusUncertainSolid
        : colorScheme.error;

    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: visible
          ? Padding(
              padding: EdgeInsets.only(top: topPadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isWarning
                        ? Icons.warning_amber_rounded
                        : Icons.error_outline_rounded,
                    size: 16,
                    color: fgColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      message,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: fgColor,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildScrollableStep({
    required BuildContext context,
    required List<Widget> children,
    required Widget footer,
  }) {
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    return CustomScrollView(
      physics: const ClampingScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 5 + bottomInset),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ...children,
                const Spacer(),
                const SizedBox(height: 16),
                footer,
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _step2FeedbackMessage({required bool hasError}) {
    if (hasError) {
      if (_hasGlutenAllergenConflict && _hasGlutenIngredientsConflict) {
        return "contribute.messages.glutenFreeConflictStep2Both".tr();
      }
      if (_hasGlutenAllergenConflict) {
        return "contribute.messages.glutenFreeConflictStep2Allergens".tr();
      }
      return "contribute.messages.glutenFreeConflictStep2Ingredients".tr();
    }
    if (_hasDoubtfulGlutenAllergenWarning &&
        _hasDoubtfulGlutenIngredientsWarning) {
      return "contribute.messages.glutenFreeWarningStep2Both".tr();
    }
    if (_hasDoubtfulGlutenAllergenWarning) {
      return "contribute.messages.glutenFreeWarningStep2Allergens".tr();
    }
    return "contribute.messages.glutenFreeWarningStep2Ingredients".tr();
  }

  Widget _buildSlide2(ColorScheme colorScheme) {
    final bool hasStep2Error =
        _hasGlutenAllergenConflict || _hasGlutenIngredientsConflict;
    final bool hasStep2Warning =
        !hasStep2Error &&
        (_hasDoubtfulGlutenAllergenWarning ||
            _hasDoubtfulGlutenIngredientsWarning);
    final Color? gfTileBorderColor = hasStep2Error
        ? colorScheme.error
        : hasStep2Warning
        ? colorScheme.statusUncertainSolid
        : null;

    return _buildScrollableStep(
      context: context,
      footer: _buildFooter(page: 1),
      children: [
        ContributePhotoPreviewBanner(
          photo: _frontPhoto,
          onTap: () {
            if (_frontPhoto == null) return;
            showContributeImageFullscreenDialog(
              context: context,
              imageBytes: _frontPhoto!.bytes,
              title: "contribute.step1.frontCardTitle".tr(),
              onBackToPhotos: () => _goToPage(0),
            );
          },
        ),
        const SizedBox(height: 16),
        _buildBarcodePill(colorScheme),
        const SizedBox(height: 20),
        SectionCard(
          title: "contribute.step2.detailsCardTitle".tr(),
          icon: Icons.edit_note_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "contribute.step2.productNameLabel".tr(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                focusNode: _nameFocusNode,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _brandFocusNode.requestFocus(),
                textCapitalization: TextCapitalization.sentences,
                style: TextStyle(fontSize: 15, color: colorScheme.onSurface),
                decoration: _buildInputDecoration(
                  colorScheme,
                  hint: "contribute.step2.productNameHint".tr(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "contribute.step2.brandLabel".tr(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _brandController,
                          focusNode: _brandFocusNode,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => _quantityFocusNode.requestFocus(),
                          textCapitalization: TextCapitalization.words,
                          style: TextStyle(
                            fontSize: 15,
                            color: colorScheme.onSurface,
                          ),
                          decoration: _buildInputDecoration(
                            colorScheme,
                            hint: "contribute.step2.brandHint".tr(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "contribute.step2.quantityLabel".tr(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _quantityController,
                          focusNode: _quantityFocusNode,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _quantityFocusNode.unfocus(),
                          style: TextStyle(
                            fontSize: 15,
                            color: colorScheme.onSurface,
                          ),
                          decoration: _buildInputDecoration(
                            colorScheme,
                            hint: "contribute.step2.quantityHint".tr(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AppSelectableTile(
          icon: Icons.verified_outlined,
          title: "contribute.step2.gfSwitchTitle".tr(),
          subtitle: "contribute.step2.gfSwitchSubtitle".tr(),
          checked: _isGlutenFree,
          borderColor: gfTileBorderColor,
          onChanged: (val) => setState(() => _isGlutenFree = val),
        ),
        _buildInlineFeedback(
          visible: hasStep2Error || hasStep2Warning,
          message: _step2FeedbackMessage(hasError: hasStep2Error),
          isWarning: !hasStep2Error,
          colorScheme: colorScheme,
        ),
      ],
    );
  }

  Widget _buildSlide3(ColorScheme colorScheme) {
    final bool hasError = _hasGlutenAllergenConflict;
    final bool hasWarning = !hasError && _hasDoubtfulGlutenAllergenWarning;

    return _buildScrollableStep(
      context: context,
      footer: _buildFooter(page: 2),
      children: [
        ContributePhotoPreviewBanner(
          photo: _ingredientsPhoto,
          onTap: () {
            if (_ingredientsPhoto == null) return;
            showContributeImageFullscreenDialog(
              context: context,
              imageBytes: _ingredientsPhoto!.bytes,
              title: "contribute.step1.ingredientsCardTitle".tr(),
              onBackToPhotos: () => _goToPage(0),
            );
          },
        ),
        const SizedBox(height: 20),
        SectionCard(
          title: "contribute.step3.allergensCardTitle".tr(),
          icon: Icons.coronavirus,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._selectedAllergens.map((alg) {
                    final bool isAllergenError =
                        _isGlutenFree &&
                        _unconditionalGlutenKeys.contains(alg.canonicalKey);
                    final bool isAllergenWarning =
                        _isGlutenFree &&
                        !isAllergenError &&
                        _doubtfulGlutenKeys.contains(alg.canonicalKey);
                    final Color? chipBorderColor = isAllergenError
                        ? colorScheme.error
                        : isAllergenWarning
                        ? colorScheme.statusUncertainSolid
                        : null;

                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(24),
                        border: chipBorderColor != null
                            ? Border.all(color: chipBorderColor, width: 1.5)
                            : null,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            alg.displayLabel,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedAllergens.removeWhere(
                                  (e) => e.canonicalKey == alg.canonicalKey,
                                );
                              });
                            },
                            child: Icon(
                              Icons.close,
                              size: 15,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  AppOutlinedPillButton(
                    onPressed: _openAllergenSheet,
                    label: "contribute.step3.addAllergen".tr(),
                  ),
                ],
              ),
              _buildInlineFeedback(
                visible: hasError || hasWarning,
                message: hasError
                    ? "contribute.messages.glutenFreeConflictAllergens".tr()
                    : "contribute.messages.glutenFreeWarningAllergens".tr(),
                isWarning: !hasError,
                colorScheme: colorScheme,
                topPadding: 12,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SectionCard(
          title: "contribute.step3.infoCardTitle".tr(),
          icon: Icons.info_outline,
          isCaution: true,
          child: Text(
            "contribute.step3.infoCardBody".tr(),
            style: TextStyle(
              fontSize: 14,
              color: colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSlide4(ColorScheme colorScheme) {
    _ingredientsController.isGlutenFree = _isGlutenFree;
    final bool hasError = _hasGlutenIngredientsConflict;
    final bool hasWarning = !hasError && _hasDoubtfulGlutenIngredientsWarning;
    final Color? fieldBorderColor = hasError
        ? colorScheme.error
        : hasWarning
        ? colorScheme.statusUncertainSolid
        : null;

    return _buildScrollableStep(
      context: context,
      footer: _buildFooter(page: 3),
      children: [
        ContributePhotoPreviewBanner(
          photo: _ingredientsPhoto,
          onTap: () {
            if (_ingredientsPhoto == null) return;
            showContributeImageFullscreenDialog(
              context: context,
              imageBytes: _ingredientsPhoto!.bytes,
              title: "contribute.step1.ingredientsCardTitle".tr(),
              onBackToPhotos: () => _goToPage(0),
            );
          },
        ),
        const SizedBox(height: 20),
        SectionCard(
          title: "contribute.step4.ingredientsCardTitle".tr(),
          icon: Icons.receipt_long_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: _hasOcrPrefill
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text.rich(
                          TextSpan(
                            style: TextStyle(
                              fontSize: 13,
                              color: colorScheme.onSurfaceVariant,
                              height: 1.4,
                            ),
                            children: [
                              TextSpan(
                                text: "contribute.step4.ocrPrefillPre".tr(),
                              ),
                              TextSpan(
                                text: "contribute.step4.ocrPrefillBold1".tr(),
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                              TextSpan(
                                text: "contribute.step4.ocrPrefillMid".tr(),
                              ),
                              TextSpan(
                                text: "contribute.step4.ocrPrefillBold2".tr(),
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                              TextSpan(
                                text: "contribute.step4.ocrPrefillPost".tr(),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              TextField(
                controller: _ingredientsController,
                minLines: 4,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                style: TextStyle(
                  fontSize: 15,
                  color: colorScheme.onSurface,
                  height: 1.45,
                ),
                decoration: _buildInputDecoration(
                  colorScheme,
                  hint: "contribute.step4.ingredientsHint".tr(),
                  borderColor: fieldBorderColor,
                ),
              ),
              _buildInlineFeedback(
                visible: hasError || hasWarning,
                message: hasError
                    ? "contribute.messages.glutenFreeConflictIngredients".tr()
                    : "contribute.messages.glutenFreeWarningIngredients".tr(),
                isWarning: !hasError,
                colorScheme: colorScheme,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AppConsentTile(
          checked: _ccBySaAccepted,
          onChanged: (val) => setState(() => _ccBySaAccepted = val),
          child: Text(
            "contribute.step4.consentCheckbox".tr(),
            style: TextStyle(
              fontSize: 13,
              color: colorScheme.onSurface,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final scaffold = PopScope(
      canPop: !_hasUnsavedChanges && !_isSubmitting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _handleBackNavigation();
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, color: colorScheme.onSurface),
            onPressed: _handleBackNavigation,
          ),
          title: Text(
            _stepTitle(_currentPage),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurface,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    "contribute.appBar.stepCounter".tr(
                      namedArgs: {
                        'current': (_currentPage + 1).toString(),
                        'total': '4',
                      },
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(14),
            child: _buildProgressBar(colorScheme),
          ),
        ),
        body: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              physics: const PageScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              itemCount: _maxAllowedPage + 1,
              onPageChanged: (idx) {
                FocusScope.of(context).unfocus();
                setState(() => _currentPage = idx);
              },
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return _buildSlide1(colorScheme);
                  case 1:
                    return _buildSlide2(colorScheme);
                  case 2:
                    return _buildSlide3(colorScheme);
                  case 3:
                  default:
                    return _buildSlide4(colorScheme);
                }
              },
            ),
            // Guard sui bordi estremi sinistro/destro (20 px) per evitare che
            // il PageView intercetti lo swipe di sistema "Indietro" da bordo schermo.
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 20,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onHorizontalDragStart: (_) {},
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 20,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onHorizontalDragStart: (_) {},
              ),
            ),
          ],
        ),
      ),
    );

    if (widget.useResponsiveWrapper) {
      return ResponsiveMaxCardWidth(child: scaffold);
    }
    return scaffold;
  }
}

enum _IngredientHighlightLevel { warning, error }

class _IngredientsHighlightController extends TextEditingController {
  bool isGlutenFree = false;

  static const List<String> _deglutinatedPhrases =
      _ContributeProductScreenState._deglutinatedWheatPhrases;

  static String _lengthPreservingNormalize(String input) {
    return input
        .replaceAll('’', "'")
        .replaceAll('‘', "'")
        .replaceAll('`', "'")
        .toLowerCase();
  }

  static bool _overlaps(int start, int end, int otherStart, int otherEnd) {
    return start < otherEnd && otherStart < end;
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final String rawText = text;
    if (!isGlutenFree || rawText.isEmpty) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }

    final String lower = _lengthPreservingNormalize(rawText);
    final protectedRanges = <({int start, int end})>[];
    final warningRanges = <({int start, int end})>[];
    final errorRanges = <({int start, int end})>[];

    // 1. Frasi deglutinate: evidenziate in ambra (warning) e protette dal rosso.
    for (final phrase in _deglutinatedPhrases) {
      final normPhrase = _lengthPreservingNormalize(phrase);
      if (normPhrase.isEmpty) continue;
      final regex = RegExp(RegExp.escape(normPhrase), caseSensitive: false);
      for (final m in regex.allMatches(lower)) {
        warningRanges.add((start: m.start, end: m.end));
      }
    }

    // 2. Frasi sicure multilingua (es. "senza glutine", "grano saraceno") e tracce.
    //    Escludiamo quelle che si sovrappongono alle frasi deglutinate (già warning).
    for (final range in GlutenRules.findProtectedHighlightRanges(rawText)) {
      final isDeglutinated = warningRanges.any(
        (w) => _overlaps(range.start, range.end, w.start, w.end),
      );
      if (!isDeglutinated) {
        protectedRanges.add(range);
      }
    }
    for (final trace in GlutenRules.traceKeywords) {
      final normTrace = _lengthPreservingNormalize(trace);
      if (normTrace.isEmpty) continue;
      final regex = RegExp(RegExp.escape(normTrace), caseSensitive: false);
      for (final m in regex.allMatches(lower)) {
        protectedRanges.add((start: m.start, end: m.end));
      }
    }

    // 3. Malto d'orzo: warning in ambra solo se l'orzo deriva esclusivamente dal malto.
    final bool onlyMaltBarley = GlutenRules.isBarleyOnlyFromMalt(lower);
    if (onlyMaltBarley) {
      for (final phrase in GlutenRules.barleyMaltPhrases) {
        final normPhrase = _lengthPreservingNormalize(phrase);
        if (normPhrase.isEmpty) continue;
        final regex = RegExp(RegExp.escape(normPhrase), caseSensitive: false);
        for (final m in regex.allMatches(lower)) {
          warningRanges.add((start: m.start, end: m.end));
        }
      }
    }

    // 4. Avena: sempre warning (può essere certificata senza glutine).
    for (final oat in GlutenRules.oatKeywords) {
      for (final m in GlutenRules.keywordRegex(oat).allMatches(lower)) {
        final isProtected = protectedRanges.any(
          (p) => _overlaps(m.start, m.end, p.start, p.end),
        );
        if (!isProtected) {
          warningRanges.add((start: m.start, end: m.end));
        }
      }
    }

    // 5. Cereali/glutine pericolosi: rosso (error) se non protetti né già in warning.
    for (final kw in GlutenRules.dangerKeywords) {
      for (final m in GlutenRules.keywordRegex(kw).allMatches(lower)) {
        final skip =
            protectedRanges.any(
              (p) => _overlaps(m.start, m.end, p.start, p.end),
            ) ||
            warningRanges.any((w) => _overlaps(m.start, m.end, w.start, w.end));
        if (!skip) {
          errorRanges.add((start: m.start, end: m.end));
        }
      }
    }

    // Unisce gli intervalli attivi evitando sovrapposizioni (error ha priorità su warning
    // se entrambi dovessero combaciare sullo stesso punto residuo).
    final candidates =
        <({int start, int end, _IngredientHighlightLevel level})>[
          ...errorRanges.map(
            (r) => (
              start: r.start,
              end: r.end,
              level: _IngredientHighlightLevel.error,
            ),
          ),
          ...warningRanges.map(
            (r) => (
              start: r.start,
              end: r.end,
              level: _IngredientHighlightLevel.warning,
            ),
          ),
        ]..sort((a, b) {
          final cmp = a.start.compareTo(b.start);
          if (cmp != 0) return cmp;
          if (a.level != b.level) {
            return a.level == _IngredientHighlightLevel.error ? -1 : 1;
          }
          return (b.end - b.start).compareTo(a.end - a.start);
        });

    final merged = <({int start, int end, _IngredientHighlightLevel level})>[];
    for (final c in candidates) {
      if (merged.isEmpty) {
        merged.add(c);
        continue;
      }
      final last = merged.last;
      if (c.start < last.end) {
        // Estende solo se il nuovo intervallo va oltre e ha stessa gravità,
        // altrimenti mantiene il tratto più prioritario già inserito.
        continue;
      }
      merged.add(c);
    }

    if (merged.isEmpty) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }

    final colorScheme = context.colorScheme;
    final TextStyle? errorStyle = style?.copyWith(color: colorScheme.error);
    final TextStyle? warningStyle = style?.copyWith(
      color: colorScheme.statusUncertainSolid,
    );

    final bool hasComposing =
        withComposing &&
        value.isComposingRangeValid &&
        value.composing.start >= 0 &&
        value.composing.end <= rawText.length;

    TextStyle? styleForRange(
      int start,
      int end,
      _IngredientHighlightLevel? lv,
    ) {
      TextStyle? base = switch (lv) {
        _IngredientHighlightLevel.error => errorStyle,
        _IngredientHighlightLevel.warning => warningStyle,
        null => style,
      };
      if (hasComposing &&
          _overlaps(start, end, value.composing.start, value.composing.end)) {
        base = base?.merge(
          const TextStyle(decoration: TextDecoration.underline),
        );
      }
      return base;
    }

    final children = <TextSpan>[];
    int cursor = 0;

    void addSegment(int start, int end, _IngredientHighlightLevel? lv) {
      if (start >= end) return;
      if (!hasComposing ||
          !_overlaps(start, end, value.composing.start, value.composing.end)) {
        children.add(
          TextSpan(
            text: rawText.substring(start, end),
            style: styleForRange(start, end, lv),
          ),
        );
        return;
      }
      // Spezza lungo il range di composing per mantenere la sottolineatura IME attiva.
      final int cStart = value.composing.start.clamp(start, end);
      final int cEnd = value.composing.end.clamp(start, end);
      if (start < cStart) {
        children.add(
          TextSpan(
            text: rawText.substring(start, cStart),
            style: lv == null
                ? style
                : (lv == _IngredientHighlightLevel.error
                      ? errorStyle
                      : warningStyle),
          ),
        );
      }
      if (cStart < cEnd) {
        children.add(
          TextSpan(
            text: rawText.substring(cStart, cEnd),
            style: styleForRange(cStart, cEnd, lv),
          ),
        );
      }
      if (cEnd < end) {
        children.add(
          TextSpan(
            text: rawText.substring(cEnd, end),
            style: lv == null
                ? style
                : (lv == _IngredientHighlightLevel.error
                      ? errorStyle
                      : warningStyle),
          ),
        );
      }
    }

    for (final span in merged) {
      if (span.start > cursor) {
        addSegment(cursor, span.start, null);
      }
      addSegment(span.start, span.end, span.level);
      cursor = span.end;
    }
    if (cursor < rawText.length) {
      addSegment(cursor, rawText.length, null);
    }

    return TextSpan(style: style, children: children);
  }
}
