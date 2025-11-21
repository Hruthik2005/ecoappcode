import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProgressUpdateScreen extends StatefulWidget {
  final String projectId;
  final String projectName;
  
  const ProgressUpdateScreen({
    super.key,
    required this.projectId,
    required this.projectName,
  });

  @override
  State<ProgressUpdateScreen> createState() => _ProgressUpdateScreenState();
}

class _ProgressUpdateScreenState extends State<ProgressUpdateScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  
  // Form data
  String _season = "Monsoon";
  int _currentSaplingCount = 0;
  double _survivalRate = 0.0;
  int _averageHeight = 0;
  int _canopyDiameter = 0;
  double _canopyCover = 0.0;
  
  // Environmental measurements
  double _soilMoisture = 0.0;
  double _waterSalinity = 0.0;
  double _airTemperature = 25.0;
  double _waterPH = 7.0;
  double _tidalHeight = 0.0;
  
  // Maintenance activities
  final Map<String, bool> _maintenanceActivities = {
    "Replanting Done": false,
    "Fencing Repaired": false,
    "Weeding/Cleaning": false,
    "Pest Control Applied": false,
    "Community Training Session": false,
    "Watering/Irrigation": false,
    "Fertilizer Applied": false,
  };
  
  // Issue tracking
  String? _issueType;
  String _issueSeverity = "Low";
  // String _actionTaken = "";  // Will be used when implementing actual data submission

  // Plant App Theme
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cSuccess = const Color(0xFF4CAF50);
  final Color cWarning = const Color(0xFFFF9800);
  final Color cError = const Color(0xFFFF5252);

  final List<String> _seasons = ["Monsoon", "Pre-monsoon", "Post-monsoon", "Summer"];
  final List<String> _issueTypes = [
    "Pest Attack",
    "Disease Outbreak",
    "Flooding",
    "Drought Stress",
    "Human/Animal Damage",
    "Other"
  ];
  final List<String> _severityLevels = ["Low", "Medium", "High"];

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

  void _submitUpdate() {
    if (_currentSaplingCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter current sapling count'),
          backgroundColor: cWarning,
        ),
      );
      return;
    }

    // TODO: Implement actual submission logic
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Progress update submitted successfully! 📊'),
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
                          // Season Selection
                          _buildSeasonSection(),
                          
                          const SizedBox(height: 24),
                          
                          // Survival & Growth Metrics
                          _buildSectionTitle("🌱 Survival & Growth Metrics"),
                          const SizedBox(height: 16),
                          _buildSaplingCountSection(),
                          const SizedBox(height: 16),
                          _buildSurvivalRateSection(),
                          const SizedBox(height: 16),
                          _buildAverageHeightSection(),
                          const SizedBox(height: 16),
                          _buildCanopyDiameterSection(),
                          const SizedBox(height: 16),
                          _buildCanopyCoverSection(),
                          
                          const SizedBox(height: 32),
                          
                          // Environmental Measurements
                          _buildSectionTitle("🌊 Environmental Measurements"),
                          const SizedBox(height: 16),
                          _buildSliderField(
                            "Soil Moisture %",
                            _soilMoisture,
                            0,
                            100,
                            (value) => setState(() => _soilMoisture = value),
                          ),
                          const SizedBox(height: 16),
                          _buildSliderField(
                            "Water Salinity (ppt)",
                            _waterSalinity,
                            0,
                            50,
                            (value) => setState(() => _waterSalinity = value),
                          ),
                          const SizedBox(height: 16),
                          _buildSliderField(
                            "Air Temperature (°C)",
                            _airTemperature,
                            0,
                            50,
                            (value) => setState(() => _airTemperature = value),
                          ),
                          const SizedBox(height: 16),
                          _buildSliderField(
                            "Water pH",
                            _waterPH,
                            0,
                            14,
                            (value) => setState(() => _waterPH = value),
                          ),
                          const SizedBox(height: 16),
                          _buildSliderField(
                            "Tidal Height (meters)",
                            _tidalHeight,
                            0,
                            10,
                            (value) => setState(() => _tidalHeight = value),
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // Maintenance Activities
                          _buildSectionTitle("🔧 Maintenance Activities"),
                          const SizedBox(height: 16),
                          _buildMaintenanceCheckboxes(),
                          
                          const SizedBox(height: 32),
                          
                          // Issues/Challenges
                          _buildSectionTitle("⚠️ Issues/Challenges (Optional)"),
                          const SizedBox(height: 16),
                          _buildIssueSection(),
                          
                          const SizedBox(height: 32),
                          
                          // Submit Button
                          _buildSubmitButton(),
                          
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
                  "Post Progress Update",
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

  Widget _buildSeasonSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "📅 Measurement Season",
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: _seasons.map((season) {
            final isSelected = _season == season;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _season = season),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? cLimeAccent : cCardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.1),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    season,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 11,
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

  Widget _buildSaplingCountSection() {
    return _buildNumberField(
      "Current Sapling Count",
      _currentSaplingCount,
      (value) => setState(() => _currentSaplingCount = value),
      Icons.nature,
    );
  }

  Widget _buildSurvivalRateSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Survival Rate %",
              style: GoogleFonts.inter(
                fontSize: 14,
                color: cTextSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              "${_survivalRate.toStringAsFixed(1)}%",
              style: GoogleFonts.spaceGrotesk(
                fontSize: 16,
                color: cLimeAccent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: cLimeAccent,
            inactiveTrackColor: cCardBg,
            thumbColor: cLimeAccent,
            overlayColor: cLimeAccent.withValues(alpha: 0.2),
          ),
          child: Slider(
            value: _survivalRate,
            min: 0,
            max: 100,
            divisions: 100,
            onChanged: (value) => setState(() => _survivalRate = value),
          ),
        ),
      ],
    );
  }

  Widget _buildAverageHeightSection() {
    return _buildNumberField(
      "Average Height (cm)",
      _averageHeight,
      (value) => setState(() => _averageHeight = value),
      Icons.height,
    );
  }

  Widget _buildCanopyDiameterSection() {
    return _buildNumberField(
      "Canopy Diameter (cm)",
      _canopyDiameter,
      (value) => setState(() => _canopyDiameter = value),
      Icons.circle_outlined,
    );
  }

  Widget _buildCanopyCoverSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Canopy Cover %",
              style: GoogleFonts.inter(
                fontSize: 14,
                color: cTextSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              "${_canopyCover.toStringAsFixed(0)}%",
              style: GoogleFonts.spaceGrotesk(
                fontSize: 16,
                color: cSuccess,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: cSuccess,
            inactiveTrackColor: cCardBg,
            thumbColor: cSuccess,
            overlayColor: cSuccess.withValues(alpha: 0.2),
          ),
          child: Slider(
            value: _canopyCover,
            min: 0,
            max: 100,
            divisions: 100,
            onChanged: (value) => setState(() => _canopyCover = value),
          ),
        ),
      ],
    );
  }

  Widget _buildNumberField(
    String label,
    int value,
    Function(int) onChanged,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: cCardBg.withValues(alpha: 0.5),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: cLimeAccent.withValues(alpha: 0.15),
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
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "0",
                    hintStyle: GoogleFonts.spaceGrotesk(
                      fontSize: 18,
                      color: cTextSecondary.withValues(alpha: 0.3),
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 18,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                  onChanged: (text) {
                    final intValue = int.tryParse(text) ?? 0;
                    onChanged(intValue);
                  },
                  controller: TextEditingController(text: value == 0 ? "" : value.toString()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderField(
    String label,
    double value,
    double min,
    double max,
    Function(double) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: cTextSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              value.toStringAsFixed(1),
              style: GoogleFonts.spaceGrotesk(
                fontSize: 16,
                color: cLimeAccent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: cLimeAccent,
            inactiveTrackColor: cCardBg,
            thumbColor: cLimeAccent,
            overlayColor: cLimeAccent.withValues(alpha: 0.2),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: ((max - min) * 10).toInt(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildMaintenanceCheckboxes() {
    return Column(
      children: _maintenanceActivities.keys.map((activity) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: cCardBg.withValues(alpha: 0.5),
            border: Border.all(
              color: _maintenanceActivities[activity]!
                  ? cLimeAccent
                  : Colors.white.withValues(alpha: 0.1),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _maintenanceActivities[activity] = !_maintenanceActivities[activity]!;
                  });
                },
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _maintenanceActivities[activity]! ? cLimeAccent : cCardBg,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: _maintenanceActivities[activity]!
                          ? cLimeAccent
                          : Colors.white.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: _maintenanceActivities[activity]!
                      ? Icon(Icons.check, color: cDarkBg, size: 16)
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                activity,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: cTextPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildIssueSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Issue Type
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: cCardBg.withValues(alpha: 0.5),
            border: Border.all(
              color: cWarning.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: DropdownButton<String>(
            value: _issueType,
            isExpanded: true,
            underline: const SizedBox(),
            dropdownColor: cCardBg,
            hint: Text(
              "Select Issue Type",
              style: GoogleFonts.inter(
                fontSize: 14,
                color: cTextSecondary.withValues(alpha: 0.5),
              ),
            ),
            icon: Icon(Icons.arrow_drop_down, color: cWarning),
            items: _issueTypes
                .map((issue) => DropdownMenuItem(
                      value: issue,
                      child: Text(
                        issue,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: cTextPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ))
                .toList(),
            onChanged: (value) => setState(() => _issueType = value),
          ),
        ),
        
        if (_issueType != null) ...[
          const SizedBox(height: 16),
          
          // Severity
          Text(
            "Severity",
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: _severityLevels.map((severity) {
              final isSelected = _issueSeverity == severity;
              Color severityColor = cLimeAccent;
              if (severity == "Medium") severityColor = cWarning;
              if (severity == "High") severityColor = cError;
              
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _issueSeverity = severity),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? severityColor : cCardBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? severityColor : severityColor.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      severity,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: isSelected ? cDarkBg : severityColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 16),
          
          // Action Taken
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: cCardBg.withValues(alpha: 0.5),
              border: Border.all(
                color: cWarning.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            child: TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Action taken to resolve issue...",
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
              onChanged: (value) {}, // => _actionTaken = value,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSubmitButton() {
    return GestureDetector(
      onTap: _submitUpdate,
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
            Icon(Icons.check_circle, color: cDarkBg, size: 24),
            const SizedBox(width: 12),
            Text(
              "Submit Update",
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
