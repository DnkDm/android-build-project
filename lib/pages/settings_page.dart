import 'package:constructive_pathology/helpers/link.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:url_launcher/url_launcher.dart';

import '../helpers/size_config.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final InAppReview inAppReview = InAppReview.instance;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  // App links

  @override
  void dispose() {
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _rateApp() async {
    if (await inAppReview.isAvailable()) {
      await inAppReview.requestReview();
    }
  }

  void _showContactUsDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: const Text('Contact Us'),
          content: Column(
            children: [
              const SizedBox(height: 16),
              CupertinoTextField(
                controller: _nameController,
                placeholder: 'Your Name',
                padding: const EdgeInsets.all(12),
              ),
              const SizedBox(height: 12),
              CupertinoTextField(
                controller: _messageController,
                placeholder: 'Your Message',
                maxLines: 4,
                padding: const EdgeInsets.all(12),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.pop(context);
                _nameController.clear();
                _messageController.clear();
              },
            ),
            CupertinoDialogAction(
              isDefaultAction: true,
              child: const Text('Send'),
              onPressed: () {
                if (_nameController.text.isNotEmpty &&
                    _messageController.text.isNotEmpty) {
                  Navigator.pop(context);
                  _showSuccessDialog();
                  _nameController.clear();
                  _messageController.clear();
                }
              },
            ),
          ],
        );
      },
    );
  }

  void _showSuccessDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: const Text('Success'),
          content: const Text('Your message has been sent successfully!'),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        );
      },
    );
  }

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B3B3B),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: wi(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: he(24)),
              Text(
                'SETTINGS',
                style: GoogleFonts.ibmPlexSansCondensed(
                  color: const Color(0xFFEAAA16),
                  fontSize: wi(36),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),

              Text(
                'Application preferences',
                style: TextStyle(
                  color: Colors.white.withOpacity(.4),
                  fontSize: wi(16),
                  fontWeight: FontWeight.w500,
                ),
              ),

              Expanded(
                child: ListView(
                  padding: EdgeInsets.only(top: he(24)),
                  children: [
                    _buildSettingItem(
                      icon: 'assets/set1.png',
                      title: 'RATE THE APP',
                      onTap: _rateApp,
                    ),
                    SizedBox(height: he(8)),
                    _buildSettingItem(
                      icon: 'assets/set2.png',
                      title: 'CONTACT US',
                      onTap: _showContactUsDialog,
                    ),
                    SizedBox(height: he(24)),
                    _buildSettingItem2(
                      icon: 'assets/set3.png',
                      title: 'PRIVACY POLICY',
                      onTap: () => _openUrl(AppLinks.privacyPolicy),
                    ),
                    Divider(
                      height: 0,
                      color: Colors.white.withOpacity(.08),
                      indent: 20,
                      endIndent: 20,
                    ),
                    _buildSettingItem2(
                      icon: 'assets/set3.png',
                      title: 'TERMS OF USE',
                      onTap: () => _openUrl(AppLinks.terms),
                    ),
                    SizedBox(height: he(24)),
                    Container(
                      padding: EdgeInsets.all(wi(20)),
                      decoration: BoxDecoration(
                        color: const Color(0xFF343434),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'VERSION',
                                style: GoogleFonts.ibmPlexSans(
                                  color: Colors.white,
                                  fontSize: wi(14),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '1.0.0',
                                style: GoogleFonts.ibmPlexSans(
                                  color: Colors.white,
                                  fontSize: wi(14),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Divider(color: Colors.white.withOpacity(.08)),
                          Text(
                            'A practical guide to common construction mistakes, helping you identify risks and avoid costly errors at every stage of building',
                            style: GoogleFonts.ibmPlexSans(
                              color: Colors.white60,
                              fontSize: wi(12),
                              fontWeight: FontWeight.w500,
                              height: 1.5,
                            ),
                          ),
                        ],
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

  Widget _buildSettingItem({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: he(50),
              width: he(50),

              padding: EdgeInsets.symmetric(
                horizontal: wi(20),
                vertical: he(16),
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF343434),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Image.asset(icon, color: Colors.white, width: wi(24)),
                  SizedBox(width: wi(16)),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.ibmPlexSans(
                        color: Colors.white,
                        fontSize: wi(14),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: wi(8)),
          Container(
            height: he(50),
            width: he(50),

            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF343434),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Image.asset('assets/arrow.png', width: wi(26)),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem2({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: he(50),
              width: he(50),

              padding: EdgeInsets.symmetric(
                horizontal: wi(20),
                vertical: he(16),
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF343434),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(4),
                  bottomLeft: Radius.circular(4),
                ),
              ),
              child: Row(
                children: [
                  Image.asset(icon, color: Colors.white, width: wi(24)),
                  SizedBox(width: wi(16)),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.ibmPlexSans(
                        color: Colors.white,
                        fontSize: wi(14),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            height: he(50),
            width: he(50),

            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF343434),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(4),
                bottomRight: Radius.circular(4),
              ),
            ),
            child: Image.asset('assets/arrow.png', width: wi(26)),
          ),
        ],
      ),
    );
  }
}
