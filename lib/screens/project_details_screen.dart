import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ecosync/screens/carbon_data_entry_screen.dart';
import 'package:ecosync/screens/photo_upload_screen.dart';
import 'package:ecosync/screens/progress_update_screen.dart';
import 'package:ecosync/screens/upload_evidence_screen.dart';
import 'package:ecosync/screens/verification_status_screen.dart';

class ProjectDetailsScreen extends StatefulWidget {
  final String projectId;
  final String projectName;

  const ProjectDetailsScreen({
    super.key,
    required this.projectId,
    required this.projectName,
  });

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late ScrollController _scrollController;
  bool _isScrolled = false;

  // Plant App Theme
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cSuccess = const Color(0xFF4CAF50);
  final Color cWarning = const Color(0xFFFF9800);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();

    _scrollController = ScrollController();
    _scrollController.addListener(() {
      if (_scrollController.offset > 50 && !_isScrolled) {
        setState(() => _isScrolled = true);
      } else if (_scrollController.offset <= 50 && _isScrolled) {
        setState(() => _isScrolled = false);
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cDarkBg,
      body: Stack(
        children: [
          // Content
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // App Bar Image
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                backgroundColor: cDarkBg,
                elevation: 0,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: cCardBg.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.arrow_back, color: cTextPrimary, size: 20),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        'https://images.unsplash.com/photo-1542601906990-b4d3fb778b09?w=800',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(color: cCardBg),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              cDarkBg.withValues(alpha: 0.8),
                              cDarkBg,
                            ],
                            stops: const [0.0, 0.7, 1.0],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 24,
                        right: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: cLimeAccent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "Active Project",
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: cDarkBg,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              widget.projectName,
                              style: GoogleFonts.outfit(
                                fontSize: 28,
                                color: cTextPrimary,
                                fontWeight: FontWeight.w800,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.location_on, color: cTextSecondary, size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  "West Bengal, India",
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: cTextSecondary,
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

              // Body
              SliverToBoxAdapter(
                child: FadeTransition(
                  opacity: _fadeController,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Stats Grid
                        _buildStatsGrid(),

                        const SizedBox(height: 32),

                        // Quick Actions
                        _buildSectionTitle("Quick Actions"),
                        const SizedBox(height: 16),
                        _buildQuickActionsGrid(),

                        const SizedBox(height: 32),

                        // Project Description
                        _buildSectionTitle("About Project"),
                        const SizedBox(height: 12),
                        Text(
                          "This project aims to restore the mangrove ecosystem in the Sundarbans delta. By planting native mangrove species, we are protecting the coastline from erosion, providing habitat for wildlife, and sequestering significant amounts of carbon.",
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: cTextSecondary,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Recent Activity
                        _buildSectionTitle("Recent Activity"),
                        const SizedBox(height: 16),
                        _buildActivityItem(
                          "Site Visit Completed",
                          "Field officer verified the planting site.",
                          "2 days ago",
                          Icons.check_circle_outline,
                        ),
                        _buildActivityItem(
                          "New Photos Uploaded",
                          "15 new images added to gallery.",
                          "5 days ago",
                          Icons.photo_library_outlined,
                        ),
                        _buildActivityItem(
                          "Carbon Data Updated",
                          "Monthly measurements recorded.",
                          "1 week ago",
                          Icons.bar_chart,
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 20,
        color: cTextPrimary,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard("Trees Planted", "12,500", Icons.forest_outlined, cLimeAccent),
        _buildStatCard("Carbon Offset", "250t", Icons.co2, cSuccess),
        _buildStatCard("Survival Rate", "85%", Icons.favorite_border, cWarning),
        _buildStatCard("Area Covered", "50ha", Icons.map_outlined, cTextPrimary),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cCardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  color: cTextPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: cTextSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                "Data Entry",
                Icons.edit_note,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CarbonDataEntryScreen(
                      projectId: widget.projectId,
                      projectName: widget.projectName,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildActionCard(
                "Upload Photos",
                Icons.add_a_photo_outlined,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PhotoUploadScreen(
                      projectId: widget.projectId,
                      projectName: widget.projectName,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                "Progress Update",
                Icons.trending_up,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProgressUpdateScreen(
                      projectId: widget.projectId,
                      projectName: widget.projectName,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildActionCard(
                "Upload Evidence",
                Icons.upload_file,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UploadEvidenceScreen(
                      projectId: widget.projectId,
                      projectName: widget.projectName,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildActionCard(
          "Verification Status",
          Icons.verified_user_outlined,
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VerificationStatusScreen(
                projectId: widget.projectId,
                projectName: widget.projectName,
              ),
            ),
          ),
          isFullWidth: true,
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, IconData icon, VoidCallback onTap, {bool isFullWidth = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: cCardBg.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: cLimeAccent.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: isFullWidth ? MainAxisAlignment.start : MainAxisAlignment.center,
          children: [
            Icon(icon, color: cLimeAccent, size: 24),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: cTextPrimary,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: isFullWidth ? TextAlign.start : TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
            if (isFullWidth) ...[
              const Spacer(),
              Icon(Icons.arrow_forward_ios, color: cTextSecondary, size: 14),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(String title, String subtitle, String time, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cCardBg,
        borderRadius: BorderRadius.circular(16),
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
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: cLimeAccent, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: cTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: cTextSecondary.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
