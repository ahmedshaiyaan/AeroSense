import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:aerosense/features/login/view/login_screen.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final Color textColor = const Color(0xFF0F1D2E);
  final Color primaryButtonColor = const Color(0xFF112E76);
  final Color googleButtonColor = const Color(0xFFF2F2F2);

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  String _selectedGender = "Male";
  bool _isPasswordHidden = true;
  bool _isConfirmPasswordHidden = true;

  final RegExp _passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,12}$',
  );
  // Premium Dialgoue
  void _showPremiumDialog({
    required String title,
    required String message,
    required Color color,
    required IconData icon,
    bool navigateToLogin = false,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Colors.white, size: 36),
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      if (navigateToLogin) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      minimumSize: const Size.fromHeight(45),
                    ),
                    child: const Text(
                      "OK",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Container(color: const Color(0xFFFFFFFF)),

          Positioned(
            top: -120,
            left: -100,
            child: _buildBlurredCircle(size: 300),
          ),
          Positioned(
            top: 180,
            right: -100,
            child: _buildBlurredCircle(size: 240),
          ),
          Positioned(
            bottom: 120,
            left: -80,
            child: _buildBlurredCircle(size: 250),
          ),
          Positioned(
            bottom: -120,
            right: -60,
            child: _buildBlurredCircle(size: 300),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 40.0,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            Text(
                              "Sign Up",
                              style: GoogleFonts.sora(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Create your account",
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                color: textColor.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),

                      _InputField(
                        hintText: "Full Name",
                        icon: Icons.person_outline,
                        controller: _fullNameController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Full name is required";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      _buildGenderSelector(),
                      const SizedBox(height: 20),

                      _InputField(
                        hintText: "Phone Number",
                        icon: Icons.phone_outlined,
                        controller: _phoneController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Phone number is required";
                          }
                          if (value.length < 10) {
                            return "Enter valid phone number";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      _InputField(
                        hintText: "Email",
                        icon: Icons.account_circle_outlined,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          }
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                            return "Enter valid email";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      _InputField(
                        hintText: "Password",
                        icon: Icons.lock_outline,
                        obscureText: _isPasswordHidden,
                        suffixIcon: _isPasswordHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        onSuffixTap: () {
                          setState(() {
                            _isPasswordHidden = !_isPasswordHidden;
                          });
                        },
                        controller: _passwordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (!_passwordRegex.hasMatch(value)) {
                            return "8-12 chars, 1 upper, 1 lower, 1 number, 1 special";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      _InputField(
                        hintText: "Confirm Password",
                        icon: Icons.lock_outline,
                        obscureText: _isConfirmPasswordHidden,
                        suffixIcon: _isConfirmPasswordHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        onSuffixTap: () {
                          setState(() {
                            _isConfirmPasswordHidden =
                                !_isConfirmPasswordHidden;
                          });
                        },
                        controller: _confirmPasswordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Confirm your password";
                          }
                          if (value != _passwordController.text) {
                            return "Passwords do not match";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 30),

                      ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            try {
                              final url = Uri.parse(
                                "http://10.117.141.57:8000/signup",
                              );

                              final response = await http.post(
                                url,
                                headers: {"Content-Type": "application/json"},
                                body: jsonEncode({
                                  "full_name": _fullNameController.text.trim(),
                                  "gender": _selectedGender,
                                  "email": _emailController.text.trim(),
                                  "phone_number": _phoneController.text.trim(),
                                  "password": _passwordController.text.trim(),
                                }),
                              );

                              final data = jsonDecode(response.body);

                              if (response.statusCode == 200) {
                                _showPremiumDialog(
                                  title: "Account Created!",
                                  message:
                                      "Your account has been successfully created.\nPlease login to continue.",
                                  color: primaryButtonColor,
                                  icon: Icons.check,
                                  navigateToLogin: true,
                                );
                              } else if (response.statusCode == 400) {
                                _showPremiumDialog(
                                  title: "Registration Failed",
                                  message:
                                      data["detail"] ?? "Something went wrong.",
                                  color: Colors.orange,
                                  icon: Icons.warning,
                                );
                              } else {
                                _showPremiumDialog(
                                  title: "Error",
                                  message: "Unexpected error occurred.",
                                  color: Colors.red,
                                  icon: Icons.error,
                                );
                              }
                            } catch (e) {
                              _showPremiumDialog(
                                title: "Connection Error",
                                message:
                                    "Unable to connect to server.\nPlease check your internet or server status.",
                                color: Colors.red,
                                icon: Icons.wifi_off,
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryButtonColor,
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 4,
                        ),
                        child: Text(
                          "Sign Up",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),
                      Center(
                        child: Text(
                          "or continue with",
                          style: GoogleFonts.inter(color: textColor),
                        ),
                      ),
                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.g_mobiledata,
                          color: Colors.black,
                        ),
                        label: Text(
                          "Google",
                          style: GoogleFonts.inter(color: Colors.black),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: googleButtonColor,
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 1,
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlurredCircle({double size = 260}) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
      child: Opacity(
        opacity: 0.45,
        child: Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: Color(0xFF1D85E6),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  Widget _buildGenderSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Gender",
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _buildRadio("Male"),
            const SizedBox(width: 20),
            _buildRadio("Female"),
            const SizedBox(width: 20),
            _buildRadio("Other"),
          ],
        ),
      ],
    );
  }

  Widget _buildRadio(String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: value,
          groupValue: _selectedGender,
          onChanged: (String? newValue) {
            setState(() {
              _selectedGender = newValue!;
            });
          },
        ),
        Text(value, style: GoogleFonts.inter(color: textColor)),
      ],
    );
  }
}

class _InputField extends StatelessWidget {
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final IconData? suffixIcon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onSuffixTap;

  const _InputField({
    required this.hintText,
    required this.icon,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.inputFormatters,
    this.onSuffixTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      style: GoogleFonts.inter(color: Colors.black),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(),
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon != null
            ? GestureDetector(onTap: onSuffixTap, child: Icon(suffixIcon))
            : null,

        filled: true,
        fillColor: Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18.0,
          horizontal: 16,
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black12),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black45),
        ),
      ),
    );
  }
}
