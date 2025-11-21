import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'registration_screen.dart';

class UserTypeScreen extends StatefulWidget {
  final String? walletAddress;
  const UserTypeScreen({super.key, this.walletAddress});

  @override
  State<UserTypeScreen> createState() => _UserTypeScreenState();
}

class _UserTypeScreenState extends State<UserTypeScreen> {
  // Dark theme colors
  static const Color cDarkBg = Color(0xFF0A0E0D);
  static const Color cLimeAccent = Color(0xFFC8FF3D);
  static const Color cCardBg = Color(0xFF1A1F1E);
  static const Color cTextPrimary = Color(0xFFFFFFFF);
  static const Color cTextSecondary = Color(0xFFB0B0B0);

  String? _selectedType;

  final List<Map<String, dynamic>> _userTypes = [
    {
      'id': 'ngo',
      'title': 'NGO Field Staff',
      'description': 'Upload plantation & monitoring data',
      'icon': Icons.business_outlined,
    },
    {
      'id': 'panchayat',
      'title': 'Panchayat Representative',
      'description': 'Endorse submissions in your area',
      'icon': Icons.account_balance_outlined,
    },
    {
      'id': 'community',
      'title': 'Community Group Member',
      'description': 'Report issues & observations',
      'icon': Icons.people_outline,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cDarkBg,
      body: Stack(
        children: [
          // Background pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.05,
              child: Image.network(
                'https://images.unsplash.com/photo-1542601906990-b4d3fb778b09?w=800',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back button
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
                      child: const Icon(Icons.arrow_back, color: cTextPrimary, size: 20),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Wallet Info Pill
                  if (widget.walletAddress != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6851B).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFFF6851B).withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.account_balance_wallet, 
                            size: 14, color: Color(0xFFF6851B)),
                          const SizedBox(width: 8),
                          Text(
                            "Connected: ${widget.walletAddress}",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: const Color(0xFFF6851B),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  const SizedBox(height: 24),

                  Text(
                    "Select Your Role",
                    style: GoogleFonts.outfit(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: cTextPrimary,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Your role determines your permissions in the MRV system.",
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: cTextSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // User Type Cards
                  Expanded(
                    child: ListView.separated(
                      itemCount: _userTypes.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final type = _userTypes[index];
                        final isSelected = _selectedType == type['id'];
                        
                        return GestureDetector(
                          onTap: () => setState(() => _selectedType = type['id']),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: isSelected ? cLimeAccent.withValues(alpha: 0.1) : cCardBg,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.05),
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.05),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    type['icon'],
                                    color: isSelected ? cDarkBg : cTextPrimary,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        type['title'],
                                        style: GoogleFonts.outfit(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: cTextPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        type['description'],
                                        style: GoogleFonts.inter(
                                          fontSize: 13,
                                          color: cTextSecondary,
                                          height: 1.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (isSelected)
                                  Icon(Icons.check_circle, color: cLimeAccent, size: 24),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Continue Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _selectedType != null
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => RegistrationScreen(
                                    userType: _selectedType!,
                                    walletAddress: widget.walletAddress,
                                  ),
                                ),
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cLimeAccent,
                        disabledBackgroundColor: cCardBg,
                        foregroundColor: cDarkBg,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        "Continue",
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _selectedType != null ? cDarkBg : cTextSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
