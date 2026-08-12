import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/app_text_styles.dart';
import '../../../../../../core/widgets/app_button.dart';
import '../../../../../../routing/route_names.dart';

class BookingSettingsScreen extends StatefulWidget {
  const BookingSettingsScreen({super.key});

  @override
  State<BookingSettingsScreen> createState() => _BookingSettingsScreenState();
}

class _BookingSettingsScreenState extends State<BookingSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _hasAttemptedSubmit = false;
  bool _isLoading = false;

  String? _consultationDuration;
  bool _cashPayment = false;
  bool _electronicPayment = false;

  bool _virtualQueue = true;
  bool _priorityQueue = false;

  final List<String> _durations = [
    '5 min',
    '10 min',
    '15 min',
    '20 min',
    '25 min',
    '30 min',
    '35 min',
    '40 min',
    '45 min',
    '50 min',
    '55 min',
    '60 min',
    '75 min',
    '90 min',
    '105 min',
    '120 min',
  ];

  bool _isFormValid() {
    return _consultationDuration != null &&
        _durations.contains(_consultationDuration) &&
        (_cashPayment || _electronicPayment);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: AbsorbPointer(
          absorbing: _isLoading,
          child: Form(
            key: _formKey,
            autovalidateMode: _hasAttemptedSubmit
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
          child: Column(
            children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Booking Settings',
                        style: AppTextStyles.headline.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Set Your Appointment Preferences',
                        style: AppTextStyles.body.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Consultation Details',
                            style: AppTextStyles.title.copyWith(
                              color: AppColors.deepTeal,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Consultation Duration',
                            style: AppTextStyles.body.copyWith(
                              color: const Color(0xFF1F2937),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Semantics(
                            label: 'Consultation Duration',
                            child: DropdownButtonFormField<String>(
                              initialValue: _consultationDuration,
                              isExpanded: true,
                              icon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: AppColors.deepTeal,
                              ),
                              hint: const Text(
                                'Choose...',
                                style: TextStyle(color: Color(0xFF9AA0A8)),
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 14,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: Color(0xFF9AD0DB),
                                    width: 1.5,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: Color(0xFF9AD0DB),
                                    width: 1.5,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                    color: Colors.red.shade700,
                                    width: 1.5,
                                  ),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                    color: Colors.red.shade700,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                              items: _durations
                                  .map((d) => DropdownMenuItem(
                                        value: d,
                                        child: Text(d),
                                      ))
                                  .toList(),
                              onChanged: (val) {
                                setState(() {
                                  _consultationDuration = val;
                                });
                              },
                              validator: (val) {
                                if (val == null || val.isEmpty || !_durations.contains(val)) {
                                  return 'Please select a consultation duration.';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment Methods',
                            style: AppTextStyles.title.copyWith(
                              color: AppColors.deepTeal,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 14),
                          FormField<bool>(
                            validator: (_) {
                              if (!_cashPayment && !_electronicPayment) {
                                return 'Please select at least one payment method.';
                              }
                              return null;
                            },
                            builder: (state) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Semantics(
                                        label: 'Cash Payment',
                                        child: Checkbox(
                                          value: _cashPayment,
                                          side: const BorderSide(
                                            color: AppColors.deepTeal,
                                          ),
                                          onChanged: (val) {
                                            setState(() {
                                              _cashPayment = val ?? false;
                                            });
                                            state.didChange(val);
                                          },
                                          activeColor: AppColors.deepTeal,
                                        ),
                                      ),
                                      const Text(
                                        'Cash',
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Semantics(
                                        label: 'Electronic Payment',
                                        child: Checkbox(
                                          value: _electronicPayment,
                                          side: const BorderSide(
                                            color: AppColors.deepTeal,
                                          ),
                                          onChanged: (val) {
                                            setState(() {
                                              _electronicPayment = val ?? false;
                                            });
                                            state.didChange(val);
                                          },
                                          activeColor: AppColors.deepTeal,
                                        ),
                                      ),
                                      const Text(
                                        'Electronic Payment',
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                  if (state.hasError)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8, left: 12),
                                      child: Text(
                                        state.errorText!,
                                        style: TextStyle(
                                          color: Colors.red.shade700,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Queue Settings',
                            style: AppTextStyles.title.copyWith(
                              color: AppColors.deepTeal,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Enable Virtual Queue',
                                      style: AppTextStyles.subtitle.copyWith(
                                        color: const Color(0xFF1F2937),
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      "Allows patients to track their position in the queue",
                                      style: AppTextStyles.caption.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Semantics(
                                label: 'Enable Virtual Queue',
                                child: Switch(
                                  value: _virtualQueue,
                                  activeThumbColor: AppColors.deepTeal,
                                  onChanged: (value) =>
                                      setState(() => _virtualQueue = value),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Enable Priority Queue',
                                      style: AppTextStyles.subtitle.copyWith(
                                        color: const Color(0xFF1F2937),
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'For priority patients with an additional fee',
                                      style: AppTextStyles.caption.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Semantics(
                                label: 'Enable Priority Queue',
                                child: Switch(
                                  value: _priorityQueue,
                                  activeThumbColor: AppColors.deepTeal,
                                  onChanged: (value) =>
                                      setState(() => _priorityQueue = value),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (!_isFormValid() && !_isLoading) {
                            setState(() {
                              _hasAttemptedSubmit = true;
                            });
                            _formKey.currentState?.validate();
                          }
                        },
                        child: _isLoading
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.deepTeal,
                                ),
                              )
                            : AppButton(
                                label: 'Next',
                                onPressed: _isFormValid() && !_isLoading
                                    ? () async {
                                        if (_formKey.currentState!.validate()) {
                                          setState(() => _isLoading = true);
                                          await Future.delayed(
                                              const Duration(seconds: 2));
                                          if (context.mounted) {
                                            setState(() => _isLoading = false);
                                            context.push(
                                                RouteNames.applicationSubmitted);
                                          }
                                        }
                                      }
                                    : null,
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
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
