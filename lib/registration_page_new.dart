import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'constant/app_colors.dart';
import 'constant/text_style_values.dart';
import 'bloc/auth_bloc.dart';
import 'user_info_page.dart';


class RegistrationPageNew extends StatefulWidget {
  const RegistrationPageNew({super.key});

  @override
  State<RegistrationPageNew> createState() => _RegPageState();
}

class _RegPageState extends State<RegistrationPageNew> {
  final _key = GlobalKey<FormState>();

  final ctrlName = TextEditingController();
  final ctrlPhone = TextEditingController();
  final ctrlEmail = TextEditingController();
  final ctrlStory = TextEditingController();
  final ctrlPass = TextEditingController();
  final ctrlConfirm = TextEditingController();

  bool hidePass = true;
  bool hideConfirm = true;

  @override
  void dispose() {
    ctrlName.dispose();
    ctrlPhone.dispose();
    ctrlEmail.dispose();
    ctrlStory.dispose();
    ctrlPass.dispose();
    ctrlConfirm.dispose();
    super.dispose();
  }

  String? _checkName(String? v) {
    if (v == null || v.trim().isEmpty) return 'name_required'.tr();
    return null;
  }

  String? _checkEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'email_required'.tr();
    final reg = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!reg.hasMatch(v.trim())) return 'email_invalid'.tr();
    return null;
  }

  String? _checkPhone(String? v) {
    if (v == null || v.isEmpty) return 'phone_required'.tr();
    if (!v.startsWith('+7')) return 'phone_must_start'.tr();
    if (!RegExp(r'^\+7\d{10}$').hasMatch(v)) return 'phone_invalid'.tr();
    return null;
  }

  String? _checkPass(String? v) {
    if (v == null || v.isEmpty) return 'pass_required'.tr();
    if (v.length < 6) return 'pass_length'.tr();
    return null;
  }

  String? _checkConfirm(String? v) {
    if (v != ctrlPass.text) return 'pass_not_match'.tr();
    return null;
  }

  void _send() {
    if (_key.currentState!.validate()) {
      context.read<AuthBloc>().add(
            RegisterSubmitted(
              name: ctrlName.text.trim(),
              phone: ctrlPhone.text.trim(),
              email: ctrlEmail.text.trim(),
              story: ctrlStory.text.trim(),
              password: ctrlPass.text,
            ),
          );
    }
  }

  InputDecoration _field({
    required String label,
    required IconData icon,
    String? helper,
    String? hint,
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      helperText: helper,
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.deepPurple),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      suffixIcon: suffix,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (ctx, st) {
        if (st is AuthSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => UserInfoPage(
                name: st.name,
                phone: st.phone,
                email: st.email,
                story: st.story,
              ),
            ),
          );
        }

        if (st is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text(
                st.message,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F2EC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            'title'.tr(),
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
        ),
        body: SafeArea(
          child: Form(
            key: _key,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
              children: [
                TextFormField(
                  controller: ctrlName,
                  decoration: _field(
                    label: 'full_name'.tr(),
                    icon: Icons.person_outline,
                    helper: 'example_name'.tr(),
                  ),
                  validator: _checkName,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: ctrlPhone,
                  decoration: _field(
                    label: 'phone_number'.tr(),
                    icon: Icons.call,
                    hint: '+7XXXXXXXXXX',
                    helper: 'phone_format'.tr(),
                  ),
                  validator: _checkPhone,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: ctrlEmail,
                  decoration: _field(
                    label: 'email_address'.tr(),
                    icon: Icons.alternate_email,
                  ),
                  validator: _checkEmail,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: ctrlStory,
                  maxLines: 3,
                  decoration: _field(
                    label: 'life_story'.tr(),
                    icon: Icons.text_snippet_outlined,
                    helper: 'story_hint'.tr(),
                  ),
                ),
                const SizedBox(height: 18),

                TextFormField(
                  controller: ctrlPass,
                  obscureText: hidePass,
                  decoration: _field(
                    label: 'password'.tr(),
                    icon: Icons.lock_outline,
                    suffix: IconButton(
                      onPressed: () => setState(() => hidePass = !hidePass),
                      icon: Icon(
                        hidePass ? Icons.visibility : Icons.visibility_off,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                  validator: _checkPass,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: ctrlConfirm,
                  obscureText: hideConfirm,
                  decoration: _field(
                    label: 'confirm_pass'.tr(),
                    icon: Icons.lock_reset_outlined,
                    suffix: IconButton(
                      onPressed: () =>
                          setState(() => hideConfirm = !hideConfirm),
                      icon: Icon(
                        hideConfirm
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                  validator: _checkConfirm,
                ),

                const SizedBox(height: 28),

                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, st) {
                    return SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: st is AuthLoading ? null : _send,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        child: st is AuthLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text('submit_form'.tr()),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                Column(
                  children: [
                    Text('change_lang'.tr(),
                        style: AppTextStyles.superSmall),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _langBtn('EN', const Locale('en')),
                        const SizedBox(width: 18),
                        _langBtn('RU', const Locale('ru')),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _langBtn(String label, Locale loc) {
    return ElevatedButton(
      onPressed: () => context.setLocale(loc),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(label),
    );
  }
}
