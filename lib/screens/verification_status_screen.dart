import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VerificationStatusScreen extends StatefulWidget {
  final String projectId;
  final String projectName;
  
  const VerificationStatusScreen({
    super.key,
    required this.projectId,
    required this.projectName,
  });

  @override
  State<VerificationStatusScreen> createState() => _VerificationStatusScreenState();
}

class _VerificationStatusScreenState extends State<VerificationStatusScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  
  // Plant App Theme
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cSuccess = const Color(0xFF4CAF50);
  final Color cWarning = const Color(0xFFFF9800);
  final Color cError = const Color(0xFFFF5252);

  // Mock data
  final List<Map<String, dynamic>> _verificationSteps = [
    {
      "title": "Initial Submission",
      "date": "Oct 15, 2023",
      "status": "Completed",
      "description": "Project proposal and initial documentation submitted."
    },
    {
      "title": "Document Review",
      "date": "Oct 20, 2023",
      "status": "Completed",
      "description": "Legal and environmental compliance documents verified."
    },
    {
      "title": "Site Visit",
      "date": "Nov 05, 2023",
      "status": "Completed",
      "description": "Field officer visited the site for preliminary assessment."
    },
    {
      "title": "Carbon Estimation",
      "date": "Nov 12, 2023",
      "status": "In Progress",
      "description": "Calculating projected carbon sequestration potential."
    },
    {
      "title": "Final Approval",
      "date": "Pending",
      "status": "Pending",
      "description": "Final review by the certification board."
    },
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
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
              opacity: 0.03,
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
                
                // Content
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeController,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Overall Status Card
                          _buildOverallStatusCard(),
                          
                          const SizedBox(height: 32),
                          
                          // Timeline
                          _buildSectionTitle("Verification Timeline"),
                          const SizedBox(height: 24),
                          _buildTimeline(),
                          
                          const SizedBox(height: 32),
                          
                          // Contact Support
                          _buildContactSupport(),
                        ],
                      ),
                    ),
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
    return Container(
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
              child: Icon(Icons.arrow_back, color: cTextPrimary, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Verification Status",
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.projectName,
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

  Widget _buildOverallStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            cLimeAccent.withValues(alpha: 0.2),
            cCardBg,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: cLimeAccent.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cLimeAccent.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.hourglass_top, color: cLimeAccent, size: 32),
          ),
          const SizedBox(height: 16),
          Text(
            "In Progress",
            style: GoogleFonts.outfit(
              fontSize: 24,
              color: cTextPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Your project is currently under review. Estimated completion: 2 weeks.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          LinearProgressIndicator(
            value: 0.65,
            backgroundColor: cCardBg,
            color: cLimeAccent,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "65% Complete",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: cLimeAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Step 4 of 5",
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

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 18,
        color: cTextPrimary,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildTimeline() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _verificationSteps.length,
      itemBuilder: (context, index) {
        final step = _verificationSteps[index];
        final isLast = index == _verificationSteps.length - 1;
        final status = step["status"];
        
        Color statusColor;
        IconData statusIcon;
        
        if (status == "Completed") {
          statusColor = cSuccess;
          statusIcon = Icons.check;
        } else if (status == "In Progress") {
          statusColor = cWarning;
          statusIcon = Icons.sync;
        } else {
          statusColor = cTextSecondary.withValues(alpha: 0.3);
          statusIcon = Icons.circle_outlined;
        }

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Timeline line and dot
              Column(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: status == "Pending" ? Colors.transparent : statusColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: status == "Pending" ? statusColor : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      statusIcon,
                      color: status == "Pending" ? Colors.transparent : cDarkBg,
                      size: 14,
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        color: status == "Completed" 
                            ? cSuccess.withValues(alpha: 0.5) 
                            : cTextSecondary.withValues(alpha: 0.1),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            step["title"],
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              color: status == "Pending" 
                                  ? cTextSecondary 
                                  : cTextPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (status != "Pending")
                            Text(
                              step["date"],
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: cTextSecondary,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step["description"],
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: cTextSecondary.withValues(alpha: 0.8),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildContactSupport() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cCardBg.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cLimeAccent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.support_agent, color: cLimeAccent, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Need Help?",
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Contact our support team for questions about verification.",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: cTextSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
