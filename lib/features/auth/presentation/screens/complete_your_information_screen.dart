import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../routing/route_names.dart';
import '../../../../core/utils/validators.dart';

class CompleteYourInformationScreen extends StatefulWidget {
  const CompleteYourInformationScreen({super.key});

  @override
  State<CompleteYourInformationScreen> createState() =>
      _CompleteYourInformationScreenState();
}

class _CompleteYourInformationScreenState
    extends State<CompleteYourInformationScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _jobTitle;
  final List<String> _selectedServices = [];
  final List<String> _selectedQualifications = [];
  final _aboutController = TextEditingController();
  final _academicController = TextEditingController();
  final _aboutFocus = FocusNode();
  final _academicFocus = FocusNode();
  bool _isLoading = false;
  bool _hasAttemptedSubmit = false;
  
  bool get _isFormValid {
    if (_jobTitle == null) return false;
    if (_selectedServices.isEmpty) return false;
    if (Validators.aboutDoctor(_aboutController.text, context) != null) return false;
    if (_selectedQualifications.isEmpty) return false;
    if (_selectedQualifications.contains('Other')) {
      if (Validators.academicQualifications(_academicController.text, context) != null) return false;
    }
    return true;
  }

  final List<String> _jobTitles = [
    'General Practitioner',
    'Specialist',
    'Consultant',
    'Professor',
  ];

  final List<String> _availableServices = [
    'Consultation',
    'Follow-up',
    'Surgery',
    'Check-up',
    'Emergency',
    'Therapy',
  ];

  final List<String> _availableQualifications = [
    'MBBCh',
    'MSc',
    'MD',
    'Diploma',
    'Egyptian Board',
    'Arab Board',
    'Fellowship',
    'Other',
  ];

  @override
  void dispose() {
    _aboutController.dispose();
    _academicController.dispose();
    _aboutFocus.dispose();
    _academicFocus.dispose();
    super.dispose();
  }

  void _showServicesDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Select Services',
                style: TextStyle(color: AppColors.deepTeal, fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: _availableServices.map((service) {
                    return CheckboxListTile(
                      title: Text(service),
                      activeColor: AppColors.deepTeal,
                      value: _selectedServices.contains(service),
                      onChanged: (bool? checked) {
                        setDialogState(() {
                          if (checked == true) {
                            _selectedServices.add(service);
                          } else {
                            _selectedServices.remove(service);
                          }
                        });
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Done', style: TextStyle(color: AppColors.deepTeal)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showQualificationsDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Select Qualifications',
                style: TextStyle(color: AppColors.deepTeal, fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: _availableQualifications.map((qual) {
                    return CheckboxListTile(
                      title: Text(qual),
                      activeColor: AppColors.deepTeal,
                      value: _selectedQualifications.contains(qual),
                      onChanged: (bool? checked) {
                        setDialogState(() {
                          if (checked == true) {
                            _selectedQualifications.add(qual);
                          } else {
                            _selectedQualifications.remove(qual);
                            if (qual == 'Other') {
                              _academicController.clear();
                            }
                          }
                        });
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Done', style: TextStyle(color: AppColors.deepTeal)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _handleSubmit() async {
    setState(() => _hasAttemptedSubmit = true);
    
    // Trim text fields
    _aboutController.text = _aboutController.text.trim();
    _academicController.text = _academicController.text.trim();

    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedServices.isEmpty || _selectedQualifications.isEmpty) return;
      if (!_isFormValid) return;

      setState(() => _isLoading = true);
      FocusManager.instance.primaryFocus?.unfocus();

      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;
      setState(() => _isLoading = false);
      context.go(RouteNames.myClinic);
    }
  }

  InputDecoration _commonDecoration(IconData icon, String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.body.copyWith(color: const Color(0xFF646A73)),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 14, right: 12, top: 4, bottom: 4),
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: const Color(0xFFE7F6F7),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.deepTeal, size: 20),
        ),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.deepTeal, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.deepTeal, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.deepTeal, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 22),
              color: const Color(0xFF66C6D1),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                      ),
                      iconSize: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Complete Your Information',
                    style: AppTextStyles.headline.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Form(
                  key: _formKey,
                  autovalidateMode: _hasAttemptedSubmit ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      _buildSectionLabel('Job Title'),
                      DropdownButtonFormField<String>(
                        initialValue: _jobTitle,
                        icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.deepTeal),
                        decoration: _commonDecoration(Icons.person, 'Select Job Title'),
                        items: _jobTitles.map((title) => DropdownMenuItem(
                          value: title,
                          child: Text(title, style: AppTextStyles.body),
                        )).toList(),
                        onChanged: _isLoading ? null : (v) => setState(() => _jobTitle = v),
                        validator: (v) => v == null ? 'Please select your job title.' : null,
                      ),
                      const SizedBox(height: 18),
                      _buildSectionLabel('Services Provided by the Doctor'),
                      GestureDetector(
                        onTap: _isLoading ? null : _showServicesDialog,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: (_hasAttemptedSubmit && _selectedServices.isEmpty) ? Colors.red : AppColors.deepTeal,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE7F6F7),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.health_and_safety, color: AppColors.deepTeal, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Choose your service',
                                  style: AppTextStyles.body.copyWith(color: const Color(0xFF646A73)),
                                ),
                              ),
                              const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: AppColors.deepTeal,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_hasAttemptedSubmit && _selectedServices.isEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 8.0, left: 14),
                          child: Text(
                            'Please select at least one service.',
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      if (_selectedServices.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _selectedServices.map((service) => Chip(
                              label: Text(service, style: const TextStyle(color: Colors.white)),
                              backgroundColor: AppColors.deepTeal,
                              deleteIconColor: Colors.white,
                              onDeleted: () => setState(() => _selectedServices.remove(service)),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            )).toList(),
                          ),
                        ),
                      const SizedBox(height: 18),
                      _buildSectionLabel('About the Doctor'),
                      Semantics(
                        label: 'About the Doctor Input',
                        child: TextFormField(
                          controller: _aboutController,
                          focusNode: _aboutFocus,
                          enabled: !_isLoading,
                          keyboardType: TextInputType.multiline,
                          textInputAction: TextInputAction.next,
                          onChanged: (_) => setState(() {}),
                          onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_academicFocus),
                          maxLength: 500,
                          maxLines: 4,
                          minLines: 1,
                          decoration: _commonDecoration(Icons.person_pin_circle_outlined, 'Write information about yourself').copyWith(
                            counterText: '${_aboutController.text.length} / 500',
                          ),
                          validator: (v) => Validators.aboutDoctor(v, context),
                        ),
                      ),
                      const SizedBox(height: 18),
                      _buildSectionLabel('Academic Qualifications'),
                      GestureDetector(
                        onTap: _isLoading ? null : _showQualificationsDialog,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: (_hasAttemptedSubmit && _selectedQualifications.isEmpty) ? Colors.red : AppColors.deepTeal,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE7F6F7),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.menu_book_outlined, color: AppColors.deepTeal, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Choose your qualifications',
                                  style: AppTextStyles.body.copyWith(color: const Color(0xFF646A73)),
                                ),
                              ),
                              const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: AppColors.deepTeal,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_hasAttemptedSubmit && _selectedQualifications.isEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 8.0, left: 14),
                          child: Text(
                            'Please select at least one qualification.',
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      if (_selectedQualifications.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _selectedQualifications.map((qual) => Chip(
                              label: Text(qual, style: const TextStyle(color: Colors.white)),
                              backgroundColor: AppColors.deepTeal,
                              deleteIconColor: Colors.white,
                              onDeleted: () => setState(() {
                                _selectedQualifications.remove(qual);
                                if (qual == 'Other') {
                                  _academicController.clear();
                                }
                              }),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            )).toList(),
                          ),
                        ),
                      if (_selectedQualifications.contains('Other')) ...[
                        const SizedBox(height: 12),
                        Semantics(
                          label: 'Academic Qualifications Input',
                          child: TextFormField(
                            controller: _academicController,
                            focusNode: _academicFocus,
                            enabled: !_isLoading,
                            keyboardType: TextInputType.multiline,
                            textInputAction: TextInputAction.done,
                            onChanged: (_) => setState(() {}),
                            onFieldSubmitted: (_) => _handleSubmit(),
                            maxLength: 300,
                            maxLines: 4,
                            minLines: 1,
                            decoration: _commonDecoration(Icons.edit, 'List your academic qualifications').copyWith(
                              counterText: '${_academicController.text.length} / 300',
                            ),
                            validator: (v) {
                              if (_selectedQualifications.contains('Other')) {
                                return Validators.academicQualifications(v, context);
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: _isLoading 
                          ? const Center(child: CircularProgressIndicator(color: AppColors.deepTeal))
                          : AppButton(
                              label: 'Next',
                              onPressed: _isFormValid ? _handleSubmit : null,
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
    );
  }

  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: AppTextStyles.body.copyWith(
          color: AppColors.deepTeal,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
