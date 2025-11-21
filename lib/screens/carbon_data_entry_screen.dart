import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CarbonDataEntryScreen extends StatefulWidget {
  final String projectId;
  final String projectName;
  
  const CarbonDataEntryScreen({
    super.key,
    required this.projectId,
    required this.projectName,
  });

  @override
  State<CarbonDataEntryScreen> createState() => _CarbonDataEntryScreenState();
}

class _CarbonDataEntryScreenState extends State<CarbonDataEntryScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  
  // Sample information
  String _sampleId = "";
  String _labPartner = "NEERI_Nagpur";
  double _costOfAnalysis = 85000;
  double _uncertaintyPercent = 10.5;
  
  // Carbon stock data
  double _aboveGroundBiomass = 0.0;  // 12.1 - 52.7 tC/ha
  double _belowGroundBiomass = 0.0;  // 8.4 - 21.8 tC/ha
  double _soilCarbon0_30 = 0.0;      // 67.8 - 112.6 tC/ha
  double _soilCarbon30_100 = 0.0;    // 19.8 - 66.3 tC/ha
  double _litterCarbon = 0.0;        // 1.8 - 4.8 tC/ha
  double _deadWoodCarbon = 0.0;      // 2.1 - 12.1 tC/ha
  double _biodiversityIndex = 7.5;   // 6.6 - 9.1
  
  // Measurement details
  String _measurementMethod = "Allometric_equations";
  String _qualityProtocol = "ISO_14064";
  int _samplingPlots = 25;
  String _verificationSource = "Field_survey";
  
  // Calculated values
  double get totalCarbonStock =>
      _aboveGroundBiomass +
      _belowGroundBiomass +
      _soilCarbon0_30 +
      _soilCarbon30_100 +
      _litterCarbon +
      _deadWoodCarbon;
  
  double get annualSequestration => totalCarbonStock * 3.67;  // CO2 factor
  
  double get estimatedCredits => annualSequestration * 1.0;  // Assuming 1 hectare

  // Plant App Theme
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cSuccess = const Color(0xFF4CAF50);
  final Color cError = const Color(0xFFFF5252);

  final List<String> _labPartners = [
    "NEERI_Nagpur",
    "IIT_Madras",
    "NRSC_Hyderabad",
    "CESS_Hyderabad",
    "ISI_Kolkata",
    "IIT_Bombay",
    "Space_Applications_Centre",
    "IISc_Bangalore",
    "National_Institute_Oceanography",
    "CMFRI_Mandapam",
  ];
  
  final List<String> _measurementMethods = [
    "Allometric_equations",
    "Core_sampling",
    "Remote_sensing",
    "Spectral_analysis",
    "Direct_measurement",
    "LiDAR_analysis",
    "NDVI_correlation",
    "Biomass_sampling",
  ];
  
  final List<String> _qualityProtocols = [
    "ISO_14064",
    "IPCC_Guidelines",
    "Remote_Sensing_Protocol",
    "NASA_Protocol",
    "UNFCCC_Protocol",
    "LiDAR_Standards",
    "ESA_Protocol",
    "National_Standards",
    "Photogrammetry_Standards",
    "Marine_Standards",
  ];
  
  final List<String> _verificationSources = [
    "Field_survey",
    "Drone_survey",
    "Satellite_data",
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..forward();
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _submitData() {
    if (_sampleId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter Sample ID'),
          backgroundColor: cError,
        ),
      );
      return;
    }
    
    if (totalCarbonStock == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter carbon stock data'),
          backgroundColor: cError,
        ),
      );
      return;
    }

    // TODO: Implement actual submission logic
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Carbon data submitted successfully! 🌿'),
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
                          // Calculated Values Card (at top for visibility)
                          _buildCalculatedValuesCard(),
                          
                          const SizedBox(height: 24),
                          
                          // Sample Information
                          _buildSectionTitle("📋 Sample Information"),
                          const SizedBox(height: 16),
                          _buildSampleIdField(),
                          const SizedBox(height: 16),
                          _buildLabPartnerDropdown(),
                          const SizedBox(height: 16),
                          _buildCostField(),
                          const SizedBox(height: 16),
                          _buildUncertaintyField(),
                          
                          const SizedBox(height: 32),
                          
                          // Carbon Stock Data
                          _buildSectionTitle("🌿 Carbon Stock Data (from Lab Report)"),
                          const SizedBox(height: 16),
                          _buildCarbonField(
                            "Above-Ground Biomass (tC/ha)",
                            "Range: 12.1 - 52.7",
                            _aboveGroundBiomass,
                            12.1,
                            52.7,
                            (value) => setState(() => _aboveGroundBiomass = value),
                          ),
                          const SizedBox(height: 16),
                          _buildCarbonField(
                            "Below-Ground Biomass (tC/ha)",
                            "Range: 8.4 - 21.8",
                            _belowGroundBiomass,
                            8.4,
                            21.8,
                            (value) => setState(() => _belowGroundBiomass = value),
                          ),
                          const SizedBox(height: 16),
                          _buildCarbonField(
                            "Soil Organic Carbon 0-30cm (tC/ha)",
                            "Range: 67.8 - 112.6",
                            _soilCarbon0_30,
                            67.8,
                            112.6,
                            (value) => setState(() => _soilCarbon0_30 = value),
                          ),
                          const SizedBox(height: 16),
                          _buildCarbonField(
                            "Soil Organic Carbon 30-100cm (tC/ha)",
                            "Range: 19.8 - 66.3",
                            _soilCarbon30_100,
                            19.8,
                            66.3,
                            (value) => setState(() => _soilCarbon30_100 = value),
                          ),
                          const SizedBox(height: 16),
                          _buildCarbonField(
                            "Litter Carbon (tC/ha)",
                            "Range: 1.8 - 4.8",
                            _litterCarbon,
                            1.8,
                            4.8,
                            (value) => setState(() => _litterCarbon = value),
                          ),
                          const SizedBox(height: 16),
                          _buildCarbonField(
                            "Dead Wood Carbon (tC/ha)",
                            "Range: 2.1 - 12.1",
                            _deadWoodCarbon,
                            2.1,
                            12.1,
                            (value) => setState(() => _deadWoodCarbon = value),
                          ),
                          const SizedBox(height: 16),
                          _buildCarbonField(
                            "Biodiversity Index",
                            "Range: 6.6 - 9.1",
                            _biodiversityIndex,
                            6.6,
                            9.1,
                            (value) => setState(() => _biodiversityIndex = value),
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // Measurement Details
                          _buildSectionTitle("🔬 Measurement Details"),
                          const SizedBox(height: 16),
                          _buildMeasurementMethodDropdown(),
                          const SizedBox(height: 16),
                          _buildQualityProtocolDropdown(),
                          const SizedBox(height: 16),
                          _buildSamplingPlotsField(),
                          const SizedBox(height: 16),
                          _buildVerificationSourceDropdown(),
                          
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
                  "Carbon Data Entry",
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

  Widget _buildCalculatedValuesCard() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: cCardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: cLimeAccent.withValues(alpha: 0.3 + (_pulseController.value * 0.2)),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: cLimeAccent.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.calculate, color: cLimeAccent, size: 24),
                  const SizedBox(width: 12),
                  Text(
                    "Auto-Calculated Values",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: cTextPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildCalculatedRow(
                "Total Carbon Stock",
                "${totalCarbonStock.toStringAsFixed(1)} tC/ha",
                cLimeAccent,
              ),
              const SizedBox(height: 12),
              _buildCalculatedRow(
                "Annual Sequestration",
                "${annualSequestration.toStringAsFixed(1)} tCO₂e/ha/yr",
                cTextPrimary,
              ),
              const SizedBox(height: 12),
              _buildCalculatedRow(
                "Estimated Credits",
                "${estimatedCredits.toStringAsFixed(1)} tCO₂e",
                cSuccess,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCalculatedRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: cTextSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Text(
            value,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 14,
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSampleIdField() {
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
      child: TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: "Sample ID (from lab kit)",
          labelStyle: GoogleFonts.inter(
            fontSize: 12,
            color: cTextSecondary,
          ),
          hintText: "e.g., SAMPLE-2023-001",
          hintStyle: GoogleFonts.inter(
            fontSize: 14,
            color: cTextSecondary.withValues(alpha: 0.5),
          ),
          isDense: true,
        ),
        style: GoogleFonts.spaceGrotesk(
          fontSize: 16,
          color: cTextPrimary,
          fontWeight: FontWeight.w600,
        ),
        onChanged: (value) => _sampleId = value,
      ),
    );
  }

  Widget _buildLabPartnerDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: cCardBg.withValues(alpha: 0.5),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: DropdownButton<String>(
        value: _labPartner,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: cCardBg,
        icon: Icon(Icons.arrow_drop_down, color: cLimeAccent),
        items: _labPartners
            .map((lab) => DropdownMenuItem(
                  value: lab,
                  child: Text(
                    lab,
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
            setState(() => _labPartner = value);
          }
        },
      ),
    );
  }

  Widget _buildCostField() {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Cost of Analysis (₹)",
            style: GoogleFonts.inter(
              fontSize: 12,
              color: cTextSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "₹45,000",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: cTextSecondary.withValues(alpha: 0.5),
                ),
              ),
              Text(
                "₹${_costOfAnalysis.toStringAsFixed(0)}",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 18,
                  color: cLimeAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "₹145,000",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: cTextSecondary.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: cLimeAccent,
              inactiveTrackColor: cCardBg,
              thumbColor: cLimeAccent,
              overlayColor: cLimeAccent.withValues(alpha: 0.2),
            ),
            child: Slider(
              value: _costOfAnalysis,
              min: 45000,
              max: 145000,
              divisions: 100,
              onChanged: (value) => setState(() => _costOfAnalysis = value),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUncertaintyField() {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Uncertainty % (from lab report)",
            style: GoogleFonts.inter(
              fontSize: 12,
              color: cTextSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "5.4%",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: cTextSecondary.withValues(alpha: 0.5),
                ),
              ),
              Text(
                "${_uncertaintyPercent.toStringAsFixed(1)}%",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 18,
                  color: cLimeAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "15.7%",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: cTextSecondary.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: cLimeAccent,
              inactiveTrackColor: cCardBg,
              thumbColor: cLimeAccent,
              overlayColor: cLimeAccent.withValues(alpha: 0.2),
            ),
            child: Slider(
              value: _uncertaintyPercent,
              min: 5.4,
              max: 15.7,
              divisions: 103,
              onChanged: (value) => setState(() => _uncertaintyPercent = value),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarbonField(
    String label,
    String range,
    double value,
    double min,
    double max,
    Function(double) onChanged,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                value.toStringAsFixed(1),
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 18,
                  color: cSuccess,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            range,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: cTextSecondary.withValues(alpha: 0.5),
            ),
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
              value: value.clamp(min, max),
              min: min,
              max: max,
              divisions: ((max - min) * 10).toInt(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeasurementMethodDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: cCardBg.withValues(alpha: 0.5),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: DropdownButton<String>(
        value: _measurementMethod,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: cCardBg,
        icon: Icon(Icons.arrow_drop_down, color: cLimeAccent),
        items: _measurementMethods
            .map((method) => DropdownMenuItem(
                  value: method,
                  child: Text(
                    method,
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
            setState(() => _measurementMethod = value);
          }
        },
      ),
    );
  }

  Widget _buildQualityProtocolDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: cCardBg.withValues(alpha: 0.5),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: DropdownButton<String>(
        value: _qualityProtocol,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: cCardBg,
        icon: Icon(Icons.arrow_drop_down, color: cLimeAccent),
        items: _qualityProtocols
            .map((protocol) => DropdownMenuItem(
                  value: protocol,
                  child: Text(
                    protocol,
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
            setState(() => _qualityProtocol = value);
          }
        },
      ),
    );
  }

  Widget _buildSamplingPlotsField() {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Sampling Plots Count",
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: cTextPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                _samplingPlots.toString(),
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 18,
                  color: cLimeAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("15", style: GoogleFonts.inter(fontSize: 11, color: cTextSecondary.withValues(alpha: 0.5))),
              Text("40", style: GoogleFonts.inter(fontSize: 11, color: cTextSecondary.withValues(alpha: 0.5))),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: cLimeAccent,
              inactiveTrackColor: cCardBg,
              thumbColor: cLimeAccent,
              overlayColor: cLimeAccent.withValues(alpha: 0.2),
            ),
            child: Slider(
              value: _samplingPlots.toDouble(),
              min: 15,
              max: 40,
              divisions: 25,
              onChanged: (value) => setState(() => _samplingPlots = value.toInt()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerificationSourceDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: cCardBg.withValues(alpha: 0.5),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: DropdownButton<String>(
        value: _verificationSource,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: cCardBg,
        icon: Icon(Icons.arrow_drop_down, color: cLimeAccent),
        items: _verificationSources
            .map((source) => DropdownMenuItem(
                  value: source,
                  child: Text(
                    source,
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
            setState(() => _verificationSource = value);
          }
        },
      ),
    );
  }

  Widget _buildSubmitButton() {
    return GestureDetector(
      onTap: _submitData,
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
            Icon(Icons.science, color: cDarkBg, size: 24),
            const SizedBox(width: 12),
            Text(
              "Submit Carbon Data",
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
