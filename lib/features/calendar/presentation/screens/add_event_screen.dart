// lib/features/calendar/presentation/screens/add_event_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:app/features/calendar/data/models/event_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/calendar/presentation/providers/event_form_provider.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';

enum RecurrenceType {
  doesNotRepeat,
  daily,
  weeklyOnDay,
  monthlyOnDay,
  yearlyOnDay,
  specificDays,
  custom
}

enum EndDateType { never, onDate, afterOccurrences }

class AddEventScreen extends ConsumerStatefulWidget {
  final Event? initialEvent;
  final String? eventId;

  const AddEventScreen({
    super.key,
    this.initialEvent,
    this.eventId,
  });

  @override
  ConsumerState<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends ConsumerState<AddEventScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeEvent();
    });
  }

  Future<void> _initializeEvent() async {
    if (widget.initialEvent != null) {
      ref.read(eventFormProvider.notifier).initialize(widget.initialEvent!);
    } else if (widget.eventId != null) {
      final eventRepo = ref.read(eventRepositoryProvider);
      final event = await eventRepo.getEventById(widget.eventId!);
      if (event != null && mounted) {
        ref.read(eventFormProvider.notifier).initialize(event);
      }
    } else {
      final userProfile = ref.read(currentUserProfileProvider).value;
      final authUser = ref.read(authStateStreamProvider).value;
      if (userProfile != null && authUser != null) {
        ref.read(eventFormProvider.notifier).updateGroupId(userProfile.groupId ?? '');
        ref.read(eventFormProvider.notifier).updateCreatedBy(authUser.uid);
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() => _currentStep++);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _saveEvent() async {
    final event = ref.read(eventFormProvider);

    if (event.title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an event title')),
      );
      return;
    }

    try {
      final eventRepo = ref.read(eventRepositoryProvider);

      if (widget.eventId != null) {
        await eventRepo.updateEvent(event.copyWith(id: widget.eventId));
      } else {
        await eventRepo.createEvent(event);
      }

      if (mounted) {
        context.pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.eventId != null ? 'Event updated!' : 'Event created!'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.eventId != null ? 'Edit Event' : 'Add Event'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          // Step indicator
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: List.generate(3, (index) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 4,
                    decoration: BoxDecoration(
                      color: index <= _currentStep
                          ? Theme.of(context).primaryColor
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),

          // Form steps
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                _Step1EventDetails(),
                _Step2Schedule(),
                _Step3AdditionalDetails(),
              ],
            ),
          ),

          // Navigation buttons
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _previousStep,
                      child: const Text('Back'),
                    ),
                  ),
                if (_currentStep > 0) const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _currentStep == 2 ? _saveEvent : _nextStep,
                    child: Text(_currentStep == 2 ? 'Save Event' : 'Next'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// STEP 1: Event Details (Title and Category)
// ============================================================================

class _Step1EventDetails extends ConsumerWidget {
  const _Step1EventDetails();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final event = ref.watch(eventFormProvider);
    final notifier = ref.read(eventFormProvider.notifier);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Event Details',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          TextFormField(
            initialValue: event.title,
            decoration: const InputDecoration(
              labelText: 'Event Title',
              hintText: 'Doctor appointment, Birthday party...',
              border: OutlineInputBorder(),
            ),
            onChanged: notifier.updateTitle,
          ),
          const SizedBox(height: 24),

          const Text('Category', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),

          _CategoryOption(
            title: 'Medical & Care',
            subtitle: 'Doctor visits, therapy, hospital checkups',
            icon: Icons.medical_services,
            color: Colors.blue,
            isSelected: event.category == EventCategory.medicalCare,
            onTap: () => notifier.updateCategory(EventCategory.medicalCare),
          ),
          const SizedBox(height: 12),

          _CategoryOption(
            title: 'Social & Leisure',
            subtitle: 'Family visits, calls, gatherings, walks',
            icon: Icons.people,
            color: Colors.green,
            isSelected: event.category == EventCategory.socialLeisure,
            onTap: () => notifier.updateCategory(EventCategory.socialLeisure),
          ),
          const SizedBox(height: 12),

          _CategoryOption(
            title: 'Special Events',
            subtitle: 'Birthdays, anniversaries, holidays',
            icon: Icons.celebration,
            color: Colors.purple,
            isSelected: event.category == EventCategory.specialEvents,
            onTap: () => notifier.updateCategory(EventCategory.specialEvents),
          ),
        ],
      ),
    );
  }
}

