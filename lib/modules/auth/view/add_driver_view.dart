import 'package:flutter/material.dart';
import '../controller/add_driver_controller.dart';

class AddDriverView extends StatefulWidget {
  const AddDriverView({super.key});

  @override
  State<AddDriverView> createState() => _AddDriverViewState();
}

class _AddDriverViewState extends State<AddDriverView> {
  final AddDriverController controller = AddDriverController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF1F3F6),
        elevation: 0,

        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back,
            size: 32,
            color: Color(0xFF172033),
          ),
        ),

        title: const Text(
          'Add New Driver',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF172033),
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(48, 45, 48, 40),

          child: Form(
            key: controller.formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const Text(
                  'Register a New Driver',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172033),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Enter complete personal details, contact info, and driver license number for fleet management.',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF667085),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 45),

                // NAME
                _buildTextField(
                  controller: controller.nameController,
                  icon: Icons.person_outline,
                  label: 'Driver Name',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter driver name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 28),

                // PHONE
                _buildTextField(
                  controller: controller.phoneController,
                  icon: Icons.phone_outlined,
                  label: 'Phone Number',
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter phone number';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 28),

                // EMAIL
                _buildTextField(
                  controller: controller.emailController,
                  icon: Icons.email_outlined,
                  label: 'Email Address',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter email address';
                    }

                    if (!value.contains('@')) {
                      return 'Enter a valid email';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 28),

                // PASSWORD
                _buildTextField(
                  controller: controller.passwordController,
                  icon: Icons.lock_outline,
                  label: 'Password',
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter password';
                    }

                    if (value.trim().length <6) {
                      return 'Password must be at least 6 characters';
                    
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 28),

                // LICENSE
                _buildTextField(
                  controller: controller.licenseController,
                  icon: Icons.badge_outlined,
                  label: 'License Number',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter license number';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 55),

                // REGISTER BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 90,

                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF2164C5),
                          Color(0xFF3975D0),
                        ],
                      ),

                      borderRadius: BorderRadius.circular(22),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.20),
                          blurRadius: 15,
                          offset: const Offset(0, 7),
                        ),
                      ],
                    ),

                    child: ElevatedButton(
                      onPressed: () async {
                        // Validate form
                        if (!controller.validate()) {
                          return;
                        }

                        // Call API
                        final success =
                            await controller.registerDriver();

                        if (!context.mounted) return;

                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Driver registered successfully",
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );

                          Navigator.pop(context);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Failed to register driver",
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),

                      child: const Text(
                        'Register Driver',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required IconData icon,
    required String label,
    bool obscureText = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,

      style: const TextStyle(
        fontSize: 19,
        color: Color(0xFF172033),
      ),

      decoration: InputDecoration(
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF3975D0),
          size: 38,
        ),

        labelText: label,

        labelStyle: const TextStyle(
          fontSize: 18,
          color: Color(0xFF172033),
        ),

        filled: true,
        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          vertical: 22,
          horizontal: 20,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(
            color: Color(0xFF3975D0),
            width: 2,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
      ),
    );
  }}