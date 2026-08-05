import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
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
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;
  String? _gender = 'Male';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          child: Form(
            key: _formKey,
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
                        validator: (value) => Validators.name(value, context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppTextField(
                        label: 'Last Name',
                        hint: 'Last Name',
                        validator: (value) => Validators.name(value, context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Phone Number',
                  hint: '+20 100 000 0000',
                  validator: (value) => Validators.phone(value, context),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Email Address',
                  hint: 'example@email.com',
                  validator: (value) => Validators.email(value, context),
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.deepTeal, width: 1.4),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.medical_services_outlined,
                        color: AppColors.deepTeal,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(child: Text('Select your specialty')),
                      const Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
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
                    border: Border.all(color: AppColors.deepTeal, width: 1.4),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lock_outline, color: AppColors.deepTeal),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          obscureText: !_passwordVisible,
                          validator: (value) =>
                              Validators.password(value, context),
                          decoration: InputDecoration(
                            hintText: '••••••••',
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
                    border: Border.all(color: AppColors.deepTeal, width: 1.4),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lock_outline, color: AppColors.deepTeal),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          obscureText: !_confirmPasswordVisible,
                          validator: (value) =>
                              Validators.password(value, context),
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: const Text('Male'),
                        selected: _gender == 'Male',
                        onSelected: (_) => setState(() => _gender = 'Male'),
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
                        onSelected: (_) => setState(() => _gender = 'Female'),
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
                Container(
                  height: 124,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.image_outlined,
                      size: 40,
                      color: Color(0xFF7F8B99),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    label: 'Create new Account',
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        context.push(RouteNames.otpVerification);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