class _CategoryOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? color.withOpacity(0.1) : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
            if (isSelected) Icon(Icons.check_circle, color: color),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// STEP 2: Schedule (Date, Time, Recurrence, End Date)
// ============================================================================

class _Step2Schedule extends ConsumerStatefulWidget {
  const _Step2Schedule();

  @override
  ConsumerState<_Step2Schedule> createState() => _Step2ScheduleState();
}

class _Step2ScheduleState extends ConsumerState<_Step2Schedule> {
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  bool _isAllDay = false;
  RecurrenceType _recurrenceType = RecurrenceType.doesNotRepeat;
  EndDateType _endDateType = EndDateType.never;
  DateTime? _endDate;
  Set<int> _selectedWeekdays = {};
  int _customInterval = 1;
  EventIntervalUnit _customUnit = EventIntervalUnit.weeks;

  @override
  Widget build(BuildContext context) {
    final event = ref.watch(eventFormProvider);
    final notifier = ref.read(eventFormProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Schedule',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),

        // Date Selector
        ListTile(
          leading: const Icon(Icons.calendar_today),
          title: const Text('Date'),
          subtitle: Text(DateFormat('EEEE, MMMM d, yyyy').format(_selectedDate)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: _selectedDate,
              firstDate: DateTime.now(),
              lastDate: DateTime(2100),
            );
            if (picked != null) {
              setState(() => _selectedDate = picked);
              _updateFrequency(notifier);
            }
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!),
          ),
        ),
        const SizedBox(height: 12),

