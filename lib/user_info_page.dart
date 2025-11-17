import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../constant/text_style_values.dart';

class UserInfoPage extends StatelessWidget {
  final String name;
  final String phone;
  final String email;
  final String story;

  const UserInfoPage({
    super.key,
    required this.name,
    required this.phone,
    required this.email,
    required this.story,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE5),
      appBar: AppBar(
        elevation: 0.8,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          'user_info'.tr(),
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _row('name'.tr(), name),
            _row('phone'.tr(), phone),
            _row('email'.tr(), email),
            const SizedBox(height: 20),
            Text(
              'story'.tr(),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              story.trim().isEmpty ? '-' : story,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    final val = value.trim().isEmpty ? '-' : value;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          Expanded(
            child: Text(
              val,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
