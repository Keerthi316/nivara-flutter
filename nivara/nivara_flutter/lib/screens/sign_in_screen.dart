// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';

class SignInScreen extends StatefulWidget {
  final Widget child;
  const SignInScreen({super.key, required this.child});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isSignedIn = false;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_updateSignedInState);
    _isSignedIn = client.auth.isAuthenticated;
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_updateSignedInState);
    email.dispose();
    code.dispose();
    super.dispose();
  }

  void _updateSignedInState() {
    setState(() {
      _isSignedIn = client.auth.isAuthenticated;
    });
  }

  bool signup = false, busy = false;
  final email = TextEditingController(), code = TextEditingController();
  Future<void> Function()? verify;
  String? error;

  void reset(bool create) {
    setState(() {
      signup = create;
      error = null;
      verify = null;
      code.clear();
    });
  }

  Future<void> submit() async {
    if (busy) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final api = client.emailIdp;
      if (verify != null) {
        await verify!();
      } else {
        final address = email.text.trim();
        if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(address)) {
          error = 'Enter a valid email address.';
          return;
        }
        final request = await api.startOtpLogin(email: address);
        verify = () async {
          final result = await api.verifyOtpLoginCode(
            otpLoginRequestId: request,
            verificationCode: code.text.trim(),
          );
          if (!mounted) return;
          if (signup == result.accountExists) {
            reset(!result.accountExists);
            error = result.accountExists
                ? 'This email is registered. Send a new code to sign in.'
                : 'No account found. Send a new code to sign up.';
            return;
          }
          final auth = signup
              ? await api.finishOtpRegistration(
                  otpLoginToken: result.token,
                  password: null,
                )
              : await api.finishOtpLogin(otpLoginToken: result.token);
          await client.auth.updateSignedInUser(auth);
        };
      }
    } catch (_) {
      error = verify == null
          ? 'Could not send a code. Check your connection and try again.'
          : 'Verification failed. Check the code or request a new one.';
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isSignedIn) return widget.child;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              signup ? 'Create your account' : 'Welcome back',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Sign in')),
                ButtonSegment(value: true, label: Text('Sign up')),
              ],
              selected: {signup},
              onSelectionChanged: busy ? null : (v) => reset(v.single),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: email,
              enabled: !busy && verify == null,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 16),
            if (verify != null) ...[
              const Text(
                'Enter the verification code. In local development, find it in the Serverpod logs.',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: code,
                enabled: !busy,
                decoration: const InputDecoration(
                  labelText: 'Verification code',
                ),
              ),
            ],
            if (error != null)
              Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: busy ? null : submit,
              child: Text(
                busy
                    ? 'Please wait…'
                    : verify == null
                    ? 'Send code'
                    : signup
                    ? 'Create account'
                    : 'Sign in',
              ),
            ),
            if (verify != null)
              TextButton(
                onPressed: busy ? null : () => reset(signup),
                child: const Text('Change email or request another code'),
              ),
          ],
        ),
      ),
    );
  }
}
