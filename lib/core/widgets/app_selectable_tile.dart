// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Checkbox circolare animata coordinata con il design system di GlutiEnd.
class AppCircularCheckbox extends StatelessWidget {
  final bool checked;

  const AppCircularCheckbox({super.key, required this.checked});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: checked ? colorScheme.primary : Colors.transparent,
        shape: BoxShape.circle,
        border: checked
            ? null
            : Border.all(
                color: colorScheme.outlineVariant,
                width: 1.5,
              ),
      ),
      child: checked
          ? Icon(Icons.check, size: 14, color: colorScheme.onPrimary)
          : null,
    );
  }
}

/// Tile selezionabile con avatar circolare, titolo, sottotitolo e checkbox
/// circolare animata. Condivisa tra la schermata di sincronizzazione dati
/// e il selettore di certificazione nel flusso di aggiunta prodotto.
class AppSelectableTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool checked;
  final ValueChanged<bool> onChanged;
  final Color? borderColor;

  const AppSelectableTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.checked,
    required this.onChanged,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final resolvedBorderColor =
        borderColor ??
        (checked
            ? colorScheme.primary.withValues(alpha: 0.25)
            : Colors.transparent);
    final resolvedBorderWidth = borderColor != null ? 1.5 : 1.0;

    return GestureDetector(
      onTap: () => onChanged(!checked),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: checked
              ? colorScheme.primaryContainer.withValues(alpha: 0.08)
              : colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: resolvedBorderColor,
            width: resolvedBorderWidth,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: checked
                    ? colorScheme.iconCirclePrimaryBg
                    : colorScheme.onSurfaceVariant.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 20,
                color: checked
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            AppCircularCheckbox(checked: checked),
          ],
        ),
      ),
    );
  }
}

/// Tile di consenso legale / accettazione con checkbox circolare a sinistra
/// e testo personalizzabile a destra (stile LegalConsentDialog).
class AppConsentTile extends StatelessWidget {
  final bool checked;
  final ValueChanged<bool> onChanged;
  final Widget child;

  const AppConsentTile({
    super.key,
    required this.checked,
    required this.onChanged,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return GestureDetector(
      onTap: () => onChanged(!checked),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: checked
              ? colorScheme.primaryContainer.withValues(alpha: 0.08)
              : colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: checked
                ? colorScheme.primary.withValues(alpha: 0.25)
                : Colors.transparent,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppCircularCheckbox(checked: checked),
            const SizedBox(width: 12),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
