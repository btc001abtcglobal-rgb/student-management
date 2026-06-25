import 'package:flutter/material.dart';
import 'package:student_management/core/routes/app_routes.dart';

// Color constants - extracted for reusability and maintainability
class AppColors {
  static const Color primary = Color(0xFF013FC2);
  static const Color secondary = Color(0xFF6366F1);
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF8B5CF6);
}

// Data models for type safety
class DashboardStats {
  final int totalStudents;
  final int totalTeachers;
  final int feesCollected;
  final int attendancePercentage;
  final int newAdmissions;
  final int pendingFees;

  const DashboardStats({
    required this.totalStudents,
    required this.totalTeachers,
    required this.feesCollected,
    required this.attendancePercentage,
    required this.newAdmissions,
    required this.pendingFees,
  });
}

class Event {
  final String title;
  final String time;
  final String type;
  final String location;

  const Event({
    required this.title,
    required this.time,
    required this.type,
    required this.location,
  });
}

class Activity {
  final String action;
  final String description;
  final String time;
  final IconData icon;
  final Color color;

  const Activity({
    required this.action,
    required this.description,
    required this.time,
    required this.icon,
    required this.color,
  });
}

// Data repository abstraction
abstract class DashboardRepository {
  DashboardStats getStats();
  List<Event> getTodaysEvents();
  List<Activity> getRecentActivities();
  void addEvent(Event event);
}

class MockDashboardRepository implements DashboardRepository {
  final List<Event> _events = [
    const Event(
      title: 'Staff Meeting',
      time: '10:00 AM',
      type: 'meeting',
      location: 'Conference Room',
    ),
    const Event(
      title: 'Parent-Teacher Meeting',
      time: '2:00 PM',
      type: 'meeting',
      location: 'Main Hall',
    ),
    const Event(
      title: 'Science Fair',
      time: '11:00 AM',
      type: 'event',
      location: 'Science Block',
    ),
  ];

  @override
  DashboardStats getStats() {
    return const DashboardStats(
      totalStudents: 1247,
      totalTeachers: 68,
      feesCollected: 856430,
      attendancePercentage: 94,
      newAdmissions: 23,
      pendingFees: 124500,
    );
  }

  @override
  List<Event> getTodaysEvents() {
    return _events;
  }

  @override
  List<Activity> getRecentActivities() {
    return const [
      Activity(
        action: 'New admission',
        description: 'Rahul Sharma joined Class 9B',
        time: '2 hours ago',
        icon: Icons.person_add_rounded,
        color: Color(0xFF10B981),
      ),
      Activity(
        action: 'Fee payment',
        description: 'Monthly fees collected from 45 students',
        time: '4 hours ago',
        icon: Icons.payment_rounded,
        color: Color(0xFF8B5CF6),
      ),
      Activity(
        action: 'Attendance marked',
        description: 'Class 8A attendance: 92%',
        time: '6 hours ago',
        icon: Icons.assignment_turned_in_rounded,
        color: Color(0xFF013FC2),
      ),
    ];
  }

  @override
  void addEvent(Event event) {
    _events.add(event);
  }
}

// Event Form Dialog
class AddEventDialog extends StatefulWidget {
  final Function(Event) onEventAdded;

  const AddEventDialog({super.key, required this.onEventAdded});

  @override
  State<AddEventDialog> createState() => _AddEventDialogState();
}

