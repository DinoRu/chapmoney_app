import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  bool _transferNotifications = true;
  bool _securityNotifications = true;
  bool _promotionsNotifications = false;
  bool _emailNotifications = true;
  bool _smsNotifications = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _transferNotifications = prefs.getBool('notif_transfers') ?? true;
      _securityNotifications = prefs.getBool('notif_security') ?? true;
      _promotionsNotifications = prefs.getBool('notif_promotions') ?? false;
      _emailNotifications = prefs.getBool('notif_email') ?? true;
      _smsNotifications = prefs.getBool('notif_sms') ?? false;
    });
  }

  Future<void> _savePreference(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications'), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section: Types de notifications
            _buildSectionHeader('Types de notifications'),
            SizedBox(height: 12.h),

            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  _buildNotificationSwitch(
                    title: 'Transferts',
                    subtitle: 'Notifications sur vos transferts',
                    icon: Icons.swap_horiz,
                    value: _transferNotifications,
                    onChanged: (value) {
                      setState(() => _transferNotifications = value);
                      _savePreference('notif_transfers', value);
                    },
                  ),
                  Divider(height: 1),
                  _buildNotificationSwitch(
                    title: 'Sécurité',
                    subtitle: 'Alertes de connexion et sécurité',
                    icon: Icons.security,
                    value: _securityNotifications,
                    onChanged: (value) {
                      setState(() => _securityNotifications = value);
                      _savePreference('notif_security', value);
                    },
                  ),
                  Divider(height: 1),
                  _buildNotificationSwitch(
                    title: 'Promotions',
                    subtitle: 'Offres et nouveautés',
                    icon: Icons.campaign,
                    value: _promotionsNotifications,
                    onChanged: (value) {
                      setState(() => _promotionsNotifications = value);
                      _savePreference('notif_promotions', value);
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 32.h),

            // Section: Canaux de notification
            _buildSectionHeader('Canaux de notification'),
            SizedBox(height: 12.h),

            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  _buildNotificationSwitch(
                    title: 'Email',
                    subtitle: 'Recevoir par email',
                    icon: Icons.email_outlined,
                    value: _emailNotifications,
                    onChanged: (value) {
                      setState(() => _emailNotifications = value);
                      _savePreference('notif_email', value);
                    },
                  ),
                  Divider(height: 1),
                  _buildNotificationSwitch(
                    title: 'SMS',
                    subtitle: 'Recevoir par SMS',
                    icon: Icons.sms_outlined,
                    value: _smsNotifications,
                    onChanged: (value) {
                      setState(() => _smsNotifications = value);
                      _savePreference('notif_sms', value);
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Info card
            Card(
              elevation: 0,
              color: Colors.blue[50],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.blue[700],
                      size: 20.w,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        'Les notifications de sécurité ne peuvent pas être désactivées pour protéger votre compte.',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.blue[700],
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
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
        color: Colors.grey[700],
      ),
    );
  }

  Widget _buildNotificationSwitch({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      title: Text(
        title,
        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
      ),
      secondary: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: Colors.blue.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, color: Colors.blue, size: 20.w),
      ),
      activeThumbColor: Colors.blue,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    );
  }
}
