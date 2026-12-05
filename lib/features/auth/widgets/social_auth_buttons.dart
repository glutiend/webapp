// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

class SocialAuthButtons extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onGoogleSignIn;
  final VoidCallback onFacebookSignIn;
  final VoidCallback onAnonymousSignIn;

  const SocialAuthButtons({
    super.key,
    required this.isLoading,
    required this.onGoogleSignIn,
    required this.onFacebookSignIn,
    required this.onAnonymousSignIn,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Padding(
        padding: const EdgeInsets.all(32.0),
        child: CircularProgressIndicator(color: context.colorScheme.primary),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppPrimaryButton(
          onPressed: onGoogleSignIn,
          iconWidget: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: colorWhite,
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              'assets/icons/google.png',
              width: 18,
              height: 18,
            ),
          ),
          label: "auth.social.continueWithGoogle".tr(),
          fullWidth: true,
        ),
        const SizedBox(height: 12),
        AppTertiaryButton(
          onPressed: onFacebookSignIn,
          iconWidget: Image.asset(
            'assets/icons/facebook.png',
            width: 20,
            height: 20,
          ),
          label: "auth.social.continueWithFacebook".tr(),
          fullWidth: true,
        ),
        const SizedBox(height: 24),

        // --- GUEST ENTRY ---
        Row(
          children: [
            Expanded(
              child: Divider(
                color: context.colorScheme.onSurface.withValues(alpha: 0.12),
                thickness: 1.0,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "common.actions.or".tr(),
                style: TextStyle(
                  fontSize: 14,
                  color: context.colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.6,
                  ),
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: context.colorScheme.onSurface.withValues(alpha: 0.12),
                thickness: 1.0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        AppTextButton(
          onPressed: onAnonymousSignIn,
          icon: Icons.person_off,
          label: "auth.social.enterAnonymously".tr(),
        ),
        const SizedBox(height: 4),
        Text(
          "auth.social.anonymousDisclaimer".tr(),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}
