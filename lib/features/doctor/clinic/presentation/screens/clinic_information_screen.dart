import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/app_text_styles.dart';
import '../../../../../../core/widgets/app_button.dart';
import '../../../../../../core/widgets/app_text_field.dart';
import '../../../../../../core/utils/validators.dart';
import '../../../../../../routing/route_names.dart';

class ClinicInformationScreen extends StatefulWidget {
  const ClinicInformationScreen({super.key});

  @override
  State<ClinicInformationScreen> createState() =>
      _ClinicInformationScreenState();
}

class _ClinicInformationScreenState extends State<ClinicInformationScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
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
                    'Clinic Information',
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _sectionLabel('Clinic Name'),
                      AppTextField(
                        hint: 'Clinic name',
                        prefixIcon: const Icon(
                          Icons.home_outlined,
                          color: AppColors.deepTeal,
                        ),
                        validator: (value) => Validators.name(value, context),
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('Governorate'),
                      _selectorRow(
                        label: 'Choose governorate',
                        icon: Icons.location_on_outlined,
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('City'),
                      _selectorRow(
                        label: 'Choose city',
                        icon: Icons.location_city_outlined,
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('Clinic Location'),
                      _selectorRow(
                        label: 'Search for your clinic location on the map',
                        icon: Icons.map_outlined,
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('Consultation Fee'),
                      AppTextField(
                        hint: 'Enter the consultation fee',
                        prefixIcon: const Icon(
                          Icons.attach_money_rounded,
                          color: AppColors.deepTeal,
                        ),
                        validator: (value) => Validators.required(
                          value,
                          'Consultation Fee',
                          context,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('Clinic Mobile Number'),
                      AppTextField(
                        hint: '+20 100 000 0000',
                        prefixIcon: const Icon(
                          Icons.phone_outlined,
                          color: AppColors.deepTeal,
                        ),
                        validator: (value) => Validators.phone(value, context),
                      ),
                      const SizedBox(height: 16),
                      _sectionLabel('Clinic Features'),
                      _featureCheckbox('Elevator'),
                      _featureCheckbox('Air Conditioning'),
                      _featureCheckbox('Electronic Payment'),
                      _featureCheckbox('TV Screen'),
                      const SizedBox(height: 16),
                      _sectionLabel('Clinic Photos'),
                      Container(
                        height: 88,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE5E5E5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.image_outlined,
                          color: Color(0xFFA8AEB7),
                          size: 42,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          label: 'Next',
                          onPressed: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              context.push(RouteNames.clinicWorkingHours);
                            }
                          },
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

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: AppTextStyles.body.copyWith(
          color: AppColors.deepTeal,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _selectorRow({required String label, required IconData icon}) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.deepTeal, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.deepTeal, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.body.copyWith(
                color: const Color(0xFF8A8F98),
              ),
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.deepTeal,
          ),
        ],
      ),
    );
  }

  Widget _featureCheckbox(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Checkbox(
            value: false,
            onChanged: (_) {},
            activeColor: AppColors.deepTeal,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Text(
            label,
            style: AppTextStyles.body.copyWith(color: const Color(0xFF4B5563)),
          ),
        ],
      ),
    );
  }
}
