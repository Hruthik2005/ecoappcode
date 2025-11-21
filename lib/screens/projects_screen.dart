import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ecosync/screens/create_project_screen.dart';
import 'package:ecosync/screens/project_details_screen.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  
  // Plant App Theme
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cSuccess = const Color(0xFF4CAF50);
  final Color cWarning = const Color(0xFFFF9800);

  // Mock Data
  final List<Map<String, dynamic>> _projects = [
    {
      "id": "1",
      "name": "Sundarbans Mangrove Restoration",
      "location": "West Bengal, India",
      "image": "https://images.unsplash.com/photo-1542601906990-b4d3fb778b09?w=800",
      "progress": 0.75,
      "status": "Active",
      "treesPlanted": 12500,
      "target": 15000,
      "carbonOffset": "250t",
    },
    {
      "id": "2",
      "name": "Amazon Rainforest Reforestation",
      "location": "Amazonas, Brazil",
      "image": "https://images.unsplash.com/photo-1516214104703-d870798883c5?w=800",
      "progress": 0.45,
      "status": "Active",
      "treesPlanted": 4500,
      "target": 10000,
      "carbonOffset": "120t",
    },
    {
      "id": "3",
      "name": "Urban Green Belt Initiative",
      "location": "London, UK",
      "image": "https://images.unsplash.com/photo-1448375240586-dfd8f3793371?w=800",
      "progress": 1.0,
      "status": "Completed",
      "treesPlanted": 5000,
      "target": 5000,
      "carbonOffset": "85t",
    },
    {
      "id": "4",
      "name": "Coastal Mangrove Defense",
      "location": "Jakarta, Indonesia",
      "image": "https://images.unsplash.com/photo-1584553153336-bbfab2f0f87e?w=800",
      "progress": 0.20,
      "status": "Planning",
      "treesPlanted": 0,
      "target": 8000,
      "carbonOffset": "0t",
    },
  ];

  String _searchQuery = "";
  String _selectedFilter = "All";
  final List<String> _filters = ["All", "Active", "Completed", "Planning"];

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

  List<Map<String, dynamic>> get _filteredProjects {
    return _projects.where((project) {
      final matchesSearch = project["name"].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          project["location"].toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesFilter = _selectedFilter == "All" || project["status"] == _selectedFilter;
      return matchesSearch && matchesFilter;
    }).toList();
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
                
                // Search & Filter
                _buildSearchAndFilter(),
                
                // Project List
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeController,
                    child: _filteredProjects.isEmpty
                        ? _buildEmptyState()
                        : ListView.builder(
                            padding: const EdgeInsets.all(24),
                            itemCount: _filteredProjects.length,
                            itemBuilder: (context, index) {
                              return _buildProjectCard(_filteredProjects[index]);
                            },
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "My Projects",
                style: GoogleFonts.outfit(
                  fontSize: 28,
                  color: cTextPrimary,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "${_projects.length} active initiatives",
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
                MaterialPageRoute(builder: (_) => const CreateProjectScreen()),
              );
            },
            child: Container(
              width: 56,
              height: 56,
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
              child: Icon(Icons.add, color: cDarkBg, size: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Column(
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: cCardBg.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.05),
                width: 1,
              ),
            ),
            child: TextField(
              style: GoogleFonts.inter(color: cTextPrimary),
              decoration: InputDecoration(
                hintText: "Search projects...",
                hintStyle: GoogleFonts.inter(color: cTextSecondary.withValues(alpha: 0.5)),
                border: InputBorder.none,
                icon: Icon(Icons.search, color: cTextSecondary),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: _filters.map((filter) {
              final isSelected = _selectedFilter == filter;
              return GestureDetector(
                onTap: () => setState(() => _selectedFilter = filter),
                child: Container(
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? cLimeAccent : cCardBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.1),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    filter,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: isSelected ? cDarkBg : cTextSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildProjectCard(Map<String, dynamic> project) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProjectDetailsScreen(
              projectId: project["id"],
              projectName: project["name"],
            ),
          ),
        );
      },
      child: Container(
        height: 240,
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: cCardBg,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.05),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
          image: DecorationImage(
            image: NetworkImage(project["image"]),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                cDarkBg.withValues(alpha: 0.6),
                cDarkBg.withValues(alpha: 0.95),
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Row (Status & Carbon)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatusBadge(project["status"]),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.eco, color: cLimeAccent, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          project["carbonOffset"],
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: cTextPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              // Bottom Content
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project["name"],
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      color: cTextPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: cTextSecondary, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        project["location"],
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: cTextSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Progress Bar
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Progress",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: cTextSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "${(project["progress"] * 100).toInt()}%",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: cLimeAccent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: project["progress"],
                          backgroundColor: Colors.white.withValues(alpha: 0.1),
                          color: cLimeAccent,
                          minHeight: 6,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${project["treesPlanted"]} planted",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: cTextSecondary,
                            ),
                          ),
                          Text(
                            "Goal: ${project["target"]}",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: cTextSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    if (status == "Active") {
      color = cLimeAccent;
    } else if (status == "Completed") {
      color = cSuccess;
    } else {
      color = cWarning;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        status,
        style: GoogleFonts.inter(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, color: cTextSecondary.withValues(alpha: 0.5), size: 64),
          const SizedBox(height: 16),
          Text(
            "No projects found",
            style: GoogleFonts.outfit(
              fontSize: 20,
              color: cTextPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Try adjusting your search or filters",
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
