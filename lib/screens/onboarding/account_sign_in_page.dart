import 'package:flutter/material.dart';

import '../../widgets/unofficial_notice.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n_ext.dart';
import '../../theme/fjelia_style.dart';
import 'onboarding_widgets.dart';

/// One sign-in attempt with the typed email (trimmed) and password: null
/// when it worked, else the message to show. A thrown error shows that the
/// connection failed.
typedef AccountSignIn = Future<String?> Function(String email, String password);

/// Signing in to a platform account (Renpho, Hilo, COROS, MyWhoosh …): the
/// platform's header, email and password (shown on request), any [extra]
/// fields, the error, a note on how the credentials are kept, and the
/// connect button. The same for every account.
class AccountSignInPage extends StatefulWidget {
  const AccountSignInPage({
    super.key,
    required this.accent,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.info,
    required this.connectLabel,
    required this.signIn,
    required this.onDone,
    this.step,
    this.extra = const [],
    this.minPassword = 1,
    this.unofficial,
  });

  final Color accent;
  final IconData icon;
  final String title, subtitle, info, connectLabel;
  final AccountSignIn signIn;

  /// After a sign-in that worked, and on Skip.
  final VoidCallback onDone;

  /// The onboarding step (of 6), shown with Skip; null shows neither.
  final int? step;
  final List<Widget> extra;

  /// The shortest password the platform accepts.
  final int minPassword;

  /// An unofficial connection: asked once before its first sign-in.
  final UnofficialService? unofficial;

  @override
  State<AccountSignInPage> createState() => _AccountSignInPageState();
}

class _AccountSignInPageState extends State<AccountSignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (widget.unofficial case final service?
        when !await confirmUnofficial(context, service)) {
      return;
    }
    if (!mounted) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final error = await widget.signIn(_email.text.trim(), _password.text);
      if (!mounted) return;
      if (error != null) {
        setState(() => _error = error);
        return;
      }
      TextInput.finishAutofillContext();
      widget.onDone();
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = context.l10n.connectionFailedCheckYourCredentials,
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final accent = widget.accent;
    final muted = duo(0xFFCCCCCC, 0xFF374151);
    return Scaffold(
      backgroundColor: duo(0xFF111111, 0xFFF2F4F7),
      appBar: AppBar(
        leading: BackButton(color: muted),
        title: widget.step == null
            ? null
            : OnboardingStepIndicator(current: widget.step!, total: 6),
        actions: [
          if (widget.step != null)
            TextButton(
              key: const ValueKey('account-skip'),
              onPressed: widget.onDone,
              child: Text(l.skip, style: TextStyle(color: muted)),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: AutofillGroup(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  OnboardingDeviceHeader(
                    icon: widget.icon,
                    color: accent,
                    title: widget.title,
                    subtitle: widget.subtitle,
                  ),
                  const SizedBox(height: 36),
                  OnboardingInputLabel(l.email),
                  const SizedBox(height: 8),
                  TextFormField(
                    key: const ValueKey('account-email'),
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [
                      AutofillHints.username,
                      AutofillHints.email,
                    ],
                    autocorrect: false,
                    style: TextStyle(color: fjInk),
                    decoration: onboardingInputDecoration(
                      'you@example.com',
                      accent: accent,
                      prefixIcon: Icon(Icons.email_outlined, color: accent),
                    ),
                    validator: (v) => v == null || !v.contains('@')
                        ? l.enterAValidEmailAddress
                        : null,
                  ),
                  const SizedBox(height: 16),
                  OnboardingInputLabel(l.password),
                  const SizedBox(height: 8),
                  TextFormField(
                    key: const ValueKey('account-password'),
                    controller: _password,
                    obscureText: _obscure,
                    autofillHints: const [AutofillHints.password],
                    style: TextStyle(color: fjInk),
                    decoration:
                        onboardingInputDecoration(
                          '••••••••',
                          accent: accent,
                          prefixIcon: Icon(Icons.lock_outline, color: accent),
                        ).copyWith(
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: duo(0xFF888888, 0xFF6B7280),
                            ),
                            onPressed: () =>
                                setState(() => _obscure = !_obscure),
                          ),
                        ),
                    validator: (v) => v == null || v.isEmpty
                        ? l.passwordRequired
                        : v.length < widget.minPassword
                        ? l.passwordTooShort
                        : null,
                  ),
                  for (final field in widget.extra) ...[
                    const SizedBox(height: 16),
                    field,
                  ],
                  const SizedBox(height: 24),
                  if (_error != null) OnboardingErrorBanner(_error!),
                  OnboardingInfoBox(widget.info),
                  const SizedBox(height: 32),
                  OnboardingPrimaryButton(
                    key: const ValueKey('account-connect'),
                    label: widget.connectLabel,
                    color: accent,
                    loading: _loading,
                    onPressed: _connect,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
