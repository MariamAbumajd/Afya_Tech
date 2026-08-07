import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../routing/route_names.dart';

class CreateAccountPersonalInfoScreen extends StatefulWidget {
  const CreateAccountPersonalInfoScreen({super.key});

  @override
  State<CreateAccountPersonalInfoScreen> createState() =>
      _CreateAccountPersonalInfoScreenState();
}

class _CreateAccountPersonalInfoScreenState
    extends State<CreateAccountPersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _hasAttemptedSubmit = false;
  bool _isLoading = false;
  
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  final _firstNameFocus = FocusNode();
  final _lastNameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;
  String? _gender;
  String? _specialty;
  PlatformFile? _certificate;

  void _onFieldChanged(String _) => setState(() {});

  bool get _isFormValid {
    if (_certificate == null) return false;
    if (_gender == null || _specialty == null) return false;
    if (Validators.firstName(_firstNameController.text, context) != null) return false;
    if (Validators.lastName(_lastNameController.text, context) != null) return false;
    if (Validators.emailOrPhone(_phoneController.text, context) != null) return false;
    if (Validators.emailOrPhone(_emailController.text, context) != null) return false;
    if (Validators.loginPassword(_passwordController.text, context) != null) return false;
    if (Validators.confirmPassword(_confirmPasswordController.text, _passwordController.text, context) != null) return false;
    return true;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    
    _firstNameFocus.dispose();
    _lastNameFocus.dispose();
    _phoneFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    
    super.dispose();
  }

  Future<void> _pickCertificate() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (result != null) {
      final file = result.files.first;
      if (file.size > 5 * 1024 * 1024) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Certificate must be less than 5 MB.')),
          );
        }
        return;
      }
      final ext = file.extension?.toLowerCase();
      if (ext != null && !['pdf', 'jpg', 'jpeg', 'png'].contains(ext)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Unsupported file extension for Certificate.')),
          );
        }
        return;
      }
      setState(() => _certificate = file);
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          child: AbsorbPointer(
            absorbing: _isLoading,
            child: Form(
              key: _formKey,
              autovalidateMode: _hasAttemptedSubmit ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 14,
                  ),
                  decoration: const BoxDecoration(color: Color(0xFF4CB9C6)),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Create new Account as',
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'Doctor',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDBF1F7),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.deepTeal, width: 2),
                    ),
                    child: const AppLogo(
                      size: 118,
                      padding: EdgeInsets.all(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: 'First Name',
                        hint: 'First Name',
                        controller: _firstNameController,
                        onChanged: _onFieldChanged,
                        focusNode: _firstNameFocus,
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) => _lastNameFocus.requestFocus(),
                        keyboardType: TextInputType.name,
                        autofillHints: const [AutofillHints.givenName],
                        validator: (value) => Validators.firstName(value, context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppTextField(
                        label: 'Last Name',
                        hint: 'Last Name',
                        controller: _lastNameController,
                        onChanged: _onFieldChanged,
                        focusNode: _lastNameFocus,
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) => _phoneFocus.requestFocus(),
                        keyboardType: TextInputType.name,
                        autofillHints: const [AutofillHints.familyName],
                        validator: (value) => Validators.lastName(value, context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Phone Number',
                  hint: '+20 100 000 0000',
                  controller: _phoneController,
                  onChanged: _onFieldChanged,
                  focusNode: _phoneFocus,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => _emailFocus.requestFocus(),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    EgyptianPhoneFormatter(),
                  ],
                  autofillHints: const [AutofillHints.telephoneNumber],
                  validator: (value) => Validators.emailOrPhone(value, context),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Email Address',
                  hint: 'example@email.com',
                  controller: _emailController,
                  onChanged: _onFieldChanged,
                  focusNode: _emailFocus,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  validator: (value) => Validators.emailOrPhone(value, context),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Specialty',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.deepTeal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: _specialty,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.medical_services_outlined,
                      color: AppColors.deepTeal,
                    ),
                    hintText: 'Select your specialty',
                    hintStyle: const TextStyle(color: Colors.black87),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.deepTeal, width: 1.4),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.deepTeal, width: 1.4),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: Colors.red, width: 1.4),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: Colors.red, width: 1.4),
                    ),
                  ),
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: const [
                    DropdownMenuItem(value: 'Internal Medicine', child: Text('Internal Medicine')),
                    DropdownMenuItem(value: 'Dentistry', child: Text('Dentistry')),
                    DropdownMenuItem(value: 'Orthopedics', child: Text('Orthopedics')),
                    DropdownMenuItem(value: 'Ophthalmology', child: Text('Ophthalmology')),
                    DropdownMenuItem(value: 'Obstetrics & Gynecology', child: Text('Obstetrics & Gynecology')),
                  ],
                  onChanged: (value) => setState(() => _specialty = value),
                  validator: (value) => value == null ? 'Please select your specialty.' : null,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Password',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.deepTeal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: (_hasAttemptedSubmit && Validators.loginPassword(_passwordController.text, context) != null)
                          ? Colors.red
                          : AppColors.deepTeal,
                      width: 1.4,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lock_outline, color: AppColors.deepTeal),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _passwordController,
                          focusNode: _passwordFocus,
                          textInputAction: TextInputAction.next,
                          onFieldSubmitted: (_) => _confirmPasswordFocus.requestFocus(),
                          keyboardType: TextInputType.visiblePassword,
                          autofillHints: const [AutofillHints.newPassword],
                          obscureText: !_passwordVisible,
                          onChanged: _onFieldChanged,
                          validator: (value) =>
                              Validators.loginPassword(value, context),
                          decoration: InputDecoration(
                            hintText: '••••••••',
                            helperText: 'Min 8 chars, uppercase, lowercase, number, special char.',
                            helperMaxLines: 2,
                            border: InputBorder.none,
                            suffixIcon: TextButton(
                              onPressed: () => setState(
                                () => _passwordVisible = !_passwordVisible,
                              ),
                              child: const Text(
                                'Show',
                                style: TextStyle(color: AppColors.deepTeal),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Confirm Password',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.deepTeal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: (_hasAttemptedSubmit && Validators.confirmPassword(_confirmPasswordController.text, _passwordController.text, context) != null)
                          ? Colors.red
                          : AppColors.deepTeal,
                      width: 1.4,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lock_outline, color: AppColors.deepTeal),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _confirmPasswordController,
                          focusNode: _confirmPasswordFocus,
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.visiblePassword,
                          autofillHints: const [AutofillHints.newPassword],
                          obscureText: !_confirmPasswordVisible,
                          onChanged: _onFieldChanged,
                          onFieldSubmitted: (_) {
                            if (!_isFormValid) {
                              setState(() => _hasAttemptedSubmit = true);
                              _formKey.currentState?.validate();
                            }
                          },
                          validator: (value) =>
                              Validators.confirmPassword(value, _passwordController.text, context),
                          decoration: InputDecoration(
                            hintText: '••••••••',
                            border: InputBorder.none,
                            suffixIcon: TextButton(
                              onPressed: () => setState(
                                () => _confirmPasswordVisible =
                                    !_confirmPasswordVisible,
                              ),
                              child: const Text(
                                'Show',
                                style: TextStyle(color: AppColors.deepTeal),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Select Gender',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepTeal,
                  ),
                ),
                const SizedBox(height: 10),
                FormField<String>(
                  initialValue: _gender,
                  validator: (value) => _gender == null ? 'Please select your gender.' : null,
                  builder: (state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: state.hasError ? Border.all(color: Colors.red, width: 1.4) : null,
                          ),
                          child: Row(
                            children: [
                              ChoiceChip(
                                label: const Text('Male'),
                                selected: _gender == 'Male',
                                onSelected: (_) {
                                  setState(() => _gender = 'Male');
                                  state.didChange('Male');
                                },
                                selectedColor: const Color(0xFFDFF4F8),
                                backgroundColor: Colors.white,
                                labelStyle: TextStyle(
                                  color: _gender == 'Male'
                                      ? AppColors.deepTeal
                                      : Colors.black87,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 10),
                              ChoiceChip(
                                label: const Text('Female'),
                                selected: _gender == 'Female',
                                onSelected: (_) {
                                  setState(() => _gender = 'Female');
                                  state.didChange('Female');
                                },
                                selectedColor: const Color(0xFFDFF4F8),
                                backgroundColor: Colors.white,
                                labelStyle: TextStyle(
                                  color: _gender == 'Female'
                                      ? AppColors.deepTeal
                                      : Colors.black87,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (state.hasError)
                          Padding(
                            padding: const EdgeInsets.only(top: 6, left: 14),
                            child: Text(
                              state.errorText!,
                              style: const TextStyle(color: Colors.red, fontSize: 12),
                            ),
                          ),
                      ],
                    );
                  }
                ),
                const SizedBox(height: 12),
                const Text(
                  'Upload Certificate / License',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepTeal,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: _isLoading ? null : _pickCertificate,
                  child: Container(
                    height: 124,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E7EC),
                      borderRadius: BorderRadius.circular(12),
                      border: (_hasAttemptedSubmit && _certificate == null) ? Border.all(color: Colors.red, width: 1.4) : null,
                    ),
                    child: Center(
                      child: _certificate != null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.check_circle,
                                  size: 40,
                                  color: AppColors.deepTeal,
                                ),
                                const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                    _certificate!.name,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(color: AppColors.deepTeal),
                                  ),
                                ),
                              ],
                            )
                          : const Icon(
                              Icons.image_outlined,
                              size: 40,
                              color: Color(0xFF7F8B99),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: Listener(
                    onPointerDown: (_) {
                      if (!_isFormValid) {
                        setState(() => _hasAttemptedSubmit = true);
                        _formKey.currentState?.validate();
                      }
                    },
                    child: AppButton(
                      label: 'Create new Account',
                      isLoading: _isLoading,
                      onPressed: (_isLoading || !_isFormValid) ? null : () async {
                        setState(() => _isLoading = true);
                        await Future.delayed(const Duration(seconds: 2));
                        if (mounted) {
                          setState(() => _isLoading = false);
                          if (context.mounted) {
                            context.push(RouteNames.otpVerification);
                          }
                        }
                      },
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
