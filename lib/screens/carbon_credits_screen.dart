import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CarbonCreditsScreen extends StatefulWidget {
  const CarbonCreditsScreen({super.key});

  @override
  State<CarbonCreditsScreen> createState() => _CarbonCreditsScreenState();
}

class _CarbonCreditsScreenState extends State<CarbonCreditsScreen> with TickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  // --- PALETTE: DARK GLASSMORPHIC EDITION ---
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cSuccessGreen = const Color(0xFFC8FF3D); // Reusing Lime for success

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
    _shimmerAnimation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cDarkBg,
      body: Stack(
        children: [
          // --- AMBIENT GLOW ---
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [cLimeAccent.withValues(alpha: 0.15), Colors.transparent],
                  radius: 0.8,
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: cDarkBg.withValues(alpha: 0.9),
                    border: Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: cCardBg,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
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
                              "Carbon Credits",
                              style: GoogleFonts.outfit(
                                fontSize: 20,
                                color: cTextPrimary,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "Blockchain-verified tokens",
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: cTextSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: cLimeAccent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: cLimeAccent.withValues(alpha: 0.2)),
                        ),
                        child: Icon(Icons.verified, color: cLimeAccent, size: 24),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(24),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      // Total Credits Card
                      _buildTotalCreditsCard(),

                      const SizedBox(height: 24),

                      // Credit Stats
                      _buildCreditStats(),

                      const SizedBox(height: 24),

                      // Blockchain Info
                      _buildSectionTitle("Blockchain Verification"),
                      const SizedBox(height: 16),
                      _buildBlockchainCard(),

                      const SizedBox(height: 24),

                      // Credit History
                      _buildSectionTitle("Credit Issuance History"),
                      const SizedBox(height: 16),
                      _buildCreditHistory(),

                      const SizedBox(height: 24),

                      // Actions
                      _buildActionButtons(),

                      // Bottom padding for navbar clearance
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalCreditsCard() {
    return Container(
      decoration: BoxDecoration(
        color: cCardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cLimeAccent.withValues(alpha: 0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: cLimeAccent.withValues(alpha: 0.05),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Shimmer effect
            AnimatedBuilder(
              animation: _shimmerAnimation,
              builder: (context, child) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment(_shimmerAnimation.value, 0),
                      end: Alignment((_shimmerAnimation.value + 1).clamp(-1.0, 1.0), 0),
                      colors: [
                        Colors.transparent,
                        cLimeAccent.withValues(alpha: 0.05),
                        Colors.transparent,
                      ],
                    ),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: cLimeAccent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.eco, color: cLimeAccent, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "Total Carbon Credits",
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          color: cTextSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "450",
                        style: GoogleFonts.outfit(
                          fontSize: 52,
                          color: cTextPrimary,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          "tCO₂e",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: cTextSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: cLimeAccent.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: cLimeAccent.withValues(alpha: 0.2)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.trending_up, color: cLimeAccent, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          "+125 tCO₂e this month",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: cLimeAccent,
                            fontWeight: FontWeight.w700,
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
    );
  }

  Widget _buildCreditStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.token_outlined,
            label: "Tokens",
            value: "450",
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.attach_money,
            label: "Est. Value",
            value: "\$6,750",
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.forest_outlined,
            label: "Projects",
            value: "3",
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cCardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Icon(icon, color: cLimeAccent, size: 26),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: cTextPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 10,
              color: cTextSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlockchainCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cCardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          _buildBlockchainRow("Smart Contract", "0xA7B9...3F2E", Icons.code),
          Divider(color: Colors.white.withValues(alpha: 0.1), height: 24),
          _buildBlockchainRow("Blockchain", "Ethereum Mainnet", Icons.link),
          Divider(color: Colors.white.withValues(alpha: 0.1), height: 24),
          _buildBlockchainRow("Token Standard", "ERC-1155", Icons.token),
          Divider(color: Colors.white.withValues(alpha: 0.1), height: 24),
          _buildBlockchainRow("Last Updated", "2 hours ago", Icons.update),
        ],
      ),
    );
  }

  Widget _buildBlockchainRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: cLimeAccent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: cLimeAccent),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: cTextSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.spaceMono(
                  fontSize: 13,
                  color: cTextPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        if (label == "Smart Contract")
          Icon(Icons.copy, size: 16, color: cTextSecondary.withValues(alpha: 0.6)),
      ],
    );
  }

  Widget _buildCreditHistory() {
    return Column(
      children: [
        _buildHistoryCard(
          date: "15 Mar 2024",
          amount: "+125 tCO₂e",
          project: "Mangrove Zone Alpha",
          txHash: "0x7F3D...9B4A",
        ),
        const SizedBox(height: 12),
        _buildHistoryCard(
          date: "28 Feb 2024",
          amount: "+200 tCO₂e",
          project: "Coastal Marsh Restoration",
          txHash: "0x2A8E...6C1F",
        ),
        const SizedBox(height: 12),
        _buildHistoryCard(
          date: "10 Jan 2024",
          amount: "+125 tCO₂e",
          project: "Seagrass Bed #04",
          txHash: "0x9D4B...3E7A",
        ),
      ],
    );
  }

  Widget _buildHistoryCard({
    required String date,
    required String amount,
    required String project,
    required String txHash,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cCardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cLimeAccent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.add_circle_outline, color: cLimeAccent, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  amount,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: cLimeAccent,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  project,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.link, size: 10, color: cTextSecondary.withValues(alpha: 0.5)),
                    const SizedBox(width: 4),
                    Text(
                      txHash,
                      style: GoogleFonts.spaceMono(
                        fontSize: 10,
                        color: cTextSecondary.withValues(alpha: 0.6),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(Icons.verified, color: cLimeAccent, size: 20),
              const SizedBox(height: 4),
              Text(
                date,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  color: cTextSecondary.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        _buildActionButton(
          label: "View on Blockchain Explorer",
          icon: Icons.open_in_new,
          onTap: () {
            // Open blockchain explorer
          },
        ),
        const SizedBox(height: 12),
        _buildActionButton(
          label: "Download Certificate",
          icon: Icons.download,
          onTap: () {
            // Download certificate
          },
        ),
        const SizedBox(height: 12),
        _buildActionButton(
          label: "Share Credits",
          icon: Icons.share,
          onTap: () {
            // Share functionality
          },
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        decoration: BoxDecoration(
          color: cCardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: cTextPrimary, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: cTextPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: cLimeAccent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 18,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
