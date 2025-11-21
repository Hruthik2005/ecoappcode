import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ecosync/screens/camera_screen.dart';
import 'package:geolocator/geolocator.dart';

class PhotoUploadScreen extends StatefulWidget {
  final String projectId;
  final String projectName;
  
  const PhotoUploadScreen({
    super.key,
    required this.projectId,
    required this.projectName,
  });

  @override
  State<PhotoUploadScreen> createState() => _PhotoUploadScreenState();
}

class _PhotoUploadScreenState extends State<PhotoUploadScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  
  // Photo data
  String? _photoPath;
  String _gpsCoordinates = "Capturing...";
  int _plotNumber = 1;
  final List<String> _selectedSpecies = [];
  int _saplingCount = 0;
  String _growthStage = "Seedling";
  String _photoCategory = "Progress Update";
  
  // Available options
  final List<String> _speciesList = [
    "Rhizophora mucronata",
    "Rhizophora apiculata",
    "Avicennia marina",
    "Avicennia officinalis",
    "Bruguiera gymnorrhiza",
    "Excoecaria agallocha",
    "Heritiera fomes",
  ];
  
  final List<String> _growthStages = ["Seedling", "Juvenile", "Mature"];
  final List<String> _photoCategories = [
    "Baseline",
    "Progress Update",
    "Maintenance",
    "Issue/Problem",
    "Community Activity",
  ];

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
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..forward();
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
    
    _captureGPS();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _captureGPS() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      
      if (mounted) {
        setState(() {
          _gpsCoordinates = "${position.latitude.toStringAsFixed(6)}, ${position.longitude.toStringAsFixed(6)}";
        });
      }
    } catch (e) {
      debugPrint('Error getting location: $e');
      if (mounted) {
        setState(() {
          _gpsCoordinates = "Location unavailable";
        });
      }
    }
  }

  void _capturePhoto() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CameraScreen(
          projectId: widget.projectId,
          projectName: widget.projectName,
        ),
      ),
    );
    
    // Refresh GPS after returning from camera
    _captureGPS();
  }

  void _uploadPhoto() {
    if (_photoPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please capture a photo first'),
          backgroundColor: cWarning,
        ),
      );
      return;
    }
    
    if (_selectedSpecies.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select at least one species'),
          backgroundColor: cWarning,
        ),
      );
      return;
    }

    // TODO: Implement actual upload logic
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Photo uploaded successfully! 📸'),
        backgroundColor: cSuccess,
      ),
    );
    
    Navigator.pop(context);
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
                          // Camera preview / Photo
                          _buildPhotoSection(),
                          
                          const SizedBox(height: 24),
                          
                          // GPS Info
                          _buildGPSSection(),
                          
                          const SizedBox(height: 24),
                          
                          // Plot Number
                          _buildPlotNumberSection(),
                          
                          const SizedBox(height: 24),
                          
                          // Species Selection
                          _buildSpeciesSection(),
                          
                          const SizedBox(height: 24),
                          
                          // Sapling Count
                          _buildSaplingCountSection(),
                          
                          const SizedBox(height: 24),
                          
                          // Growth Stage
                          _buildGrowthStageSection(),
                          
                          const SizedBox(height: 24),
                          
                          // Photo Category
                          _buildPhotoCategorySection(),
                          
                          const SizedBox(height: 24),
                          
                          // Notes
                          _buildNotesSection(),
                          
                          const SizedBox(height: 32),
                          
                          // Upload Button
                          _buildUploadButton(),
                          
                          const SizedBox(height: 24),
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
                  "Upload Photo Evidence",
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

  Widget _buildPhotoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "📸 Capture Photo",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _capturePhoto,
          child: Container(
            height: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: cCardBg,
              border: Border.all(
                color: cLimeAccent.withValues(alpha: 0.2),
                width: 2,
              ),
            ),
            child: _photoPath == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt, size: 64, color: cLimeAccent),
                      const SizedBox(height: 12),
                      Text(
                        "Tap to capture photo",
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: cTextSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                : Stack(
                    children: [
                      Center(
                        child: Icon(Icons.check_circle, size: 80, color: cSuccess),
                      ),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: cCardBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.edit, size: 20, color: cLimeAccent),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildGPSSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: cCardBg.withValues(alpha: 0.5),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cLimeAccent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.location_on, color: cLimeAccent, size: 24),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "GPS Coordinates",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: cTextSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _gpsCoordinates,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 16,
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

  Widget _buildPlotNumberSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "📍 Plot Number",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: cCardBg.withValues(alpha: 0.5),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1.5,
            ),
          ),
          child: DropdownButton<int>(
            value: _plotNumber,
            isExpanded: true,
            underline: const SizedBox(),
            dropdownColor: cCardBg,
            icon: Icon(Icons.arrow_drop_down, color: cLimeAccent),
            items: List.generate(40, (index) => index + 1)
                .map((plot) => DropdownMenuItem(
                      value: plot,
                      child: Text(
                        "Plot $plot",
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: cTextPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ))
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _plotNumber = value);
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSpeciesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "🌿 Species Visible",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _speciesList.map((species) {
            final isSelected = _selectedSpecies.contains(species);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedSpecies.remove(species);
                  } else {
                    _selectedSpecies.add(species);
                  }
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? cLimeAccent : cCardBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.1),
                    width: 1.5,
                  ),
                ),
                child: Text(
                  species,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: isSelected ? cDarkBg : cTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSaplingCountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "🌱 Sapling Count in Photo",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildCounterButton(Icons.remove, () {
              if (_saplingCount > 0) {
                setState(() => _saplingCount--);
              }
            }),
            const SizedBox(width: 16),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: cCardBg.withValues(alpha: 0.5),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                    width: 1.5,
                  ),
                ),
                child: Text(
                  _saplingCount.toString(),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 24,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            _buildCounterButton(Icons.add, () {
              setState(() => _saplingCount++);
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildCounterButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: cLimeAccent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: cLimeAccent.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, color: cDarkBg, size: 24),
      ),
    );
  }

  Widget _buildGrowthStageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "📊 Growth Stage",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: _growthStages.map((stage) {
            final isSelected = _growthStage == stage;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _growthStage = stage),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: isSelected ? cLimeAccent : cCardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.1),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    stage,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: isSelected ? cDarkBg : cTextSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPhotoCategorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "🏷️ Photo Category",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _photoCategories.map((category) {
            final isSelected = _photoCategory == category;
            return GestureDetector(
              onTap: () => setState(() => _photoCategory = category),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? cLimeAccent : cCardBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.1),
                    width: 1.5,
                  ),
                ),
                child: Text(
                  category,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: isSelected ? cDarkBg : cTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "📝 Notes / Observations (Optional)",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: cCardBg.withValues(alpha: 0.5),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1.5,
            ),
          ),
          child: TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Add any observations or notes...",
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
            onChanged: (value) {}, // => _notes = value,
          ),
        ),
      ],
    );
  }

  Widget _buildUploadButton() {
    return GestureDetector(
      onTap: _uploadPhoto,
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
            Icon(Icons.upload, color: cDarkBg, size: 24),
            const SizedBox(width: 12),
            Text(
              "Upload Photo",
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
