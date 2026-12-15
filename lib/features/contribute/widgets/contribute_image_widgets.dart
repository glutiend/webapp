// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

class ContributePhotoData {
  final Uint8List bytes;
  final int width;
  final int height;

  const ContributePhotoData({
    required this.bytes,
    required this.width,
    required this.height,
  });

  static const int minWidth = 640;
  static const int minHeight = 160;

  bool get isValidResolution => width >= minWidth && height >= minHeight;
}

/// Visualizzazione foto senza bande vuote né ritagli:
/// sfondo sfocato in BoxFit.cover + scrim, con immagine nitida centrata in BoxFit.contain.
class BlurredCoverPhotoView extends StatelessWidget {
  final Uint8List bytes;

  const BlurredCoverPhotoView({super.key, required this.bytes});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          ImageFiltered(
            imageFilter: ui.ImageFilter.blur(
              sigmaX: 18,
              sigmaY: 18,
              tileMode: ui.TileMode.clamp,
            ),
            child: Image.memory(
              bytes,
              fit: BoxFit.cover,
            ),
          ),
          Container(color: colorScheme.scrim.withValues(alpha: 0.22)),
          Center(
            child: Image.memory(
              bytes,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}

class ContributePhotoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isFrontSlot;
  final ContributePhotoData? photo;
  final String? errorMessage;
  final VoidCallback onTap;
  final VoidCallback? onImageTap;
  final VoidCallback? onCropTap;
  final VoidCallback? onMoreTap;

  const ContributePhotoCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isFrontSlot,
    required this.photo,
    required this.errorMessage,
    required this.onTap,
    this.onImageTap,
    this.onCropTap,
    this.onMoreTap,
  });

  Widget _buildSlotIcon(ColorScheme colorScheme) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: colorScheme.iconCirclePrimaryBg,
        shape: BoxShape.circle,
      ),
      child: Icon(
        isFrontSlot
            ? Icons.inventory_2_outlined
            : Icons.receipt_long_outlined,
        size: 28,
        color: colorScheme.primary,
      ),
    );
  }

  Widget _buildLoadedCardContent(
    BuildContext context,
    ColorScheme colorScheme, {
    required bool showImage,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Area superiore: immagine pulita senza barra scura sovrapposta
        ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(23),
          ),
          child: showImage && photo != null
              ? Material(
                  color: colorScheme.surfaceContainerHighest,
                  child: InkWell(
                    onTap: onImageTap,
                    child: SizedBox(
                      height: 134,
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          BlurredCoverPhotoView(bytes: photo!.bytes),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.surface.withValues(
                                  alpha: 0.9,
                                ),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.zoom_out_map_rounded,
                                    size: 16,
                                    color: colorScheme.onSurface,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "contribute.actions.tapToExpand".tr(),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: colorScheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : const SizedBox(height: 134, width: double.infinity),
        ),
        // Footer inferiore snello (stile M4)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              AppPrimaryButton(
                onPressed: showImage ? onCropTap : null,
                icon: Icons.crop_rounded,
                label: "contribute.crop.action".tr(),
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: showImage ? onMoreTap : null,
                style: OutlinedButton.styleFrom(
                  foregroundColor: colorScheme.buttonTertiaryFg,
                  side: BorderSide(
                    color: colorScheme.buttonTertiaryBorder,
                    width: 1.5,
                  ),
                  minimumSize: const Size(34, 34),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: EdgeInsets.zero,
                  shape: const CircleBorder(),
                ),
                child: const Icon(
                  Icons.more_vert_rounded,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final bool hasValidPhoto = photo != null && photo!.isValidResolution;
    final bool hasError = errorMessage != null && errorMessage!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard.primary(
          onTap: hasValidPhoto ? null : onTap,
          borderRadius: 24,
          borderColor: hasError ? colorScheme.error : null,
          padding: EdgeInsets.zero,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Entrambi i layout partecipano sempre alla misura dello Stack:
              // zero layout shift e altezza identica al millimetro tra vuoto e caricato.
              Visibility(
                visible: hasValidPhoto,
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: _buildLoadedCardContent(
                  context,
                  colorScheme,
                  showImage: hasValidPhoto,
                ),
              ),
              Visibility(
                visible: !hasValidPhoto,
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSlotIcon(colorScheme),
                        const SizedBox(height: 10),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: colorScheme.onSurfaceVariant,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 14),
                        AppPrimaryButton(
                          onPressed: onTap,
                          icon: Icons.add_rounded,
                          label: "contribute.step1.addPhotoButton".tr(),
                          fontSize: 13.5,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline, size: 16, color: colorScheme.error),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    errorMessage!,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: colorScheme.error,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class ContributePhotoPreviewBanner extends StatelessWidget {
  final ContributePhotoData? photo;
  final VoidCallback onTap;
  final double height;

  const ContributePhotoPreviewBanner({
    super.key,
    required this.photo,
    required this.onTap,
    this.height = 220,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    if (photo == null) {
      return const SizedBox.shrink();
    }

    return AppCard.primary(
      onTap: onTap,
      borderRadius: 24,
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            BlurredCoverPhotoView(bytes: photo!.bytes),
            Positioned(
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surface.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.zoom_out_map_rounded,
                      size: 16,
                      color: colorScheme.onSurface,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "contribute.actions.tapToExpand".tr(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showContributeImageFullscreenDialog({
  required BuildContext context,
  required Uint8List imageBytes,
  required String title,
  required Future<void> Function() onReplacePhoto,
}) {
  return showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.9),
    builder: (dialogCtx) {
      return Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(dialogCtx),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: InteractiveViewer(
                  minScale: 1.0,
                  maxScale: 5.0,
                  child: Center(
                    child: Image.memory(
                      imageBytes,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: Row(
                  children: [
                    Expanded(
                      child: AppTertiaryButton(
                        onPressed: () {
                          Navigator.pop(dialogCtx);
                          onReplacePhoto();
                        },
                        icon: Icons.photo_camera_outlined,
                        label: "contribute.actions.replacePhoto".tr(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppPrimaryButton(
                        onPressed: () => Navigator.pop(dialogCtx),
                        label: "contribute.actions.closePreview".tr(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
