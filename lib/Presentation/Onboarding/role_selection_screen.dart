import 'package:flutter/material.dart';
import 'authentication_screen.dart';

/// Role Selection Screen - Initial onboarding screen
/// Allows users to choose between Parent or Child role
/// UI mockup only - no application or infrastructure layer
class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  String? _selectedRole;

  void _onRoleSelected(String role) {
    setState(() {
      _selectedRole = role;
    });

    // Navigate to Authentication Screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AuthenticationScreen(selectedRole: role),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue.shade50, Colors.purple.shade50],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 40.0,
            ),
            child: Column(
              children: [
                // Header Section
                _buildHeader(),

                const SizedBox(height: 30),

                // Role Selection Cards
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildRoleCard(
                            role: 'Parent',
                            icon: Icons.family_restroom,
                            title: 'I am a Parent',
                            description:
                                'Monitor and protect your child\'s digital safety',
                            color: Colors.blue,
                          ),

                          const SizedBox(height: 24),

                          _buildRoleCard(
                            role: 'Child',
                            icon: Icons.child_care,
                            title: 'I am a Child',
                            description:
                                'Stay safe online with AI-powered protection',
                            color: Colors.purple,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // const SizedBox(height: 20),

                // Footer Text
                // _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // App Logo/Icon
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(
            Icons.shield_outlined,
            size: 45,
            color: Colors.blue.shade700,
          ),
        ),

        const SizedBox(height: 24),

        // App Title
        Text(
          'CyberGuardian',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade900,
            letterSpacing: 0.5,
          ),
        ),

        const SizedBox(height: 8),

        // Subtitle
        Text(
          'Choose your role to get started',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildRoleCard({
    required String role,
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    final isSelected = _selectedRole == role;

    return GestureDetector(
      onTap: () => _onRoleSelected(role),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 400),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? color.withOpacity(0.3)
                  : Colors.black.withOpacity(0.1),
              blurRadius: isSelected ? 20 : 10,
              offset: Offset(0, isSelected ? 8 : 5),
            ),
          ],
        ),
        child: Column(
          children: [
            // Icon
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: color),
            ),

            const SizedBox(height: 16),

            // Title
            Text(
              title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade900,
              ),
            ),

            const SizedBox(height: 8),

            // Description
            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 16),

            // Arrow indicator
            Icon(Icons.arrow_forward, color: color, size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Text(
      'Both roles provide access to AI-powered text analysis',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 12,
        color: Colors.grey.shade600,
        fontStyle: FontStyle.italic,
      ),
    );
  }
}
