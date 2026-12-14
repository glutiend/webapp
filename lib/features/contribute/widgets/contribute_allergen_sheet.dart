// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../core/theme/theme.dart';
import '../../../services/analyzer/allergen_canonicalizer.dart';

class AllergenSelectionOption {
  final String canonicalKey;
  final String displayLabel;
  final String offTag;
  final List<String> searchTerms;

  const AllergenSelectionOption({
    required this.canonicalKey,
    required this.displayLabel,
    required this.offTag,
    required this.searchTerms,
  });

  static String canonicalToOffTag(String canonical) {
    switch (canonical) {
      case 'egg':
        return 'en:eggs';
      case 'peanut':
        return 'en:peanuts';
      case 'nut':
        return 'en:nuts';
      case 'soy':
        return 'en:soybeans';
      case 'sesame':
        return 'en:sesame-seeds';
      case 'crustacean':
        return 'en:crustaceans';
      case 'mollusc':
        return 'en:molluscs';
      case 'sulphite':
        return 'en:sulphur-dioxide-and-sulphites';
      case 'brazil_nut':
        return 'en:brazil-nuts';
      default:
        return 'en:${canonical.replaceAll('_', '-')}';
    }
  }

  static AllergenSelectionOption? fromCanonical(
    String canonicalKey,
    String preferredLanguage,
  ) {
    final langMap = AllergenCanonicalizer.allergenDisplayNames[canonicalKey];
    if (langMap == null) return null;
    final String effectiveLang =
        ['it', 'en', 'de', 'fr', 'es'].contains(preferredLanguage)
        ? preferredLanguage
        : 'en';
    final label = langMap[effectiveLang] ?? langMap['en'] ?? canonicalKey;
    return AllergenSelectionOption(
      canonicalKey: canonicalKey,
      displayLabel: label,
      offTag: canonicalToOffTag(canonicalKey),
      searchTerms: [canonicalKey.toLowerCase(), label.toLowerCase()],
    );
  }
}

Future<AllergenSelectionOption?> showContributeAllergenSheet({
  required BuildContext context,
  required String preferredLanguage,
  required Set<String> alreadySelectedKeys,
}) {
  return showModalBottomSheet<AllergenSelectionOption>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    useRootNavigator: false,
    constraints: const BoxConstraints(maxWidth: 500),
    backgroundColor: Colors.transparent,
    builder: (sheetCtx) {
      return _ContributeAllergenSheetContent(
        preferredLanguage: preferredLanguage,
        alreadySelectedKeys: alreadySelectedKeys,
      );
    },
  );
}

class _ContributeAllergenSheetContent extends StatefulWidget {
  final String preferredLanguage;
  final Set<String> alreadySelectedKeys;

  const _ContributeAllergenSheetContent({
    required this.preferredLanguage,
    required this.alreadySelectedKeys,
  });

  @override
  State<_ContributeAllergenSheetContent> createState() =>
      _ContributeAllergenSheetContentState();
}

class _ContributeAllergenSheetContentState
    extends State<_ContributeAllergenSheetContent> {
  final TextEditingController _searchController = TextEditingController();
  late final List<AllergenSelectionOption> _allOptions;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _allOptions = _buildOptions(widget.preferredLanguage);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  static String _canonicalToOffTag(String canonical) =>
      AllergenSelectionOption.canonicalToOffTag(canonical);

  static List<AllergenSelectionOption> _buildOptions(String lang) {
    final String effectiveLang =
        ['it', 'en', 'de', 'fr', 'es'].contains(lang) ? lang : 'en';

    final List<AllergenSelectionOption> result = [];
    for (final entry in AllergenCanonicalizer.allergenDisplayNames.entries) {
      final canonical = entry.key;
      final langMap = entry.value;
      final label = langMap[effectiveLang] ?? langMap['en'] ?? canonical;
      final terms = <String>{
        canonical.toLowerCase(),
        ...langMap.values.map((v) => v.toLowerCase()),
        ...AllergenCanonicalizer.allergenCanonical.entries
            .where((e) => e.value == canonical)
            .map((e) => e.key.toLowerCase()),
      }.toList();

      result.add(
        AllergenSelectionOption(
          canonicalKey: canonical,
          displayLabel: label,
          offTag: _canonicalToOffTag(canonical),
          searchTerms: terms,
        ),
      );
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final trimmedQuery = _query.trim().toLowerCase();

    final filtered = _allOptions.where((opt) {
      if (widget.alreadySelectedKeys.contains(opt.canonicalKey)) {
        return false;
      }
      if (trimmedQuery.isEmpty) return true;
      return opt.searchTerms.any((term) => term.contains(trimmedQuery));
    }).toList();

    final bool showCustomOption =
        trimmedQuery.isNotEmpty &&
        !widget.alreadySelectedKeys.contains(trimmedQuery) &&
        !filtered.any(
          (o) =>
              o.displayLabel.toLowerCase() == trimmedQuery ||
              o.canonicalKey == trimmedQuery,
        );

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.78,
        ),
        decoration: BoxDecoration(
          color: context.modalBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 5,
                margin: const EdgeInsets.only(top: 16, bottom: 20),
                decoration: BoxDecoration(
                  color: colorScheme.outline.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "contribute.step3.sheetTitle".tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                  letterSpacing: -0.3,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "contribute.step3.sheetSubtitle".tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.5,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (val) => setState(() => _query = val),
                style: TextStyle(fontSize: 15, color: colorScheme.onSurface),
                decoration: InputDecoration(
                  hintText: "contribute.step3.searchHint".tr(),
                  hintStyle: TextStyle(color: colorScheme.textTertiary),
                  prefixIcon: Icon(
                    Icons.search,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            Icons.clear,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: colorScheme.surfaceContainerHighest,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                children: [
                  if (showCustomOption)
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      leading: Icon(
                        Icons.add_circle_outline,
                        color: colorScheme.primary,
                      ),
                      title: Text(
                        "contribute.step3.addCustom".tr(
                          namedArgs: {'value': _query.trim()},
                        ),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.primary,
                        ),
                      ),
                      onTap: () {
                        final raw = _query.trim();
                        final canonical =
                            AllergenCanonicalizer.allergenCanonical[raw
                                .toLowerCase()] ??
                            raw.toLowerCase();
                        Navigator.pop(
                          context,
                          AllergenSelectionOption(
                            canonicalKey: canonical,
                            displayLabel: raw,
                            offTag: raw,
                            searchTerms: [raw.toLowerCase()],
                          ),
                        );
                      },
                    ),
                  ...filtered.map(
                    (opt) => ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      title: Text(
                        opt.displayLabel,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      trailing: Icon(
                        Icons.add,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                      onTap: () => Navigator.pop(context, opt),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