        // All Day Toggle
        SwitchListTile(
          title: const Text('All Day Event'),
          value: _isAllDay,
          onChanged: (value) {
            setState(() => _isAllDay = value);
            _updateFrequency(notifier);
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!),
          ),
        ),
        const SizedBox(height: 12),

        // Time Selector (only if not all day)
        if (!_isAllDay)
          ListTile(
            leading: const Icon(Icons.access_time),
            title: const Text('Time'),
            subtitle: Text(_selectedTime.format(context)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: _selectedTime,
              );
              if (picked != null) {
                setState(() => _selectedTime = picked);
                _updateFrequency(notifier);
              }
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey[300]!),
            ),
          ),
        if (!_isAllDay) const SizedBox(height: 12),

        const Divider(height: 32),

        // Recurrence Selector
        ListTile(
          leading: const Icon(Icons.repeat),
          title: const Text('Repeat'),
          subtitle: Text(_getRecurrenceLabel()),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () => _showRecurrenceDialog(notifier),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!),
          ),
        ),
        const SizedBox(height: 12),

        // Specific Days Selector (only for specificDays recurrence)
        if (_recurrenceType == RecurrenceType.specificDays) ...[
          const Text(
            'Select Days',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          _buildWeekdaySelector(),
          const SizedBox(height: 12),
        ],

        // End Date Configuration (only for recurring events)
        if (_recurrenceType != RecurrenceType.doesNotRepeat && !_isAllDay) ...[
          const Divider(height: 32),
          const Text(
            'Ends',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          RadioListTile<EndDateType>(
            title: const Text('Never'),
            value: EndDateType.never,
            groupValue: _endDateType,
            onChanged: (val) {
              setState(() {
                _endDateType = val!;
                _endDate = null;
              });
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey[300]!),
            ),
          ),
          const SizedBox(height: 8),
          RadioListTile<EndDateType>(
            title: const Text('On Date'),
            value: EndDateType.onDate,
            groupValue: _endDateType,
            onChanged: (val) => setState(() => _endDateType = val!),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey[300]!),
            ),
          ),
          if (_endDateType == EndDateType.onDate) ...[
            const SizedBox(height: 8),
            ListTile(
              title: Text(
                _endDate == null
                    ? 'Select end date'
                    : DateFormat('MMMM d, yyyy').format(_endDate!),
              ),
              leading: const Icon(Icons.event),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _endDate ?? _selectedDate.add(const Duration(days: 30)),
                  firstDate: _selectedDate.add(const Duration(days: 1)),
                  lastDate: DateTime(2100),
                );
                if (picked != null) {
                  setState(() => _endDate = picked);
                }
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey[300]!),
              ),
            ),
          ],
        ],
      ],
    );
  }

  Widget _buildWeekdaySelector() {
    final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return Wrap(
      spacing: 8,
      children: List.generate(7, (index) {
        final dayNum = index + 1;
        final isSelected = _selectedWeekdays.contains(dayNum);
        return FilterChip(
          label: Text(weekdays[index]),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              if (selected) {
                _selectedWeekdays.add(dayNum);
              } else {
                _selectedWeekdays.remove(dayNum);
              }
            });
            _updateFrequency(ref.read(eventFormProvider.notifier));
          },
        );
      }),
    );
  }

  String _getRecurrenceLabel() {
    return switch (_recurrenceType) {
      RecurrenceType.doesNotRepeat => 'Does not repeat',
      RecurrenceType.daily => 'Daily',
      RecurrenceType.weeklyOnDay => 'Weekly on ${DateFormat('EEEE').format(_selectedDate)}',
      RecurrenceType.monthlyOnDay => 'Monthly on day ${_selectedDate.day}',
      RecurrenceType.yearlyOnDay => 'Yearly on ${DateFormat('MMMM d').format(_selectedDate)}',
      RecurrenceType.specificDays => _selectedWeekdays.isEmpty
          ? 'Specific days (none selected)'
          : 'Specific days (${_selectedWeekdays.length} selected)',
      RecurrenceType.custom => 'Every $_customInterval ${_getUnitLabel(_customUnit)}',
    };
  }

  String _getUnitLabel(EventIntervalUnit unit) {
    switch (unit) {
      case EventIntervalUnit.days:
        return _customInterval == 1 ? 'day' : 'days';
      case EventIntervalUnit.weeks:
        return _customInterval == 1 ? 'week' : 'weeks';
      case EventIntervalUnit.months:
        return _customInterval == 1 ? 'month' : 'months';
      case EventIntervalUnit.years:
        return _customInterval == 1 ? 'year' : 'years';
      case EventIntervalUnit.hours:
        return _customInterval == 1 ? 'hour' : 'hours';
    }
  }

  void _showRecurrenceDialog(EventFormNotifier notifier) {
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (builderContext, setDialogState) => AlertDialog(
          title: const Text('Repeat'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildRecurrenceOption('Does not repeat', RecurrenceType.doesNotRepeat, notifier, dialogContext),
                _buildRecurrenceOption('Daily', RecurrenceType.daily, notifier, dialogContext),
                _buildRecurrenceOption(
                    'Weekly on ${DateFormat('EEEE').format(_selectedDate)}', RecurrenceType.weeklyOnDay, notifier, dialogContext),
                _buildRecurrenceOption('Monthly on day ${_selectedDate.day}', RecurrenceType.monthlyOnDay, notifier, dialogContext),
                _buildRecurrenceOption(
                    'Yearly on ${DateFormat('MMMM d').format(_selectedDate)}', RecurrenceType.yearlyOnDay, notifier, dialogContext),
                _buildRecurrenceOption('Specific days of week', RecurrenceType.specificDays, notifier, dialogContext),
                const Divider(height: 16),
                _buildCustomOption(notifier, setDialogState, builderContext),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecurrenceOption(String label, RecurrenceType type, EventFormNotifier notifier, BuildContext dialogContext) {
    return RadioListTile<RecurrenceType>(
      title: Text(label),
      value: type,
      groupValue: _recurrenceType,
      onChanged: (val) {
        // Close dialog first using the dialog context
        Navigator.pop(dialogContext);

        // Then update state if still mounted
        if (mounted) {
          setState(() => _recurrenceType = val!);
          _updateFrequency(notifier);
        }
      },
    );
  }

  Widget _buildCustomOption(EventFormNotifier notifier, StateSetter setDialogState, BuildContext builderContext) {
    final isCustomSelected = _recurrenceType == RecurrenceType.custom;
    final customLabel = isCustomSelected
        ? 'Every $_customInterval ${_getUnitLabel(_customUnit)}'
        : 'Custom';

    return ListTile(
      leading: Icon(
        Icons.tune,
        color: isCustomSelected ? Theme.of(context).primaryColor : null,
      ),
      title: Text(
        'Custom',
        style: TextStyle(
          fontWeight: isCustomSelected ? FontWeight.w600 : FontWeight.normal,
          color: isCustomSelected ? Theme.of(context).primaryColor : null,
        ),
      ),
      subtitle: isCustomSelected
          ? Text(
              customLabel,
              style: TextStyle(
                color: Theme.of(context).primaryColor.withOpacity(0.7),
                fontSize: 12,
              ),
            )
          : const Text('Configure custom repeat'),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () async {
        final result = await Navigator.push<Map<String, dynamic>>(
          builderContext,
          MaterialPageRoute(
            builder: (context) => _CustomRecurrenceScreen(
              initialInterval: _customInterval,
              initialUnit: _customUnit,
            ),
          ),
        );

        if (result != null && mounted) {
          setState(() {
            _recurrenceType = RecurrenceType.custom;
            _customInterval = result['interval'] as int;
            _customUnit = result['unit'] as EventIntervalUnit;
          });
          setDialogState(() {}); // Update dialog UI
          _updateFrequency(notifier);
        }
      },
    );
  }

  void _updateFrequency(EventFormNotifier notifier) {
    final timeStr = '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}';

    if (_isAllDay) {
      notifier.updateFrequency(EventFrequency.allDay(
        startDate: _selectedDate,
        endDate: _endDate,
      ));
      return;
    }

    switch (_recurrenceType) {
      case RecurrenceType.doesNotRepeat:
        // For single events, use custom with 1 day interval (won't repeat)
        notifier.updateFrequency(EventFrequency.custom(
          intervalValue: 999999, // Very large number to indicate no repeat
          unit: EventIntervalUnit.years,
          time: timeStr,
        ));
        break;
      case RecurrenceType.daily:
        notifier.updateFrequency(EventFrequency.everyDay(time: timeStr));
        break;
      case RecurrenceType.weeklyOnDay:
        notifier.updateFrequency(EventFrequency.weekdays(
          weekDays: [_selectedDate.weekday],
          time: timeStr,
        ));
        break;
      case RecurrenceType.monthlyOnDay:
        notifier.updateFrequency(EventFrequency.custom(
          intervalValue: 1,
          unit: EventIntervalUnit.months,
          time: timeStr,
        ));
        break;
      case RecurrenceType.yearlyOnDay:
        notifier.updateFrequency(EventFrequency.custom(
          intervalValue: 1,
          unit: EventIntervalUnit.years,
          time: timeStr,
        ));
        break;
      case RecurrenceType.specificDays:
        if (_selectedWeekdays.isNotEmpty) {
          notifier.updateFrequency(EventFrequency.weekdays(
            weekDays: _selectedWeekdays.toList()..sort(),
            time: timeStr,
          ));
        }
        break;
      case RecurrenceType.custom:
        notifier.updateFrequency(EventFrequency.custom(
          intervalValue: _customInterval,
          unit: _customUnit,
          time: timeStr,
        ));
        break;
    }
  }
}

// ============================================================================
// Custom Recurrence Configuration Screen
// ============================================================================

class _CustomRecurrenceScreen extends StatefulWidget {
  final int initialInterval;
  final EventIntervalUnit initialUnit;

  const _CustomRecurrenceScreen({
    required this.initialInterval,
    required this.initialUnit,
  });

  @override
  State<_CustomRecurrenceScreen> createState() => _CustomRecurrenceScreenState();
}

class _CustomRecurrenceScreenState extends State<_CustomRecurrenceScreen> {
  late TextEditingController _intervalController;
  late EventIntervalUnit _selectedUnit;

  @override
  void initState() {
    super.initState();
    _intervalController = TextEditingController(text: widget.initialInterval.toString());
    _selectedUnit = widget.initialUnit;
  }

  @override
  void dispose() {
    _intervalController.dispose();
    super.dispose();
  }

  String _getUnitLabel(EventIntervalUnit unit) {
    final interval = int.tryParse(_intervalController.text) ?? 1;
    switch (unit) {
      case EventIntervalUnit.hours:
        return interval == 1 ? 'hour' : 'hours';
      case EventIntervalUnit.days:
        return interval == 1 ? 'day' : 'days';
      case EventIntervalUnit.weeks:
        return interval == 1 ? 'week' : 'weeks';
      case EventIntervalUnit.months:
        return interval == 1 ? 'month' : 'months';
      case EventIntervalUnit.years:
        return interval == 1 ? 'year' : 'years';
    }
  }

  @override
  Widget build(BuildContext context) {
    final interval = int.tryParse(_intervalController.text) ?? 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Repeat'),
        actions: [
          TextButton(
            onPressed: () {
              final interval = int.tryParse(_intervalController.text);
              if (interval != null && interval > 0) {
                Navigator.pop(context, {
                  'interval': interval,
                  'unit': _selectedUnit,
                });
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a valid number')),
                );
              }
            },
            child: const Text('Done', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Repeat every',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // Interval Input
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _intervalController,
                  decoration: const InputDecoration(
                    labelText: 'Every',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 3,
                child: DropdownButtonFormField<EventIntervalUnit>(
                  value: _selectedUnit,
                  decoration: const InputDecoration(
                    labelText: 'Unit',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: EventIntervalUnit.hours,
                      child: Text(_getUnitLabel(EventIntervalUnit.hours)),
                    ),
                    DropdownMenuItem(
                      value: EventIntervalUnit.days,
                      child: Text(_getUnitLabel(EventIntervalUnit.days)),
                    ),
                    DropdownMenuItem(
                      value: EventIntervalUnit.weeks,
                      child: Text(_getUnitLabel(EventIntervalUnit.weeks)),
                    ),
                    DropdownMenuItem(
                      value: EventIntervalUnit.months,
                      child: Text(_getUnitLabel(EventIntervalUnit.months)),
                    ),
                    DropdownMenuItem(
                      value: EventIntervalUnit.years,
                      child: Text(_getUnitLabel(EventIntervalUnit.years)),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedUnit = value);
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Preview
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Preview',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[700],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Event will repeat every $interval ${_getUnitLabel(_selectedUnit)}',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Quick presets
          const Text(
            'Quick Presets',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildPresetChip('Every 2 weeks', 2, EventIntervalUnit.weeks),
              _buildPresetChip('Every 3 days', 3, EventIntervalUnit.days),
              _buildPresetChip('Every 6 months', 6, EventIntervalUnit.months),
              _buildPresetChip('Every 2 months', 2, EventIntervalUnit.months),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPresetChip(String label, int interval, EventIntervalUnit unit) {
    return ActionChip(
      label: Text(label),
      onPressed: () {
        setState(() {
          _intervalController.text = interval.toString();
          _selectedUnit = unit;
        });
      },
    );
  }
}

// ============================================================================
// STEP 3: Additional Details (Description, Location, Reminders)
// ============================================================================

class _Step3AdditionalDetails extends ConsumerWidget {
  const _Step3AdditionalDetails();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final event = ref.watch(eventFormProvider);
    final notifier = ref.read(eventFormProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Additional Details',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),

        // Description
        TextFormField(
          initialValue: event.description,
          decoration: const InputDecoration(
            labelText: 'Description (optional)',
            hintText: 'Add notes about this event',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.notes),
          ),
          maxLines: 3,
          onChanged: notifier.updateDescription,
        ),
        const SizedBox(height: 16),

        // Location
        TextFormField(
          initialValue: event.location,
          decoration: const InputDecoration(
            labelText: 'Location (optional)',
            hintText: 'Hospital, Home, etc.',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.location_on),
          ),
          onChanged: notifier.updateLocation,
        ),

        const Divider(height: 32),

        // Reminders section
        const Text(
          'Reminders',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        DropdownButtonFormField<int>(
          value: event.reminderMinutesBefore,
          decoration: InputDecoration(
            labelText: 'Remind me before',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: const Icon(Icons.notifications),
          ),
          items: [0, 5, 10, 15, 20, 30, 60, 120, 1440]
              .map((m) => DropdownMenuItem(
                    value: m,
                    child: Text(_getReminderLabel(m)),
                  ))
              .toList(),
          onChanged: (value) {
            if (value != null) notifier.updateReminderMinutes(value);
          },
        ),
        const SizedBox(height: 16),

        SwitchListTile(
          title: const Text('Use critical alarm sound'),
          subtitle: const Text('Sound will play even in silent mode'),
          value: event.useAlarm,
          onChanged: notifier.updateUseAlarm,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!),
          ),
        ),
      ],
    );
  }

  String _getReminderLabel(int minutes) {
    if (minutes == 0) return 'At time of event';
    if (minutes < 60) return '$minutes minutes before';
    if (minutes == 60) return '1 hour before';
    if (minutes == 120) return '2 hours before';
    if (minutes == 1440) return '1 day before';
    return '$minutes minutes before';
  }
}
