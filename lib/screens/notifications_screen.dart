import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Plant App Theme
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cSuccess = const Color(0xFF4CAF50);
  final Color cWarning = const Color(0xFFFF9800);

  final List<Map<String, dynamic>> _notifications = [
    {
      'type': 'verification',
      'title': 'Verification Level Updated',
      'message': 'Your project "Mangrove Zone A" reached Level 3 verification!',
      'time': '2 hours ago',
      'isRead': false,
    },
    {
      'type': 'credits',
      'title': 'Carbon Credits Earned',
      'message': 'You earned 1,250 carbon credits from "Coastal Restoration"',
      'time': '5 hours ago',
      'isRead': false,
    },
    {
      'type': 'evidence',
      'title': 'Evidence Upload Reminder',
      'message': 'Time to upload progress photos for "Mangrove Zone A"',
      'time': '1 day ago',
      'isRead': true,
    },
    {
      'type': 'reminder',
      'title': 'Monthly Update Due',
      'message': 'Submit your monthly progress report for 3 projects',
      'time': '2 days ago',
      'isRead': true,
    },
    {
      'type': 'credits',
      'title': 'Credit Transfer Complete',
      'message': '500 credits transferred successfully to your wallet',
      'time': '3 days ago',
      'isRead': true,
    },
    {
      'type': 'verification',
      'title': 'New Verification Request',
      'message': 'Independent verifier assigned to "Seagrass Project B"',
      'time': '4 days ago',
      'isRead': true,
    }
  ];

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n['isRead']).length;

    return Scaffold(
      backgroundColor: cDarkBg,
      body: Stack(
        children: [
          // Background pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.03,
              child: Image.network(
                'https://images.unsplash.com/photo-1542601906990-b4d3fb778b09?w=800',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(unreadCount),
                if (unreadCount > 0) _buildMarkAllReadButton(),
                Expanded(
                  child: _notifications.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          itemCount: _notifications.length,
                          itemBuilder: (context, index) {
                            final notification = _notifications[index];
                            return _buildNotificationCard(notification, index);
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(int unreadCount) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: cCardBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: Icon(Icons.arrow_back, color: cTextPrimary, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Notifications",
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (unreadCount > 0)
                  Text(
                    "$unreadCount unread",
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: cLimeAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              // Show filter options
              _showFilterDialog();
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: cCardBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: Icon(Icons.filter_list, color: cLimeAccent, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarkAllReadButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: GestureDetector(
        onTap: () {
          setState(() {
            for (var notification in _notifications) {
              notification['isRead'] = true;
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("All notifications marked as read")),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: cLimeAccent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: cLimeAccent.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.done_all, color: cLimeAccent, size: 18),
              const SizedBox(width: 8),
              Text(
                "Mark all as read",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: cLimeAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification, int index) {
    final isRead = notification['isRead'] as bool;
    final type = notification['type'] as String;

    return Dismissible(
      key: Key('notification_$index'),
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.red.withValues(alpha: 0.5)),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.red),
      ),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        setState(() {
          _notifications.removeAt(index);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Notification deleted")),
        );
      },
      child: GestureDetector(
        onTap: () {
          setState(() {
            notification['isRead'] = true;
          });
          // TODO: Navigate to relevant screen based on type
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isRead ? cCardBg.withValues(alpha: 0.5) : cCardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isRead
                  ? Colors.white.withValues(alpha: 0.05)
                  : cLimeAccent.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _getNotificationColor(type).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getNotificationIcon(type),
                  color: _getNotificationColor(type),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification['title'] as String,
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              color: cTextPrimary,
                              fontWeight: isRead ? FontWeight.w500 : FontWeight.w700,
                            ),
                          ),
                        ),
                        if (!isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: cLimeAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification['message'] as String,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: cTextSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 12, color: cTextSecondary.withValues(alpha: 0.6)),
                        const SizedBox(width: 4),
                        Text(
                          notification['time'] as String,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: cTextSecondary.withValues(alpha: 0.6),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: cCardBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_none,
              size: 60,
              color: cTextSecondary.withValues(alpha: 0.3),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "No Notifications",
            style: GoogleFonts.outfit(
              fontSize: 22,
              color: cTextPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "You're all caught up!",
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'verification':
        return Icons.verified_outlined;
      case 'credits':
        return Icons.account_balance_wallet_outlined;
      case 'evidence':
        return Icons.camera_alt_outlined;
      case 'reminder':
        return Icons.event_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'verification':
        return cSuccess;
      case 'credits':
        return cLimeAccent;
      case 'evidence':
        return Colors.blue;
      case 'reminder':
        return cWarning;
      default:
        return cTextSecondary;
    }
  }

  void _showFilterDialog() {
    final filterOptions = ['All', 'Unread', 'Verification', 'Credits', 'Evidence', 'Reminders'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: cCardBg,
        title: Text(
          "Filter Notifications",
          style: GoogleFonts.outfit(
            fontSize: 20,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: filterOptions.map((option) {
            return ListTile(
              title: Text(
                option,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  color: cTextPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Filter: $option")),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
