import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CommunityDashboardScreen extends StatefulWidget {
  const CommunityDashboardScreen({super.key});

  @override
  State<CommunityDashboardScreen> createState() => _CommunityDashboardScreenState();
}

class _CommunityDashboardScreenState extends State<CommunityDashboardScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  
  int _selectedTab = 0; // 0 = Projects, 1 = Participate, 2 = Observe
  
  // Dark theme colors
  static const Color cDarkBg = Color(0xFF0A0E0D);
  static const Color cLimeAccent = Color(0xFFC8FF3D);
  static const Color cCardBg = Color(0xFF1A1F1E);
  static const Color cTextPrimary = Color(0xFFFFFFFF);
  static const Color cTextSecondary = Color(0xFFB0B0B0);
  static const Color cSuccessGreen = Color(0xFF66BB6A);
  static const Color cWarningNeon = Color(0xFFFFA726);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..forward();
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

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
            child: Column(
              children: [
                // Header
                _buildHeader(),
                
                // Tab Navigation
                _buildTabNavigation(),
                
                // Content
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeController,
                    child: _buildContent(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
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
              child: const Icon(Icons.arrow_back, color: cTextPrimary, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Community Dashboard",
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Coastal restoration projects",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: cTextSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabNavigation() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: cCardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          _buildTab(0, "Projects", Icons.nature),
          _buildTab(1, "Participate", Icons.people),
          _buildTab(2, "Observe", Icons.visibility),
        ],
      ),
    );
  }

  Widget _buildTab(int index, String label, IconData icon) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? cLimeAccent : null,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? cDarkBg : cTextSecondary,
                size: 20,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: isSelected ? cDarkBg : cTextSecondary,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedTab) {
      case 0:
        return _buildProjectsTab();
      case 1:
        return _buildParticipateTab();
      case 2:
        return _buildObserveTab();
      default:
        return Container();
    }
  }

  // PROJECTS TAB - View nearby projects
  Widget _buildProjectsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Community Benefits Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cCardBg,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: cLimeAccent.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.monetization_on, color: cLimeAccent, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      "Your Community Benefits",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        color: cTextPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildBenefitRow("Total Income Earned", "₹45,000", Icons.account_balance_wallet),
                const SizedBox(height: 12),
                _buildBenefitRow("Training Sessions", "8 attended", Icons.school),
                const SizedBox(height: 12),
                _buildBenefitRow("Employment Days", "120 days", Icons.work),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          Text(
            "Nearby Projects",
            style: GoogleFonts.outfit(
              fontSize: 18,
              color: cTextPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Project Cards
          _buildProjectCard(
            "Mangrove Restoration Zone A",
            "2.5 km away",
            "Mangrove",
            "Active",
            75,
            "18.5 tCO₂e",
          ),
          const SizedBox(height: 16),
          _buildProjectCard(
            "Seagrass Protection Area",
            "4.2 km away",
            "Seagrass",
            "Active",
            60,
            "12.3 tCO₂e",
          ),
          const SizedBox(height: 16),
          _buildProjectCard(
            "Salt Marsh Regeneration",
            "6.8 km away",
            "Salt Marsh",
            "Active",
            45,
            "9.7 tCO₂e",
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitRow(String label, String value, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: cTextSecondary, size: 18),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: cTextSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 14,
            color: cLimeAccent,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildProjectCard(
    String name,
    String distance,
    String type,
    String status,
    double progress,
    String credits,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: cCardBg,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: cLimeAccent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: cLimeAccent.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: cLimeAccent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on, size: 14, color: cTextSecondary),
              const SizedBox(width: 4),
              Text(
                distance,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: cTextSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.nature, size: 14, color: cTextSecondary),
              const SizedBox(width: 4),
              Text(
                type,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: cTextSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Progress",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: cTextSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "${progress.toInt()}%",
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: cLimeAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: progress / 100,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation(cLimeAccent),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Carbon Credits Generated",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: cTextSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                credits,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: cTextPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // PARTICIPATE TAB - Report community participation
  Widget _buildParticipateTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Report Community Participation",
            style: GoogleFonts.outfit(
              fontSize: 18,
              color: cTextPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          
          // Activity Type Selection
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: cCardBg,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.05),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Activity Type",
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: cTextSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                _buildActivityButton("Plantation Drive", Icons.spa),
                const SizedBox(height: 8),
                _buildActivityButton("Awareness Session", Icons.campaign),
                const SizedBox(height: 8),
                _buildActivityButton("Maintenance Work", Icons.build),
                const SizedBox(height: 8),
                _buildActivityButton("Training Workshop", Icons.school),
                const SizedBox(height: 8),
                _buildActivityButton("Monitoring Visit", Icons.remove_red_eye),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Number of Participants
          _buildInputField(
            "Number of Participants",
            "Enter count",
            Icons.people,
            TextInputType.number,
          ),
          
          const SizedBox(height: 16),
          
          // Hours Contributed
          _buildInputField(
            "Hours Contributed",
            "Enter hours",
            Icons.access_time,
            TextInputType.number,
          ),
          
          const SizedBox(height: 16),
          
          // Notes
          _buildNotesField(),
          
          const SizedBox(height: 24),
          
          // Submit Button
          _buildSubmitButton("Submit Participation Report", Icons.check_circle),
        ],
      ),
    );
  }

  Widget _buildActivityButton(String label, IconData icon) {
    return GestureDetector(
      onTap: () {
        // Handle selection
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.05),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: cLimeAccent, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: cTextPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // OBSERVE TAB - Submit local observations
  Widget _buildObserveTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Submit Local Observations",
            style: GoogleFonts.outfit(
              fontSize: 18,
              color: cTextPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          
          // Observation Type
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: cCardBg,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.05),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Observation Type",
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: cTextSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                _buildObservationButton("Wildlife Sighting", Icons.pets, cSuccessGreen),
                const SizedBox(height: 8),
                _buildObservationButton("Water Quality Change", Icons.water, cLimeAccent),
                const SizedBox(height: 8),
                _buildObservationButton("Plant Health", Icons.local_florist, cSuccessGreen),
                const SizedBox(height: 8),
                _buildObservationButton("Erosion/Damage", Icons.warning, cWarningNeon),
                const SizedBox(height: 8),
                _buildObservationButton("Weather Impact", Icons.cloud, cTextPrimary),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Description
          _buildNotesField(),
          
          const SizedBox(height: 16),
          
          // Photo Upload
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: cCardBg,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
                style: BorderStyle.solid,
              ),
            ),
            child: Column(
              children: [
                Icon(Icons.camera_alt, color: cLimeAccent, size: 40),
                const SizedBox(height: 12),
                Text(
                  "Add Photo/Video",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: cTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Submit Button
          _buildSubmitButton("Submit Observation", Icons.send),
        ],
      ),
    );
  }

  Widget _buildObservationButton(String label, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        // Handle selection
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: color.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: cTextPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(
    String label,
    String hint,
    IconData icon,
    TextInputType keyboardType,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: cCardBg,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: cLimeAccent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: cLimeAccent, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: cTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                TextField(
                  keyboardType: keyboardType,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: hint,
                    hintStyle: GoogleFonts.inter(
                      fontSize: 14,
                      color: cTextSecondary.withValues(alpha: 0.5),
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: cCardBg,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: TextField(
        maxLines: 4,
        decoration: InputDecoration(
          hintText: "Add description or notes...",
          hintStyle: GoogleFonts.inter(
            fontSize: 14,
            color: cTextSecondary.withValues(alpha: 0.5),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
        style: GoogleFonts.inter(
          fontSize: 14,
          color: cTextPrimary,
        ),
      ),
    );
  }

  Widget _buildSubmitButton(String label, IconData icon) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$label submitted successfully! 🎉'),
            backgroundColor: cSuccessGreen,
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: cLimeAccent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: cLimeAccent.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: cDarkBg, size: 24),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 16,
                color: cDarkBg,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
