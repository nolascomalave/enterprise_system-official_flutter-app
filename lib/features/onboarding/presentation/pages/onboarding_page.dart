import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/i18n/l10n_ext.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../auth/presentation/widgets/auth_shell.dart';
import '../../domain/errors/onboarding_conflict_exception.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../providers/onboarding_notifier.dart';
import '../state/onboarding_state.dart';

/// Registro de una nueva empresa y su administrador (V5).
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _formKey = GlobalKey<FormState>();
  final _companyName = TextEditingController();
  final _taxId = TextEditingController();
  final _slug = TextEditingController();
  final _adminFirstName = TextEditingController();
  final _adminLastName = TextEditingController();
  final _adminEmail = TextEditingController();
  final _adminPassword = TextEditingController();
  final _confirmPassword = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _slugEdited = false;
  bool _successHandled = false;

  @override
  void dispose() {
    _companyName.dispose();
    _taxId.dispose();
    _slug.dispose();
    _adminFirstName.dispose();
    _adminLastName.dispose();
    _adminEmail.dispose();
    _adminPassword.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  void _onCompanyNameChanged(String value) {
    if (_slugEdited) return;
    _slug.text = _slugify(value);
  }

  String _slugify(String value) {
    const accents = {
      'á': 'a',
      'é': 'e',
      'í': 'i',
      'ó': 'o',
      'ú': 'u',
      'ü': 'u',
      'ñ': 'n',
    };
    final normalized = value
        .toLowerCase()
        .split('')
        .map((char) => accents[char] ?? char)
        .join();
    return normalized
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    ref
        .read(onboardingProvider.notifier)
        .register(
          RegisterTenantParams(
            companyName: _companyName.text.trim(),
            taxId: _taxId.text.trim(),
            slug: _slug.text.trim(),
            adminFirstName: _adminFirstName.text.trim(),
            adminLastName: _adminLastName.text.trim(),
            adminEmail: _adminEmail.text.trim(),
            adminPassword: _adminPassword.text,
          ),
        );
  }

  Future<void> _showSuccess(String slug) async {
    if (_successHandled) return;
    _successHandled = true;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.darkBorder),
        ),
        title: Text(
          context.l10n.onboardingSuccessTitle,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.darkTextPrimary,
          ),
        ),
        content: Text(
          context.l10n.onboardingSuccessMessage(slug),
          style: const TextStyle(
            fontSize: 13,
            height: 1.5,
            color: AppColors.darkTextSecondary,
          ),
        ),
        actions: [
          FilledButton(
            key: const Key('onboarding_go_login'),
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(context.l10n.goToLogin),
          ),
        ],
      ),
    );
    if (mounted) context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    final isLoading = state is OnboardingLoading;

    ref.listen<OnboardingState>(onboardingProvider, (previous, next) {
      if (next is OnboardingSuccess) _showSuccess(next.result.slug);
    });

    final error = state is OnboardingError ? state : null;
    final slugConflict = error?.conflictField == OnboardingConflictField.slug;
    final emailConflict = error?.conflictField == OnboardingConflictField.email;
    String? serverError(String key) => error?.fieldErrors[key];
    final globalError = switch (error) {
      null => null,
      OnboardingError(conflict: true, conflictField: null) =>
        context.l10n.onboardingConflictUnknown,
      OnboardingError(conflict: true, conflictField: _?) => null,
      OnboardingError(message: final message) =>
        message == null || message == 'conflict'
            ? context.l10n.onboardingError
            : message,
    };

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 920),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Header(onBack: () => context.go(AppRoutes.login)),
                    const SizedBox(height: 28),
                    const Text(
                      'Enterprise App',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.4,
                        color: AppColors.darkTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.l10n.onboardingTitle,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.9,
                        color: AppColors.darkTextPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.l10n.onboardingSubtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.darkTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final wide = constraints.maxWidth >= 760;
                        final company = _SectionCard(
                          title: context.l10n.onboardingCompanySection,
                          icon: Icons.apartment_rounded,
                          children: [
                            _Field(
                              key: const Key('company_name'),
                              label: context.l10n.companyNameLabel,
                              hint: context.l10n.companyNameHint,
                              controller: _companyName,
                              enabled: !isLoading,
                              textInputAction: TextInputAction.next,
                              onChanged: _onCompanyNameChanged,
                              errorText: serverError('company_name'),
                              validator: (value) => Validators.required(
                                value,
                                message: context.l10n.required,
                              ),
                            ),
                            const SizedBox(height: 14),
                            _Field(
                              key: const Key('tax_id'),
                              label: context.l10n.taxId,
                              hint: 'B12345678',
                              controller: _taxId,
                              enabled: !isLoading,
                              textInputAction: TextInputAction.next,
                              errorText: serverError('tax_id'),
                              validator: (value) => Validators.required(
                                value,
                                message: context.l10n.required,
                              ),
                            ),
                            const SizedBox(height: 14),
                            _Field(
                              key: const Key('slug'),
                              label: context.l10n.slugLabel,
                              hint: context.l10n.slugHint,
                              helpText: context.l10n.slugHelp,
                              controller: _slug,
                              enabled: !isLoading,
                              textInputAction: TextInputAction.next,
                              onChanged: (_) => _slugEdited = true,
                              errorText: slugConflict
                                  ? context.l10n.slugTaken
                                  : serverError('slug'),
                              validator: (value) {
                                final text = value?.trim() ?? '';
                                if (text.isEmpty) return context.l10n.required;
                                if (!RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$')
                                    .hasMatch(text)) {
                                  return context.l10n.invalidSlug;
                                }
                                return null;
                              },
                            ),
                          ],
                        );
                        final admin = _SectionCard(
                          title: context.l10n.onboardingAdminSection,
                          icon: Icons.admin_panel_settings_outlined,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _Field(
                                    key: const Key('admin_first_name'),
                                    label: context.l10n.firstName,
                                    hint: 'Ana',
                                    controller: _adminFirstName,
                                    enabled: !isLoading,
                                    textInputAction: TextInputAction.next,
                                    errorText: serverError('admin_first_name'),
                                    validator: (value) => Validators.required(
                                      value,
                                      message: context.l10n.required,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _Field(
                                    key: const Key('admin_last_name'),
                                    label: context.l10n.lastName,
                                    hint: 'García',
                                    controller: _adminLastName,
                                    enabled: !isLoading,
                                    textInputAction: TextInputAction.next,
                                    errorText: serverError('admin_first_name'),
                                    validator: (value) => Validators.required(
                                      value,
                                      message: context.l10n.required,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            _Field(
                              key: const Key('admin_email'),
                              label: context.l10n.emailLabel,
                              hint: context.l10n.emailHint,
                              controller: _adminEmail,
                              enabled: !isLoading,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              errorText: emailConflict
                                  ? context.l10n.emailTaken
                                  : null,
                              validator: (value) {
                                final text = value?.trim() ?? '';
                                if (text.isEmpty) return context.l10n.required;
                                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                    .hasMatch(text)) {
                                  return context.l10n.invalidEmail;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            _Field(
                              key: const Key('admin_password'),
                              label: context.l10n.passwordLabel,
                              hint: '••••••••',
                              controller: _adminPassword,
                              enabled: !isLoading,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.next,
                              suffixIcon: _visibilityToggle(
                                obscure: _obscurePassword,
                                onTap: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                              ),
                              errorText: serverError('admin_password'),
                              validator: (value) => Validators.minLength(
                                value,
                                8,
                                requiredMessage: context.l10n.required,
                                message: context.l10n.passwordMinLength,
                              ),
                            ),
                            const SizedBox(height: 14),
                            _Field(
                              key: const Key('admin_password_confirm'),
                              label: context.l10n.confirmPasswordLabel,
                              hint: '••••••••',
                              controller: _confirmPassword,
                              enabled: !isLoading,
                              obscureText: _obscureConfirm,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => _submit(),
                              suffixIcon: _visibilityToggle(
                                obscure: _obscureConfirm,
                                onTap: () => setState(
                                  () => _obscureConfirm = !_obscureConfirm,
                                ),
                              ),
                              validator: (value) {
                                final requiredError = Validators.required(
                                  value,
                                  message: context.l10n.required,
                                );
                                if (requiredError != null) return requiredError;
                                if (value != _adminPassword.text) {
                                  return context.l10n.passwordMismatch;
                                }
                                return null;
                              },
                            ),
                          ],
                        );

                        if (wide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: company),
                              const SizedBox(width: 20),
                              Expanded(child: admin),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            company,
                            const SizedBox(height: 16),
                            admin,
                          ],
                        );
                      },
                    ),
                    if (globalError != null) ...[
                      const SizedBox(height: 14),
                      _ErrorBanner(message: globalError),
                    ],
                    const SizedBox(height: 22),
                    GradientButton(
                      key: const Key('register_submit'),
                      label: context.l10n.createCompany,
                      loading: isLoading,
                      onPressed: isLoading ? null : _submit,
                    ),
                    const SizedBox(height: 14),
                    Center(
                      child: TextButton.icon(
                        onPressed: isLoading
                            ? null
                            : () => context.go(AppRoutes.login),
                        icon: const Icon(Icons.arrow_back_rounded, size: 15),
                        label: Text(context.l10n.backToLogin),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _visibilityToggle({
    required bool obscure,
    required VoidCallback onTap,
  }) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        size: 18,
        color: AppColors.darkTextSecondary,
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient: const LinearGradient(
              colors: [AppColors.indigo, AppColors.purple],
            ),
          ),
          child: const Icon(
            Icons.apartment_rounded,
            color: Colors.white,
            size: 17,
          ),
        ),
        const Spacer(),
        TextButton.icon(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back_rounded, size: 16),
          label: Text(context.l10n.backToLogin),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.darkTextSecondary,
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.darkBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.indigo.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 15, color: AppColors.indigo),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkTextPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    super.key,
    required this.label,
    required this.controller,
    required this.enabled,
    this.hint,
    this.helpText,
    this.errorText,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.suffixIcon,
    this.validator,
  });

  final String label;
  final String? hint;
  final String? helpText;
  final String? errorText;
  final TextEditingController controller;
  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: AppColors.darkTextSecondary,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          enabled: enabled,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
          validator: validator,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.darkTextPrimary,
          ),
          cursorColor: AppColors.indigo,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF71717A)),
            helperText: helpText,
            helperMaxLines: 2,
            helperStyle: const TextStyle(
              fontSize: 11,
              color: Color(0xFF71717A),
            ),
            errorText: errorText,
            errorMaxLines: 2,
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: const Color(0xFF18181B).withValues(alpha: 0.5),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            border: _border(const Color(0x1AFFFFFF)),
            enabledBorder: _border(const Color(0x1AFFFFFF)),
            focusedBorder: _border(AppColors.indigo),
            errorBorder: _border(const Color(0x66EF4444)),
            focusedErrorBorder: _border(const Color(0xAAEF4444)),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: color),
  );
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.danger.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 16,
            color: AppColors.danger,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(fontSize: 12, color: AppColors.danger),
            ),
          ),
        ],
      ),
    );
  }
}