class _AddEventDialogState extends State<AddEventDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _timeController = TextEditingController();
  final _locationController = TextEditingController();
  String _selectedType = 'meeting';

  @override
  void dispose() {
    _titleController.dispose();
    _timeController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _saveEvent() {
    if (_formKey.currentState!.validate()) {
      final newEvent = Event(
        title: _titleController.text.trim(),
        time: _timeController.text.trim(),
        type: _selectedType,
        location: _locationController.text.trim(),
      );
      widget.onEventAdded(newEvent);
      Navigator.of(context).pop();
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _timeController.text = picked.format(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.event_rounded, color: AppColors.primary, size: 24),
                  const SizedBox(width: 12),
                  Text(
                    'Add New Event',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Event Title
              Text(
                'Event Title',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: 'Enter event title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.3),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter event title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Event Time
              Text(
                'Event Time',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _timeController,
                readOnly: true,
                onTap: _selectTime,
                decoration: InputDecoration(
                  hintText: 'Select time',
                  suffixIcon: Icon(
                    Icons.access_time_rounded,
                    color: AppColors.textSecondary,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.3),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please select event time';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Event Type
              Text(
                'Event Type',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.3),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                ),
                items: const [
                  DropdownMenuItem(value: 'meeting', child: Text('Meeting')),
                  DropdownMenuItem(value: 'event', child: Text('Event')),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedType = value!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Location
              Text(
                'Location',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _locationController,
                decoration: InputDecoration(
                  hintText: 'Enter location',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.3),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter location';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveEvent,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Save Event',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Calendar Dialog
class CalendarDialog extends StatelessWidget {
  const CalendarDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isTablet = size.width > 600;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(isSmall ? 16 : 20),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          maxWidth: isTablet ? 500 : double.infinity,
          maxHeight: size.height * 0.8,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 32,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(isSmall ? 20 : 24),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.calendar_today_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'School Calendar',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Upcoming events and schedules',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),

            // Calendar Content
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(isSmall ? 16 : 20),
                child: Column(
                  children: [
                    // Month Header
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.chevron_left_rounded),
                            onPressed: () {},
                            color: AppColors.textSecondary,
                          ),
                          Text(
                            'December 2024',
                            style: TextStyle(
                              fontSize: isSmall ? 16 : 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.chevron_right_rounded),
                            onPressed: () {},
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Week Days
                    Row(
                      children: ['S', 'M', 'T', 'W', 'T', 'F', 'S']
                          .map(
                            (day) => Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                child: Text(
                                  day,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textSecondary,
                                    fontSize: isSmall ? 12 : 13,
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    // Calendar Grid
                    Expanded(
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 7,
                              childAspectRatio: 1.2,
                            ),
                        itemCount: 42, // 6 weeks
                        itemBuilder: (context, index) {
                          final day = index - 2; // Adjust for starting day
                          final isCurrentMonth = day >= 1 && day <= 31;
                          final isToday = day == 15; // Example current day

                          return Container(
                            margin: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: isToday
                                  ? AppColors.primary
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                isCurrentMonth ? day.toString() : '',
                                style: TextStyle(
                                  color: isToday
                                      ? Colors.white
                                      : isCurrentMonth
                                      ? AppColors.textPrimary
                                      : AppColors.textSecondary,
                                  fontWeight: isToday
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  fontSize: isSmall ? 12 : 13,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Upcoming Events
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Upcoming Events',
                            style: TextStyle(
                              fontSize: isSmall ? 16 : 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildCalendarEvent(
                            'Staff Meeting',
                            'Dec 15, 10:00 AM',
                            AppColors.info,
                          ),
                          _buildCalendarEvent(
                            'Science Fair',
                            'Dec 18, 11:00 AM',
                            AppColors.success,
                          ),
                          _buildCalendarEvent(
                            'Parent-Teacher Meeting',
                            'Dec 20, 2:00 PM',
                            AppColors.warning,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarEvent(String title, String time, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12,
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

// Recent Activities Dialog
class RecentActivitiesDialog extends StatelessWidget {
  final List<Activity> activities;

  const RecentActivitiesDialog({super.key, required this.activities});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isTablet = size.width > 600;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(isSmall ? 16 : 20),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          maxWidth: isTablet ? 500 : double.infinity,
          maxHeight: size.height * 0.8,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 32,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(isSmall ? 20 : 24),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.history_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent Activities',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'All recent system activities',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),

            // Activities List
            Expanded(
              child: activities.isEmpty
                  ? _buildEmptyActivities(isSmall)
                  : ListView.builder(
                      padding: EdgeInsets.all(isSmall ? 16 : 20),
                      itemCount: activities.length,
                      itemBuilder: (context, index) {
                        final activity = activities[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: _ActivityItemWidget(
                            activity: activity,
                            isSmall: isSmall,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyActivities(bool isSmall) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(isSmall ? 40 : 60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isSmall ? 80 : 100,
              height: isSmall ? 80 : 100,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.history_toggle_off_rounded,
                color: const Color(0xFF94A3B8),
                size: isSmall ? 40 : 50,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'No Activities',
              style: TextStyle(
                fontSize: isSmall ? 16 : 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'No recent activities found',
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                color: const Color(0xFF64748B),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Notification data for admin
final List<Map<String, dynamic>> adminNotifications = [
  {
    'title': 'New Student Admission',
    'message': 'Rahul Sharma admitted to Class 9B',
    'time': '10 min ago',
    'icon': Icons.person_add_rounded,
    'color': AppColors.success,
    'isRead': false,
  },
  {
    'title': 'Fee Payment Received',
    'message': 'Monthly fees collected from 45 students',
    'time': '1 hour ago',
    'icon': Icons.payment_rounded,
    'color': AppColors.info,
    'isRead': false,
  },
  {
    'title': 'Attendance Report',
    'message': 'Class 8A attendance: 92% this week',
    'time': '2 hours ago',
    'icon': Icons.assignment_turned_in_rounded,
    'color': AppColors.primary,
    'isRead': true,
  },
  {
    'title': 'Staff Meeting Reminder',
    'message': 'Weekly staff meeting at 3:00 PM',
    'time': '5 hours ago',
    'icon': Icons.meeting_room_rounded,
    'color': AppColors.warning,
    'isRead': true,
  },
  {
    'title': 'System Update',
    'message': 'New features added to admin panel',
    'time': '1 day ago',
    'icon': Icons.update_rounded,
    'color': AppColors.secondary,
    'isRead': true,
  },
];

// NOTIFICATION POPUP METHOD - Same as Teacher Dashboard
void _showNotificationsPopup(BuildContext context) {
  final size = MediaQuery.of(context).size;
  final isSmall = size.width < 360;
  final isTablet = size.width > 600;

  showDialog(
    context: context,
    barrierColor: Colors.black.withOpacity(0.4),
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(isSmall ? 16 : 20),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            maxWidth: isTablet ? 500 : double.infinity,
            maxHeight: size.height * 0.8,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 32,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(isSmall ? 20 : 24),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.notifications_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Notifications',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isSmall ? 18 : 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${adminNotifications.where((n) => !n['isRead']).length} unread messages',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: isSmall ? 13 : 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              // Notifications List
              Expanded(
                child: adminNotifications.isEmpty
                    ? _buildEmptyNotifications(isSmall)
                    : ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: adminNotifications.length,
                        itemBuilder: (context, index) {
                          final notification = adminNotifications[index];
                          return _buildNotificationItem(
                            notification,
                            isSmall,
                            index == adminNotifications.length - 1,
                          );
                        },
                      ),
              ),

              // Footer
              Container(
                padding: EdgeInsets.all(isSmall ? 16 : 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Swipe to dismiss',
                        style: TextStyle(
                          color: const Color(0xFF64748B),
                          fontSize: isSmall ? 12 : 13,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Mark all as read',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: isSmall ? 12 : 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// EMPTY NOTIFICATIONS WIDGET
Widget _buildEmptyNotifications(bool isSmall) {
  return Center(
    child: Padding(
      padding: EdgeInsets.all(isSmall ? 40 : 60),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: isSmall ? 80 : 100,
            height: isSmall ? 80 : 100,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              Icons.notifications_off_rounded,
              color: const Color(0xFF94A3B8),
              size: isSmall ? 40 : 50,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'No Notifications',
            style: TextStyle(
              fontSize: isSmall ? 16 : 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'You\'re all caught up!',
            style: TextStyle(
              fontSize: isSmall ? 13 : 14,
              color: const Color(0xFF64748B),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

// NOTIFICATION ITEM WIDGET
Widget _buildNotificationItem(
  Map<String, dynamic> notification,
  bool isSmall,
  bool isLast,
) {
  return Container(
    margin: EdgeInsets.only(
      left: isSmall ? 16 : 20,
      right: isSmall ? 16 : 20,
      top: isSmall ? 12 : 16,
      bottom: isLast ? (isSmall ? 12 : 16) : 0,
    ),
    padding: EdgeInsets.all(isSmall ? 14 : 16),
    decoration: BoxDecoration(
      color: notification['isRead']
          ? const Color(0xFFF8FAFC)
          : AppColors.primary.withOpacity(0.05),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: notification['isRead']
            ? const Color(0xFFE2E8F0)
            : AppColors.primary.withOpacity(0.2),
        width: notification['isRead'] ? 1 : 1.5,
      ),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: notification['color'].withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            notification['icon'],
            color: notification['color'],
            size: isSmall ? 18 : 20,
          ),
        ),
        const SizedBox(width: 12),

        // Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      notification['title'],
                      style: TextStyle(
                        fontSize: isSmall ? 14 : 15,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (!notification['isRead'])
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                notification['message'],
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  color: const Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    size: isSmall ? 12 : 14,
                    color: const Color(0xFF94A3B8),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    notification['time'],
                    style: TextStyle(
                      fontSize: isSmall ? 11 : 12,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                  const Spacer(),
                  if (notification['isRead'])
                    Text(
                      'Read',
                      style: TextStyle(
                        fontSize: isSmall ? 11 : 12,
                        color: const Color(0xFF10B981),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// RIGHT SIDE DRAWER FOR ADMIN
Widget _buildAdminDrawer(bool isSmall, BuildContext context) {
  return Drawer(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(32),
        bottomLeft: Radius.circular(32),
      ),
    ),
    child: Container(
      color: AppColors.primary,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
            child: Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white30, width: 3),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text(
                        "Admin User",
                        maxLines: 2,
                        overflow: TextOverflow.visible,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Text(
                      "School Administrator",
                      style: TextStyle(fontSize: 13, color: Colors.white70),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  bottomLeft: Radius.circular(32),
                ),
              ),
              child: ListView(
                padding: EdgeInsets.all(isSmall ? 16 : 20),
                children: [
                  _buildDrawerItem(
                    icon: Icons.dashboard_rounded,
                    title: "Dashboard",
                    isSelected: true,
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.people_alt_rounded,
                    title: "Student Management",
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.school_rounded,
                    title: "Teacher Management",
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.assignment_rounded,
                    title: "Attendance",
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.attach_money_rounded,
                    title: "Fee Management",
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.calendar_today_rounded,
                    title: "Events & Calendar",
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.analytics_rounded,
                    title: "Reports & Analytics",
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.notifications_rounded,
                    title: "Notifications",
                    isSmall: isSmall,
                    context: context,
                  ),

                  const SizedBox(height: 20),
                  const Divider(color: Color(0xFFE2E8F0)),
                  const SizedBox(height: 10),

                  _buildDrawerItem(
                    icon: Icons.settings_rounded,
                    title: "Settings",
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.help_rounded,
                    title: "Help & Support",
                    isSmall: isSmall,
                    context: context,
                  ),
                  _buildDrawerItem(
                    icon: Icons.logout_rounded,
                    title: "Logout",
                    isSmall: isSmall,
                    textColor: const Color(0xFFEF4444),
                    iconColor: const Color(0xFFEF4444),
                    context: context,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

// DRAWER ITEM
Widget _buildDrawerItem({
  required IconData icon,
  required String title,
  bool isSelected = false,
  required bool isSmall,
  Color? textColor,
  Color? iconColor,
  required BuildContext context,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 4),
    decoration: BoxDecoration(
      color: isSelected
          ? AppColors.primary.withOpacity(0.1)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      border: isSelected
          ? Border.all(color: AppColors.primary, width: 1.5)
          : null,
    ),
    child: ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : (iconColor ?? const Color(0xFF64748B)).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          color: isSelected
              ? Colors.white
              : (iconColor ?? const Color(0xFF64748B)),
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: isSmall ? 15 : 16,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
          color: isSelected
              ? AppColors.primary
              : (textColor ?? const Color(0xFF1E293B)),
        ),
      ),
      onTap: () {
        // Handle navigation for each item
        Navigator.pop(context);
      },
    ),
  );
}

// Navigation key removed as it was causing null check errors

// Widget builders - extracted for better organization
class _HeaderWidget extends StatelessWidget {
  final bool isSmall;

  const _HeaderWidget({required this.isSmall});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 20 : 24,
        vertical: 18,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Menu Button
          Builder(
            builder: (context) => _IconButtonWidget(
              icon: Icons.menu_rounded,
              isSmall: isSmall,
              onTap: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(child: _HeaderTitleWidget()),
          const SizedBox(width: 16),

          // Notification Icon
          _IconButtonWidget(
            icon: Icons.notifications_none_rounded,
            isSmall: isSmall,
            onTap: () => _showNotificationsPopup(context),
          ),

          const SizedBox(width: 12),

          // Chat Icon
          _IconButtonWidget(
            icon: Icons.chat_bubble_outline_rounded,
            isSmall: isSmall,
            onTap: () {
              // TODO: navigation or popup
              Navigator.pushNamed(context, AppRoutes.teacherChatList);
            },
          ),
        ],
      ),
    );
  }
}

class _HeaderTitleWidget extends StatelessWidget {
  const _HeaderTitleWidget();

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 360;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Admin Dashboard",
          style: TextStyle(
            fontSize: isSmall ? 17 : 19,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          "Good Morning!",
          style: TextStyle(
            fontSize: isSmall ? 13 : 14,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _IconButtonWidget extends StatelessWidget {
  final IconData icon;
  final bool isSmall;
  final VoidCallback onTap;

  const _IconButtonWidget({
    required this.icon,
    required this.isSmall,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isSmall ? 44 : 48,
      height: isSmall ? 44 : 48,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconButton(
        icon: Icon(
          icon,
          color: const Color(0xFF475569),
          size: isSmall ? 20 : 22,
        ),
        onPressed: onTap,
      ),
    );
  }
}

class _WelcomeCardWidget extends StatelessWidget {
  final bool isSmall;

  const _WelcomeCardWidget({required this.isSmall});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        20,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: EdgeInsets.all(isSmall ? 20 : 24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary, AppColors.secondary],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 25,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              const Expanded(child: _WelcomeTextWidget()),
              const SizedBox(width: 20),
              _WelcomeIllustrationWidget(isSmall: isSmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeTextWidget extends StatelessWidget {
  const _WelcomeTextWidget();

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 360;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Welcome back, Admin!",
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "Here's your institution overview for today",
          style: TextStyle(
            fontSize: isSmall ? 13 : 14,
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: isSmall ? 12 : 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "Last updated: Today, 9:00 AM",
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmall ? 12 : 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _WelcomeIllustrationWidget extends StatelessWidget {
  final bool isSmall;

  const _WelcomeIllustrationWidget({required this.isSmall});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isSmall ? 70 : 80,
      height: isSmall ? 70 : 80,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.school_rounded,
        color: Colors.white,
        size: isSmall ? 35 : 40,
      ),
    );
  }
}

class _KeyMetricsWidget extends StatelessWidget {
  final bool isSmall;
  final DashboardStats stats;

  const _KeyMetricsWidget({required this.isSmall, required this.stats});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          children: [
            const _KeyMetricsHeaderWidget(),
            const SizedBox(height: 16),
            _StatsGridWidget(stats: stats, isSmall: isSmall),
          ],
        ),
      ),
    );
  }
}

class _KeyMetricsHeaderWidget extends StatelessWidget {
  const _KeyMetricsHeaderWidget();

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 360;

    return Row(
      children: [
        Text(
          "Key Metrics",
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),
        Text(
          'Real-time data',
          style: TextStyle(
            fontSize: isSmall ? 12 : 13,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _StatsGridWidget extends StatelessWidget {
  final DashboardStats stats;
  final bool isSmall;

  const _StatsGridWidget({required this.stats, required this.isSmall});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        _MetricCardWidget(
          title: 'Total Students',
          value: stats.totalStudents.toString(),
          icon: Icons.people_alt_rounded,
          color: AppColors.primary,
          subtitle: '+${stats.newAdmissions} new admissions',
          isSmall: isSmall,
        ),
        _MetricCardWidget(
          title: 'Total Teachers',
          value: stats.totalTeachers.toString(),
          icon: Icons.school_rounded,
          color: AppColors.info,
          subtitle: 'All departments',
          isSmall: isSmall,
        ),
        _MetricCardWidget(
          title: 'Fees Collected',
          value: '₹${_formatNumber(stats.feesCollected)}',
          icon: Icons.attach_money_rounded,
          color: AppColors.success,
          subtitle: '₹${_formatNumber(stats.pendingFees)} pending',
          isSmall: isSmall,
        ),
        _MetricCardWidget(
          title: 'Attendance %',
          value: '${stats.attendancePercentage}%',
          icon: Icons.assignment_turned_in_rounded,
          color: AppColors.warning,
          subtitle: 'Today\'s average',
          isSmall: isSmall,
        ),
      ],
    );
  }
}

class _MetricCardWidget extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String subtitle;
  final bool isSmall;

  const _MetricCardWidget({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.subtitle,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: isSmall ? 16 : 18),
                ),
                const Spacer(),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: isSmall ? 10 : 11,
                color: AppColors.textSecondary,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _TodaysEventsWidget extends StatelessWidget {
  final bool isSmall;
  final List<Event> events;
  final VoidCallback onAddEvent;
  final VoidCallback onViewCalendar;

  const _TodaysEventsWidget({
    required this.isSmall,
    required this.events,
    required this.onAddEvent,
    required this.onViewCalendar,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: EdgeInsets.all(isSmall ? 16 : 20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 20,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Today's Events",
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: onViewCalendar,
                    child: Text(
                      'View Calendar',
                      style: TextStyle(
                        fontSize: isSmall ? 13 : 14,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ...events.map(
                (event) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _EventItemWidget(event: event, isSmall: isSmall),
                ),
              ),
              const SizedBox(height: 8),
              _AddEventButtonWidget(onTap: onAddEvent),
            ],
          ),
        ),
      ),
    );
  }
}

class _EventsHeaderWidget extends StatelessWidget {
  const _EventsHeaderWidget();

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 360;

    return Row(
      children: [
        Text(
          "Today's Events",
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),
        Text(
          'View Calendar',
          style: TextStyle(
            fontSize: isSmall ? 13 : 14,
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _EventItemWidget extends StatelessWidget {
  final Event event;
  final bool isSmall;

  const _EventItemWidget({required this.event, required this.isSmall});

  void _showEventPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with gradient background
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      event.type == 'meeting'
                          ? AppColors.info.withOpacity(0.9)
                          : AppColors.success.withOpacity(0.9),
                      event.type == 'meeting'
                          ? AppColors.info
                          : AppColors.success,
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        event.type == 'meeting'
                            ? Icons.people_alt_rounded
                            : Icons.event_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.2,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              event.type == 'meeting' ? 'MEETING' : 'EVENT',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Event Details
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Location
                    _buildDetailItem(
                      icon: Icons.location_on_rounded,
                      title: 'Location',
                      value: event.location,
                      iconColor: AppColors.info,
                    ),
                    const SizedBox(height: 20),

                    // Time
                    _buildDetailItem(
                      icon: Icons.access_time_rounded,
                      title: 'Time',
                      value: event.time,
                      iconColor: AppColors.warning,
                    ),

                    const SizedBox(height: 20),

                    // Status
                    _buildDetailItem(
                      icon: Icons.circle_rounded,
                      title: 'Status',
                      value: 'Scheduled',
                      iconColor: AppColors.success,
                      iconSize: 12,
                    ),
                  ],
                ),
              ),

              // Action Buttons
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade200, width: 1),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        child: const Text(
                          'Close',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          _addToCalendar(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: event.type == 'meeting'
                              ? AppColors.info
                              : AppColors.success,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_today_rounded, size: 18),
                            SizedBox(width: 6),
                            Text(
                              'Add to Calendar',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
    double iconSize = 20,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: iconSize),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _addToCalendar(BuildContext context) {
    // Add to calendar action (placeholder)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${event.title}" added to calendar'),
        backgroundColor: event.type == 'meeting'
            ? AppColors.info
            : AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final Color eventColor = event.type == 'meeting'
        ? AppColors.info
        : AppColors.success;
    final IconData eventIcon = event.type == 'meeting'
        ? Icons.people_alt_rounded
        : Icons.event_rounded;

    return GestureDetector(
      onTap: () => _showEventPopup(context),
      child: Container(
        padding: EdgeInsets.all(isSmall ? 14 : 16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: eventColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                eventIcon,
                color: eventColor,
                size: isSmall ? 18 : 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: TextStyle(
                      fontSize: isSmall ? 14 : 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event.location,
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: eventColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                event.time,
                style: TextStyle(
                  fontSize: isSmall ? 11 : 12,
                  color: eventColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddEventButtonWidget extends StatelessWidget {
  final VoidCallback onTap;

  const _AddEventButtonWidget({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_rounded, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'Add New Event',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentActivitiesWidget extends StatelessWidget {
  final bool isSmall;
  final List<Activity> activities;
  final VoidCallback onViewAll;

  const _RecentActivitiesWidget({
    required this.isSmall,
    required this.activities,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: EdgeInsets.all(isSmall ? 16 : 20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 20,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Recent Activities",
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: onViewAll,
                    child: Text(
                      'View All',
                      style: TextStyle(
                        fontSize: isSmall ? 13 : 14,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ...activities.map(
                (activity) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _ActivityItemWidget(
                    activity: activity,
                    isSmall: isSmall,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivitiesHeaderWidget extends StatelessWidget {
  const _ActivitiesHeaderWidget();

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 360;

    return Row(
      children: [
        Text(
          "Recent Activities",
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),
        Text(
          'View All',
          style: TextStyle(
            fontSize: isSmall ? 13 : 14,
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ActivityItemWidget extends StatelessWidget {
  final Activity activity;
  final bool isSmall;

  const _ActivityItemWidget({required this.activity, required this.isSmall});

  void _showActivityPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with colored background
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: activity.color,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(activity.icon, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity.action,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.2,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            activity.description,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Activity Details
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailItem(
                      icon: Icons.description_rounded,
                      title: 'Action',
                      value: activity.action,
                      iconColor: activity.color,
                    ),
                    const SizedBox(height: 16),
                    _buildDetailItem(
                      icon: Icons.info_rounded,
                      title: 'Description',
                      value: activity.description,
                      iconColor: AppColors.textSecondary,
                    ),
                    const SizedBox(height: 16),
                    _buildDetailItem(
                      icon: Icons.access_time_rounded,
                      title: 'Time',
                      value: activity.time,
                      iconColor: AppColors.warning,
                    ),
                  ],
                ),
              ),

              // Close Button
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: activity.color,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
    double iconSize = 20,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: iconSize),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showActivityPopup(context),
      child: Container(
        padding: EdgeInsets.all(isSmall ? 14 : 16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: activity.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                activity.icon,
                color: activity.color,
                size: isSmall ? 18 : 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.action,
                    style: TextStyle(
                      fontSize: isSmall ? 14 : 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    activity.description,
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              activity.time,
              style: TextStyle(
                fontSize: isSmall ? 11 : 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Main optimized widget
class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final DashboardRepository _repository = MockDashboardRepository();
  late DashboardStats _stats;
  late List<Event> _todaysEvents;
  late final List<Activity> _recentActivities;

  @override
  void initState() {
    super.initState();
    _stats = _repository.getStats();
    _todaysEvents = _repository.getTodaysEvents();
    _recentActivities = _repository.getRecentActivities();
  }

  void _showAddEventDialog() {
    showDialog(
      context: context,
      builder: (context) => AddEventDialog(
        onEventAdded: (newEvent) {
          setState(() {
            _repository.addEvent(newEvent);
            _todaysEvents = _repository.getTodaysEvents();
          });

          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Event "${newEvent.title}" added successfully!'),
              backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showCalendarDialog() {
    showDialog(context: context, builder: (context) => const CalendarDialog());
  }

  void _showRecentActivitiesDialog() {
    showDialog(
      context: context,
      builder: (context) =>
          RecentActivitiesDialog(activities: _recentActivities),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: AppColors.background,
      endDrawer: _buildAdminDrawer(isSmall, context),
      body: SafeArea(
        child: Column(
          children: [
            _HeaderWidget(isSmall: isSmall),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  _WelcomeCardWidget(isSmall: isSmall),
                  _KeyMetricsWidget(isSmall: isSmall, stats: _stats),
                  _TodaysEventsWidget(
                    isSmall: isSmall,
                    events: _todaysEvents,
                    onAddEvent: _showAddEventDialog,
                    onViewCalendar: _showCalendarDialog,
                  ),
                  _RecentActivitiesWidget(
                    isSmall: isSmall,
                    activities: _recentActivities,
                    onViewAll: _showRecentActivitiesDialog,
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Helper methods
String _formatNumber(int number) {
  if (number >= 100000) {
    return '${(number / 100000).toStringAsFixed(1)}L';
  } else if (number >= 1000) {
    return '${(number / 1000).toStringAsFixed(1)}K';
  }
  return number.toString();
}

void _showSideMenu(BuildContext context) {
  // Implement side menu
}
