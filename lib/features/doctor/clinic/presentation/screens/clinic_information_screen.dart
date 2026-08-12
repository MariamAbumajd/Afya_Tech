import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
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
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  bool _isLoading = false;

  final _nameController = TextEditingController();
  final _feeController = TextEditingController();
  final _phoneController = TextEditingController();

  final _cityFieldKey = GlobalKey<FormFieldState<String>>();

  String? _selectedGovernorate;
  String? _selectedCity;
  String? _selectedLocation;
  
  final Map<String, List<String>> _locations = {
    'Cairo': ['Nasr City', 'Maadi', 'Heliopolis', 'New Cairo', 'Downtown'],
    'Giza': ['Dokki', 'Mohandeseen', '6th of October', 'Sheikh Zayed', 'Haram'],
    'Alexandria': ['Smouha', 'Sidi Gaber', 'Miami', 'Borg El Arab'],
    'Qalyubia': ['Banha', 'Shubra El Kheima', 'Qalyub', 'Khanka'],
    'Port Said': ['Port Fouad', 'Al Sharq', 'Al Arab', 'Al Manakh'],
    'Suez': ['Arbaeen', 'Suez', 'Ganayen', 'Faisal'],
    'Damietta': ['Damietta', 'New Damietta', 'Kafr Saad', 'Faraskour'],
    'Dakahlia': ['Mansoura', 'Talkha', 'Mit Ghamr', 'Dekernes'],
    'Sharqia': ['Zagazig', '10th of Ramadan', 'Minya Al Qamh', 'Bilbeis'],
    'Kafr El Sheikh': ['Kafr El Sheikh', 'Desouk', 'Metoubes', 'Baltim'],
    'Gharbia': ['Tanta', 'El Mahalla El Kubra', 'Zifta', 'Kafr El Zayat'],
    'Monufia': ['Shibin El Kom', 'Sadat City', 'Ashmoun', 'Menouf'],
    'Beheira': ['Damanhour', 'Kafr El Dawwar', 'Rashid', 'Edku'],
    'Ismailia': ['Ismailia', 'Fayed', 'Qantara West', 'Abu Suwir'],
    'Fayoum': ['Fayoum', 'Senoures', 'Ibsheway', 'Tamiya'],
    'Beni Suef': ['Beni Suef', 'Nasser', 'Biba', 'Al Wasta'],
    'Minya': ['Minya', 'Maghagha', 'Mallawi', 'Beni Mazar'],
    'Assiut': ['Assiut', 'Dairut', 'Manfalut', 'Abu Tig'],
    'Sohag': ['Sohag', 'Akhmim', 'Girga', 'Tahta'],
    'Qena': ['Qena', 'Nagaa Hammadi', 'Qus', 'Abu Tesht'],
    'Luxor': ['Luxor', 'Esna', 'Armant', 'Karnak'],
    'Aswan': ['Aswan', 'Kom Ombo', 'Edfu', 'Daraw'],
    'Red Sea': ['Hurghada', 'Safaga', 'Marsa Alam', 'Ras Gharib'],
    'New Valley': ['Kharga', 'Dakhla', 'Farafra', 'Baris'],
    'Matrouh': ['Marsa Matrouh', 'Alamein', 'Dabaa', 'Sidi Barrani'],
    'North Sinai': ['Arish', 'Sheikh Zuweid', 'Rafah', 'Bir al-Abed'],
    'South Sinai': ['Sharm El Sheikh', 'Dahab', 'Nuweiba', 'Tur Sinai'],
  };
  
  final Map<String, bool> _features = {
    'Elevator': false,
    'Air Conditioning': false,
    'Electronic Payment': false,
    'TV Screen': false,
  };

  String? _selectedPhotoPath;

  @override
  void dispose() {
    _nameController.dispose();
    _feeController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _validateForm() {
    setState(() {});
  }

  bool _isFormValid() {
    if (_nameController.text.trim().isEmpty) return false;
    if (_selectedGovernorate == null) return false;
    if (_selectedCity == null) return false;
    if (_selectedLocation == null) return false;
    if (_feeController.text.trim().isEmpty) return false;
    if (_phoneController.text.trim().isEmpty) return false;
    if (_selectedPhotoPath == null) return false;
    if (!_features.values.any((e) => e)) return false;

    if (!RegExp(r'^[\u0600-\u06FFa-zA-Z0-9\s.,!?-]+$').hasMatch(_nameController.text.trim())) return false;
    final fee = double.tryParse(_feeController.text.trim());
    if (fee == null || fee <= 0) return false;
    if (!RegExp(r'^(010|011|012|015)[0-9]{8}$').hasMatch(_phoneController.text.trim())) return false;

    return true;
  }

  Future<void> _submit() async {
    if (_isLoading) return;

    setState(() {
      _autovalidateMode = AutovalidateMode.onUserInteraction;
    });

    if (_formKey.currentState?.validate() ?? false) {
      if (!_isFormValid()) return;

      setState(() {
        _isLoading = true;
      });

      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        context.push(RouteNames.clinicWorkingHours);
      }
    }
  }

  void _showSelectorBottomSheet({
    required String title,
    required List<String> items,
    required FormFieldState<String> state,
    required void Function(String) onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          builder: (context, scrollController) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    title,
                    style: AppTextStyles.headline.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.deepTeal,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return ListTile(
                        title: Text(item, style: AppTextStyles.body),
                        onTap: () {
                          Navigator.pop(context);
                          state.didChange(item);
                          onSelected(item);
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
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
                child: AbsorbPointer(
                  absorbing: _isLoading,
                  child: Form(
                    key: _formKey,
                    autovalidateMode: _autovalidateMode,
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _sectionLabel('Clinic Name'),
                      AppTextField(
                        controller: _nameController,
                        hint: 'Clinic name',
                        prefixIcon: const Icon(
                          Icons.home_outlined,
                          color: AppColors.deepTeal,
                        ),
                        validator: (value) => Validators.clinicName(value, context),
                        onChanged: (_) => _validateForm(),
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('Governorate'),
                      FormField<String>(
                        validator: (value) => value == null ? 'Please select a governorate.' : null,
                        builder: (state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  _showSelectorBottomSheet(
                                    title: 'Select Governorate',
                                    items: _locations.keys.toList(),
                                    state: state,
                                    onSelected: (val) {
                                      setState(() {
                                        _selectedGovernorate = val;
                                        _selectedCity = null;
                                      });
                                      _cityFieldKey.currentState?.didChange(null);
                                      _validateForm();
                                    },
                                  );
                                },
                                child: _selectorRow(
                                  label: state.value ?? 'Choose governorate',
                                  icon: Icons.location_on_outlined,
                                  hasError: state.hasError,
                                ),
                              ),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6, left: 12),
                                  child: Text(
                                    state.errorText!,
                                    style: TextStyle(color: Colors.red.shade700, fontSize: 12),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('City'),
                      FormField<String>(
                        key: _cityFieldKey,
                        validator: (value) => value == null ? 'Please select a city.' : null,
                        builder: (state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (_selectedGovernorate == null) {
                                    state.didChange(null);
                                    state.validate();
                                    return;
                                  }
                                  _showSelectorBottomSheet(
                                    title: 'Select City',
                                    items: _locations[_selectedGovernorate] ?? [],
                                    state: state,
                                    onSelected: (val) {
                                      setState(() {
                                        _selectedCity = val;
                                      });
                                      _validateForm();
                                    },
                                  );
                                },
                                child: _selectorRow(
                                  label: state.value ?? 'Choose city',
                                  icon: Icons.location_city_outlined,
                                  hasError: state.hasError,
                                ),
                              ),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6, left: 12),
                                  child: Text(
                                    state.errorText!,
                                    style: TextStyle(color: Colors.red.shade700, fontSize: 12),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('Clinic Location'),
                      FormField<String>(
                        validator: (value) => value == null ? 'Please select your clinic location.' : null,
                        builder: (state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return SimpleDialog(
                                        title: const Text('Select Location'),
                                        children: [
                                          SimpleDialogOption(
                                            onPressed: () {
                                              Navigator.pop(context);
                                              state.didChange('Mock Location Selected');
                                              setState(() { _selectedLocation = 'Mock Location Selected'; });
                                              _validateForm();
                                            },
                                            child: const Padding(
                                              padding: EdgeInsets.symmetric(vertical: 8.0),
                                              child: Text('Mock Location Selected', style: TextStyle(fontSize: 16)),
                                            ),
                                          ),
                                          SimpleDialogOption(
                                            onPressed: () {
                                              Navigator.pop(context);
                                              state.didChange('Clinic Address');
                                              setState(() { _selectedLocation = 'Clinic Address'; });
                                              _validateForm();
                                            },
                                            child: const Padding(
                                              padding: EdgeInsets.symmetric(vertical: 8.0),
                                              child: Text('Clinic Address', style: TextStyle(fontSize: 16)),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                child: _selectorRow(
                                  label: state.value ?? 'Search for your clinic location on the map',
                                  icon: Icons.map_outlined,
                                  hasError: state.hasError,
                                ),
                              ),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6, left: 12),
                                  child: Text(
                                    state.errorText!,
                                    style: TextStyle(color: Colors.red.shade700, fontSize: 12),
                                  ),
                                )
                              else
                                Padding(
                                  padding: const EdgeInsets.only(top: 6, left: 12),
                                  child: Text(
                                    'Tap to select your clinic location.',
                                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('Consultation Fee'),
                      AppTextField(
                        controller: _feeController,
                        hint: 'Enter the consultation fee',
                        prefixIcon: const Icon(
                          Icons.attach_money_rounded,
                          color: AppColors.deepTeal,
                        ),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        validator: (value) => Validators.consultationFee(value, context),
                        onChanged: (_) => _validateForm(),
                      ),
                      const SizedBox(height: 14),
                      _sectionLabel('Clinic Mobile Number'),
                      AppTextField(
                        controller: _phoneController,
                        hint: '+20 100 000 0000',
                        prefixIcon: const Icon(
                          Icons.phone_outlined,
                          color: AppColors.deepTeal,
                        ),
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(11),
                        ],
                        validator: (value) => Validators.egyptianPhone(value, context),
                        onChanged: (_) => _validateForm(),
                      ),
                      const SizedBox(height: 16),
                      _sectionLabel('Clinic Features'),
                      FormField<bool>(
                        validator: (value) {
                          if (!_features.values.any((element) => element)) {
                            return 'Please select at least one clinic feature.';
                          }
                          return null;
                        },
                        builder: (state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ..._features.keys.map((key) => _featureCheckbox(key, state)),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6, left: 12),
                                  child: Text(
                                    state.errorText!,
                                    style: TextStyle(color: Colors.red.shade700, fontSize: 12),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _sectionLabel('Clinic Photos'),
                      FormField<String>(
                        validator: (value) => value == null ? 'Please upload at least one clinic photo.' : null,
                        builder: (state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  FilePickerResult? result = await FilePicker.pickFiles(
                                    type: FileType.image,
                                  );

                                  if (result != null && result.files.single.path != null) {
                                    state.didChange(result.files.single.path!);
                                    setState(() { _selectedPhotoPath = result.files.single.path!; });
                                    _validateForm();
                                  }
                                },
                                child: Container(
                                  height: 88,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE5E5E5),
                                    borderRadius: BorderRadius.circular(10),
                                    border: state.hasError ? Border.all(color: Colors.red.shade700, width: 1.5) : null,
                                  ),
                                  child: Center(
                                    child: state.value != null
                                        ? const Icon(
                                            Icons.check_circle_outline,
                                            color: AppColors.deepTeal,
                                            size: 42,
                                          )
                                        : const Icon(
                                            Icons.image_outlined,
                                            color: Color(0xFFA8AEB7),
                                            size: 42,
                                          ),
                                  ),
                                ),
                              ),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6, left: 12),
                                  child: Text(
                                    state.errorText!,
                                    style: TextStyle(color: Colors.red.shade700, fontSize: 12),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          label: 'Next',
                          isLoading: _isLoading,
                          onPressed: _isFormValid() ? _submit : null,
                        ),
                      ),
                    ],
                  ),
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

  Widget _selectorRow({required String label, required IconData icon, bool hasError = false}) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: hasError ? Colors.red.shade700 : AppColors.deepTeal, width: 1.5),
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

  Widget _featureCheckbox(String label, FormFieldState<bool> state) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Checkbox(
            value: _features[label],
            onChanged: (val) {
              setState(() {
                _features[label] = val ?? false;
              });
              state.didChange(true);
              _validateForm();
            },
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
