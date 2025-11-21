import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ecosync/screens/notifications_screen.dart';

// Design Colors
const cDarkBg = Color(0xFF0A0E0D);
const cLimeAccent = Color(0xFFC8FF3D);
const cCardBg = Color(0xFF1A1F1E);
const cTextPrimary = Color(0xFFFFFFFF);
const cTextSecondary = Color(0xFFB0B0B0);

class EcoProject {
  final String location;
  final String name;
  final String type;
  final String imageUrl;
  final int saplings;
  final double carbonStock;
  final int survivalRate;

  EcoProject(this.location, this.name, this.type, this.imageUrl, this.saplings, this.carbonStock, this.survivalRate);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  
  final List<String> _categories = ['All', 'Mangrove', 'Seagrass', 'Tidal Marsh'];
  
  final List<EcoProject> _allProjects = [
    EcoProject('Sundarbans Delta', 'Coastal Mangrove Restoration', 'Mangrove', 'assets/images/mangrove.jpg', 1240, 45.2, 87),
    EcoProject('Kutch Coast', 'Seagrass Meadow Revival', 'Seagrass', 'assets/images/seagrass.jpg', 850, 32.8, 91),
    EcoProject('Kerala Backwaters', 'Tidal Marsh Conservation', 'Tidal Marsh', 'assets/images/marsh.jpg', 620, 28.5, 82),
    EcoProject('Andaman Islands', 'Coral-Mangrove Integration', 'Mangrove', 'assets/images/coral.jpg', 980, 38.7, 89),
  ];

  List<EcoProject> get _filteredProjects {
    return _allProjects.where((project) {
      final matchesCategory = _selectedIndex == 0 || project.type == _categories[_selectedIndex];
      final matchesSearch = project.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
                            project.location.toLowerCase().contains(_searchController.text.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cDarkBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'My Projects',
                        style: GoogleFonts.outfit(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: cTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_allProjects.length} Active Ecosystems',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: cTextSecondary,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const NotificationsScreen()),
                      );
                    },
                    child: _buildGlassIconButton(Icons.notifications_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Search Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    decoration: BoxDecoration(
                      color: cCardBg.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _searchController,
                      style: GoogleFonts.inter(color: cTextPrimary),
                      onChanged: (value) => setState(() {}),
                      decoration: InputDecoration(
                        icon: Icon(Icons.search, color: cTextSecondary, size: 20),
                        hintText: 'Search projects...',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 14,
                          color: cTextSecondary,
                        ),
                        border: InputBorder.none,
                        suffixIcon: Icon(Icons.tune, color: cLimeAccent, size: 20),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              // Category Tabs
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_categories.length, (index) {
                    return _buildCategoryChip(_categories[index], index);
                  }),
                ),
              ),
              const SizedBox(height: 24),
              
              // Project Cards
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredProjects.length,
                  itemBuilder: (context, index) {
                    final project = _filteredProjects[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildProjectCard(project),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: cLimeAccent,
        label: Text(
          'New Project',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: cDarkBg,
          ),
        ),
        icon: const Icon(Icons.add, color: cDarkBg),
      ),
    );
  }

  Widget _buildGlassIconButton(IconData icon) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: cCardBg.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Icon(icon, color: cLimeAccent, size: 20),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? cLimeAccent : cCardBg.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected ? cDarkBg : cTextPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildProjectCard(EcoProject project) {
    return ProjectCard(project: project);
  }
}

class ProjectCard extends StatefulWidget {
  final EcoProject project;
  const ProjectCard({Key? key, required this.project}) : super(key: key);

  @override
  State<ProjectCard> createState() => ProjectCardState();
}

class ProjectCardState extends State<ProjectCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        height: 200,
        child: Stack(
          children: [
            // Background Image with subtle scale animation
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 1.0 + (_controller.value * 0.05), // Subtle zoom 1.0 -> 1.05
                    child: child,
                  );
                },
                child: Image.asset(
                  widget.project.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: cCardBg),
                ),
              ),
            ),
            
            // Static Dark Gradient (Base)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      cDarkBg.withValues(alpha: 0.95),
                      cDarkBg.withValues(alpha: 0.7),
                      cDarkBg.withValues(alpha: 0.2),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),

            // Animated Shimmer Overlay
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment(-1.0 + (_controller.value * 3), -0.5),
                        end: Alignment(0.0 + (_controller.value * 3), 0.5),
                        colors: [
                          Colors.transparent,
                          Colors.white.withValues(alpha: 0.05),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: cLimeAccent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          widget.project.type,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: cDarkBg,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.more_vert,
                        color: cTextPrimary,
                        size: 20,
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.project.location,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: cLimeAccent,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.project.name,
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: cTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildMetricPill(
                            icon: Icons.eco,
                            label: '${widget.project.saplings}',
                            sublabel: 'Saplings',
                          ),
                          const SizedBox(width: 12),
                          _buildMetricPill(
                            icon: Icons.analytics,
                            label: '${widget.project.carbonStock}t',
                            sublabel: 'Carbon',
                          ),
                          const SizedBox(width: 12),
                          _buildMetricPill(
                            icon: Icons.trending_up,
                            label: '${widget.project.survivalRate}',
                            sublabel: 'Survival',
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricPill({
    required IconData icon,
    required String label,
    required String sublabel,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: cCardBg.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: cLimeAccent, size: 14),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: cTextPrimary,
                ),
              ),
              Text(
                sublabel,
                style: GoogleFonts.inter(
                  fontSize: 9,
                  color: cTextSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
