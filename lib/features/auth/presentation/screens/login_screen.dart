import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../routing/route_names.dart';

class LoginScreen extends StatefulWidget {
  final String role;
  const LoginScreen({super.key, this.role = 'User'});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailOrPhoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailOrPhoneFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _isFormValid = false;
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  void initState() {
    super.initState();
    _emailOrPhoneController.addListener(_validateForm);
    _passwordController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _emailOrPhoneController.removeListener(_validateForm);
    _passwordController.removeListener(_validateForm);
    _emailOrPhoneController.dispose();
    _passwordController.dispose();
    _emailOrPhoneFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _validateForm() {
    final isEmailOrPhoneValid = Validators.emailOrPhone(_emailOrPhoneController.text, context) == null;
    final isPasswordValid = Validators.loginPassword(_passwordController.text, context) == null;
    
    final isValid = isEmailOrPhoneValid && isPasswordValid;
    setState(() {
      _isFormValid = isValid;
    });
  }

  String _getPasswordStrength(String password) {
    if (password.isEmpty) return '';
    if (password.length < 8) return 'Very Weak';
    
    bool hasUpper = RegExp(r'[A-Z]').hasMatch(password);
    bool hasLower = RegExp(r'[a-z]').hasMatch(password);
    bool hasDigit = RegExp(r'\d').hasMatch(password);
    bool hasSpecial = RegExp(r'[!@#$%^&*(),.?":{}|<>_~\-\+=/\\[\]`]').hasMatch(password);
    
    if (hasUpper && hasLower && hasDigit && hasSpecial) return 'Strong';
    
    bool hasLetters = hasUpper || hasLower;
    if (hasLetters && hasDigit) return 'Medium';
    
    return 'Weak';
  }

  Color _getStrengthColor(String strength) {
    switch (strength) {
      case 'Very Weak':
        return Colors.red;
      case 'Weak':
        return Colors.orange;
      case 'Medium':
        return Colors.yellow.shade800;
      case 'Strong':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Future<void> _handleLogin() async {
    if (_isLoading) return;

    if (!(_formKey.currentState?.validate() ?? false)) {
      if (_autovalidateMode != AutovalidateMode.onUserInteraction) {
        setState(() {
          _autovalidateMode = AutovalidateMode.onUserInteraction;
        });
      }
      return;
    }

    if (!_isFormValid) return;

    setState(() {
      _isLoading = true;
    });

    FocusManager.instance.primaryFocus?.unfocus();

    // TODO:
    // Call Login API here

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });
    
    // TODO: Replace this temporary routing when backend integration is added.
    // The intended production flow will be:
    // 02_login -> Backend authentication -> Backend returns account status
    // -> if Pending -> 10_setup_process (RouteNames.applicationSubmitted)
    // -> if Approved -> 11_setup_success (RouteNames.clinicReady)
    context.go(RouteNames.clinicReady);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F7),
      body: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 24),
            child: AutofillGroup(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
                decoration: const BoxDecoration(color: Color(0xFF4CB9C6)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: _isLoading ? null : () => context.pop(),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const AppLogo(size: 54, padding: EdgeInsets.all(6)),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Welcome back',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            widget.role.toUpperCase().substring(0, 2),
                            style: const TextStyle(
                              color: AppColors.deepTeal,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Signing in as\n${widget.role}',
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
                child: Form(
                  key: _formKey,
                  autovalidateMode: _autovalidateMode,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.email_outlined,
                              color: AppColors.deepTeal,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Semantics(
                                label: 'Email or Phone Number Input',
                                child: TextFormField(
                                  controller: _emailOrPhoneController,
                                  focusNode: _emailOrPhoneFocus,
                                  enabled: !_isLoading,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [AutofillHints.email, AutofillHints.username, AutofillHints.telephoneNumber],
                                  inputFormatters: [EmailOrPhoneFormatter()],
                                  validator: (value) =>
                                      Validators.emailOrPhone(value, context),
                                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_passwordFocus),
                                  decoration: const InputDecoration(
                                    hintText: 'example@email.com',
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            'Format: name@domain.com\nAllowed: A-Z a-z 0-9 . _ -',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.lock_outline,
                              color: AppColors.deepTeal,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Semantics(
                                label: 'Password Input',
                                child: TextFormField(
                                  controller: _passwordController,
                                  focusNode: _passwordFocus,
                                  enabled: !_isLoading,
                                  keyboardType: TextInputType.visiblePassword,
                                  textInputAction: TextInputAction.done,
                                  autofillHints: const [AutofillHints.password],
                                  inputFormatters: [NoWhitespaceFormatter()],
                                  validator: (value) =>
                                      Validators.loginPassword(value, context),
                                  onFieldSubmitted: (_) => _handleLogin(),
                                  obscureText: _obscurePassword,
                                  decoration: InputDecoration(
                                    hintText: '••••••••',
                                    border: InputBorder.none,
                                    suffixIcon: Semantics(
                                      button: true,
                                      label: _obscurePassword ? 'Show Password' : 'Hide Password',
                                      child: TextButton(
                                        onPressed: _isLoading ? null : () => setState(
                                          () =>
                                              _obscurePassword = !_obscurePassword,
                                        ),
                                        child: Text(
                                          _obscurePassword ? 'Show' : 'Hide',
                                          style: const TextStyle(
                                            color: AppColors.deepTeal,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'At least: 8 chars, Uppercase, Lowercase, Number, Special character',
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                              if (_passwordController.text.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(
                                    _getPasswordStrength(_passwordController.text),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: _getStrengthColor(_getPasswordStrength(_passwordController.text)),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Checkbox(value: true, onChanged: _isLoading ? null : (_) {}),
                          const Text('Remember me'),
                          const Spacer(),
                          TextButton(
                            onPressed: _isLoading ? null : () {},
                            child: const Text('Forgot Password?'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: _isLoading 
                            ? Center(
                                child: Semantics(
                                  label: 'Loading...',
                                  child: const CircularProgressIndicator(color: AppColors.deepTeal),
                                ),
                              )
                            : Semantics(
                                button: true,
                                label: 'Submit Login',
                                child: AppButton(
                                  label: 'Login',
                                  onPressed: _isFormValid ? _handleLogin : null,
                                ),
                              ),
                      ),
                      const SizedBox(height: 22),
                      TextButton(
                        onPressed: _isLoading ? null : () => context.push(RouteNames.createAccount),
                        child: const Text(
                          "Don't have an account? Create Account",
                          style: TextStyle(
                            color: AppColors.deepTeal,
                            fontWeight: FontWeight.w700,
                          ),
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
      ),
      ),
    );
  }
}

