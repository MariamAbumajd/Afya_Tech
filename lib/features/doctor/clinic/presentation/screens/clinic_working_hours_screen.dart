import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/app_text_styles.dart';
import '../../../../../../core/widgets/app_button.dart';
import '../../../../../../routing/route_names.dart';
import '../../../../../../core/state/working_hours_state.dart';

class ClinicWorkingHoursScreen extends StatefulWidget {
  const ClinicWorkingHoursScreen({super.key});

  @override
  State<ClinicWorkingHoursScreen> createState() =>
      _ClinicWorkingHoursScreenState();
}

class _ClinicWorkingHoursScreenState extends State<ClinicWorkingHoursScreen> {
  bool _hasAttemptedSubmit = false;
  bool _isLoading = false;

  late List<WorkingDay> _days;

  @override
  void initState() {
    super.initState();
    // Create a local deep copy of the global state for editing
    _days = WorkingHoursState().days.map((d) => WorkingDay(
      name: d.name,
      isEnabled: d.isEnabled,
      sessions: d.sessions.map((s) => WorkingSession(startTime: s.startTime, endTime: s.endTime)).toList(),
    )).toList();
  }

  int _timeToMinutes(String timeStr) {
    if (timeStr.isEmpty) return -1;
    try {
      final parts = timeStr.trim().split(' ');
      if (parts.length != 2) return -1;
      final timeParts = parts[0].split(':');
      if (timeParts.length != 2) return -1;
      int hours = int.parse(timeParts[0]);
      int minutes = int.parse(timeParts[1]);
      if (parts[1].toUpperCase() == 'PM' && hours != 12) hours += 12;
      if (parts[1].toUpperCase() == 'AM' && hours == 12) hours = 0;
      return hours * 60 + minutes;
    } catch (e) {
      return -1;
    }
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final int hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final String minute = time.minute.toString().padLeft(2, '0');
    final String period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  Future<void> _selectTime(WorkingSession session, bool isStart) async {
    final String currentTimeStr = isStart ? session.startTime : session.endTime;
    TimeOfDay initialTime = const TimeOfDay(hour: 9, minute: 0);
    
    if (currentTimeStr.isNotEmpty) {
      final parts = currentTimeStr.trim().split(' ');
      if (parts.length == 2) {
        final timeParts = parts[0].split(':');
        if (timeParts.length == 2) {
          int h = int.tryParse(timeParts[0]) ?? 9;
          int m = int.tryParse(timeParts[1]) ?? 0;
          if (parts[1].toUpperCase() == 'PM' && h != 12) h += 12;
          if (parts[1].toUpperCase() == 'AM' && h == 12) h = 0;
          initialTime = TimeOfDay(hour: h, minute: m);
        }
      }
    }

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.deepTeal,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF1F2937),
            ),
            dialogTheme: const DialogThemeData(backgroundColor: Colors.white),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          session.startTime = _formatTimeOfDay(picked);
        } else {
          session.endTime = _formatTimeOfDay(picked);
        }
      });
    }
  }

  String? _validateSession(WorkingDay day, int idx) {
    if (!day.isEnabled) return null;
    final session = day.sessions[idx];
    
    final startMin = _timeToMinutes(session.startTime);
    final endMin = _timeToMinutes(session.endTime);

    if (startMin == -1 || endMin == -1) {
      return 'Please select both start and end time.';
    }

    if (endMin <= startMin) {
      return 'End time must be later than start time.';
    }

    for (int i = 0; i < day.sessions.length; i++) {
      if (i == idx) continue;
      final other = day.sessions[i];
      final oStartMin = _timeToMinutes(other.startTime);
      final oEndMin = _timeToMinutes(other.endTime);

      if (oStartMin == -1 || oEndMin == -1) continue;

      if (startMin < oEndMin && endMin > oStartMin) {
        return 'Working hours cannot overlap.';
      }
    }

    return null;
  }

  bool _isScheduleValid() {
    bool hasEnabledDay = false;
    for (var day in _days) {
      if (!day.isEnabled) continue;
      hasEnabledDay = true;
      if (day.sessions.isEmpty) return false;
      for (int i = 0; i < day.sessions.length; i++) {
        if (_validateSession(day, i) != null) {
          return false;
        }
      }
    }
    return hasEnabledDay;
  }

  void _submitForm() async {
    setState(() {
      _isLoading = true;
      _hasAttemptedSubmit = true;
    });

    await Future.delayed(const Duration(milliseconds: 500)); // Simulate saving

    if (mounted) {
      WorkingHoursState().updateDays(_days);
      setState(() {
        _isLoading = false;
      });
      // The pop works if we came from Profile, otherwise go router to next step during signup.
      // Since it's reused, context.pop is safest if we can pop, but if this is part of a strict flow, 
      // we check if we can pop. If not, push next route.
      if (GoRouter.of(context).canPop()) {
        context.pop();
      } else {
        context.push(RouteNames.bookingSettings);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: AbsorbPointer(
          absorbing: _isLoading,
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
                        'Clinic Working Hours',
                        style: AppTextStyles.headline.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "Select your clinic's working days and hours",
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
                    ..._days.map((day) => _dayCard(day)),
                    if (_hasAttemptedSubmit && !_days.any((d) => d.isEnabled))
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 16),
                        child: Text(
                          'Please select at least one working day.',
                          style: TextStyle(color: Colors.red.shade700, fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                      ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (!_isScheduleValid()) {
                            setState(() => _hasAttemptedSubmit = true);
                          }
                        },
                        child: _isLoading
                            ? const Center(
                                child: CircularProgressIndicator(color: AppColors.deepTeal),
                              )
                            : AppButton(
                                label: 'Next',
                                onPressed: _isScheduleValid() ? _submitForm : null,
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
    );
  }

  Widget _dayCard(WorkingDay day) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  day.name,
                  style: AppTextStyles.title.copyWith(
                    color: const Color(0xFF1F2937),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Semantics(
                label: 'Toggle ${day.name}',
                child: Switch(
                  value: day.isEnabled,
                  activeThumbColor: AppColors.deepTeal,
                  onChanged: (val) {
                    setState(() {
                      day.isEnabled = val;
                      if (val && day.sessions.isEmpty) {
                        day.sessions.add(WorkingSession());
                      }
                    });
                  },
                ),
              ),
            ],
          ),
          if (day.isEnabled) ...[
            const SizedBox(height: 12),
            ...day.sessions.asMap().entries.map((entry) {
              int idx = entry.key;
              WorkingSession session = entry.value;
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xFFF4F6F8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            idx == 0 ? 'Morning Session' : 'Evening Session',
                            style: AppTextStyles.subtitle.copyWith(
                              color: const Color(0xFF4B5563),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Semantics(
                                      label: 'Start time for ${day.name}',
                                      child: GestureDetector(
                                        onTap: () => _selectTime(session, true),
                                        child: _timePill(session.startTime),
                                      ),
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 8),
                                    child: Icon(
                                      Icons.arrow_right_alt_rounded,
                                      color: AppColors.deepTeal,
                                    ),
                                  ),
                                  Expanded(
                                    child: Semantics(
                                      label: 'End time for ${day.name}',
                                      child: GestureDetector(
                                        onTap: () => _selectTime(session, false),
                                        child: _timePill(session.endTime),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (_validateSession(day, idx) != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(
                                    _validateSession(day, idx)!,
                                    style: TextStyle(color: Colors.red.shade700, fontSize: 12),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Semantics(
                      label: 'Delete session',
                      child: IconButton(
                        onPressed: () {
                        setState(() {
                          day.sessions.removeAt(idx);
                          if (day.sessions.isEmpty) {
                            day.isEnabled = false;
                          }
                        });
                      },
                      icon: const Icon(Icons.delete_outline_rounded),
                      color: AppColors.deepTeal,
                    ),
                    ),
                  ],
                ),
              );
            }),
            if (day.sessions.length < 2)
              Semantics(
                label: 'Add an evening session to ${day.name}',
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      day.sessions.add(WorkingSession(
                          startTime: '05:00 PM', endTime: '09:00 PM'));
                    });
                  },
                  child: const Text(
                    '+ Add an Evening Session',
                    style: TextStyle(
                      color: AppColors.deepTeal,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _timePill(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFC9D8DF)),
      ),
      child: Text(
        value,
        style: AppTextStyles.caption.copyWith(color: const Color(0xFF6B7280)),
      ),
    );
  }
}
