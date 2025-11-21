import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CreateProjectScreen extends StatefulWidget {
  const CreateProjectScreen({super.key});

  @override
  State<CreateProjectScreen> createState() => _CreateProjectScreenState();
}

class _CreateProjectScreenState extends State<CreateProjectScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late PageController _pageController;

  int _currentStep = 0;
  final int _totalSteps = 3;

  // Step 1: Basic Information
  final TextEditingController _projectNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String _ecosystemType = '';
  String _projectCategory = 'New Plantation';
  DateTime _startDate = DateTime.now();

  // Step 2: Location
  double _projectArea = 0.0;
  String _climateZone = 'Tropical_coastal';

  // Step 3: Plantation Details
  int _numberOfSaplings = 0;
  final List<String> _selectedSpecies = [];
  double _expectedSurvivalRate = 80.0;
  String _soilType = 'Saline_clay';
  String _hydrologyStatus = 'Tidal';

  // --- PALETTE: DARK GLASSMORPHIC EDITION ---
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cSuccessGreen = const Color(0xFFC8FF3D); // Reusing Lime for success

  final List<String> _speciesList = [
    "Rhizophora mucronata",
    "Rhizophora apiculata",
    "Avicennia marina",
    "Avicennia officinalis",
    "Bruguiera gymnorrhiza",
    "Excoecaria agallocha",
    "Heritiera fomes",
  ];

  final List<String> _climateZones = [
    'Arid_coastal',
    'Tropical_humid',
    'Tropical_coastal',
    'Tropical_deltaic',
    'Tropical_estuarine',
    'Tropical_lagoon',
    'Tropical_marine',
  ];

  final List<String> _soilTypes = [
    'Saline_clay',
    'Organic_clay',
    'Sandy_loam',
    'Laterite_clay',
    'Alluvial_clay',
    'Clayey_silt',
    'Silty_sand',
    'Sandy_clay',
    'Laterite_sand',
    'Coral_sand',
  ];

  final List<String> _hydrologyStatuses = [
    'Tidal',
    'Estuarine',
    'Shallow_marine',
    'Brackish',
    'Deltaic',
    'Creek_tidal',
    'Lagoon',
    'Bay_tidal',
    'Marine_shallow',
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..forward();

    _pageController = PageController();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pageController.dispose();
    _projectNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep == 0) {
      if (_projectNameController.text.isEmpty || _ecosystemType.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please fill all required fields', style: GoogleFonts.inter(color: Colors.black)),
            backgroundColor: cLimeAccent,
          ),
        );
        return;
      }
    }

    if (_currentStep == 1) {
      if (_projectArea == 0.0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please enter project area', style: GoogleFonts.inter(color: Colors.black)),
            backgroundColor: cLimeAccent,
          ),
        );
        return;
      }
    }

    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _createProject();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _createProject() {
    if (_numberOfSaplings == 0 || _selectedSpecies.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please complete all plantation details', style: GoogleFonts.inter(color: Colors.black)),
          backgroundColor: cLimeAccent,
        ),
      );
      return;
    }

    // TODO: Implement project creation API call
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Project "${_projectNameController.text}" created successfully! 🌿', style: GoogleFonts.inter(color: Colors.black)),
        backgroundColor: cLimeAccent,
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
                _buildHeader(),
                _buildProgressIndicator(),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildStep1BasicInfo(),
                      _buildStep2Location(),
                      _buildStep3PlantationDetails(),
                    ],
                  ),
                ),
                _buildNavigationButtons(),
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
      decoration: BoxDecoration(
        color: cDarkBg.withValues(alpha: 0.9),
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
              child: Icon(Icons.close, color: cTextPrimary, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Create New Project",
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Step ${_currentStep + 1} of $_totalSteps",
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

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: List.generate(_totalSteps, (index) {
          final isCompleted = index < _currentStep;
          final isCurrent = index == _currentStep;
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: index < _totalSteps - 1 ? 8 : 0),
              height: 4,
              decoration: BoxDecoration(
                color: isCompleted || isCurrent ? cLimeAccent : cCardBg,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildStep1BasicInfo() {
    return FadeTransition(
      opacity: _fadeController,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Basic Information",
              style: GoogleFonts.outfit(
                fontSize: 24,
                color: cTextPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 24),

            // Project Name
            _buildTextField(
              controller: _projectNameController,
              label: "Project Name",
              hint: "e.g., Mangrove Restoration Zone A",
              maxLength: 50,
            ),

            const SizedBox(height: 24),

            // Ecosystem Type
            Text(
              "Ecosystem Type",
              style: GoogleFonts.inter(
                fontSize: 14,
                color: cTextSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildEcosystemCard("Mangrove", Icons.nature),
                const SizedBox(width: 12),
                _buildEcosystemCard("Seagrass", Icons.waves),
                const SizedBox(width: 12),
                _buildEcosystemCard("Salt Marsh", Icons.grass),
              ],
            ),

            const SizedBox(height: 24),

            // Project Category
            _buildDropdown(
              label: "Project Category",
              value: _projectCategory,
              items: const ['New Plantation', 'Restoration', 'Protection'],
              onChanged: (value) => setState(() => _projectCategory = value!),
            ),

            const SizedBox(height: 24),

            // Description
            _buildTextField(
              controller: _descriptionController,
              label: "Description",
              hint: "Brief description of the project...",
              maxLines: 4,
              maxLength: 200,
            ),

            const SizedBox(height: 24),

            // Start Date
            _buildDatePicker(),
          ],
        ),
      ),
    );
  }

  Widget _buildStep2Location() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Location Details",
            style: GoogleFonts.outfit(
              fontSize: 24,
              color: cTextPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),

          // Map Placeholder
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: cCardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map, size: 48, color: cLimeAccent.withValues(alpha: 0.5)),
                const SizedBox(height: 12),
                Text(
                  "Tap to draw project boundary",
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

          // Project Area
          Text(
            "Project Area (hectares)",
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cCardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "0.0",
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
              onChanged: (value) {
                setState(() => _projectArea = double.tryParse(value) ?? 0.0);
              },
            ),
          ),

          const SizedBox(height: 24),

          // Climate Zone
          _buildDropdown(
            label: "Climate Zone",
            value: _climateZone,
            items: _climateZones,
            onChanged: (value) => setState(() => _climateZone = value!),
          ),
        ],
      ),
    );
  }

  Widget _buildStep3PlantationDetails() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Plantation Details",
            style: GoogleFonts.outfit(
              fontSize: 24,
              color: cTextPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),

          // Number of Saplings
          Text(
            "Number of Saplings",
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildCounterButton(Icons.remove, () {
                if (_numberOfSaplings > 0) {
                  setState(() => _numberOfSaplings -= 10);
                }
              }),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: cCardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                  ),
                  child: Text(
                    _numberOfSaplings.toString(),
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
                setState(() => _numberOfSaplings += 10);
              }),
            ],
          ),

          const SizedBox(height: 24),

          // Species Selection
          Text(
            "Species to Plant",
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextSecondary,
              fontWeight: FontWeight.w600,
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
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? cLimeAccent : cCardBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.1)),
                  ),
                  child: Text(
                    species,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: isSelected ? Colors.black : cTextSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 24),

          // Expected Survival Rate
          Text(
            "Expected Survival Rate: ${_expectedSurvivalRate.toInt()}%",
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: cLimeAccent,
              inactiveTrackColor: cCardBg,
              thumbColor: cLimeAccent,
              overlayColor: cLimeAccent.withValues(alpha: 0.2),
              trackHeight: 6,
            ),
            child: Slider(
              value: _expectedSurvivalRate,
              min: 50,
              max: 95,
              divisions: 45,
              onChanged: (value) => setState(() => _expectedSurvivalRate = value),
            ),
          ),

          const SizedBox(height: 24),

          // Soil Type
          _buildDropdown(
            label: "Soil Type",
            value: _soilType,
            items: _soilTypes,
            onChanged: (value) => setState(() => _soilType = value!),
          ),

          const SizedBox(height: 24),

          // Hydrology Status
          _buildDropdown(
            label: "Hydrology Status",
            value: _hydrologyStatus,
            items: _hydrologyStatuses,
            onChanged: (value) => setState(() => _hydrologyStatus = value!),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cDarkBg.withValues(alpha: 0.9),
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: GestureDetector(
                onTap: _previousStep,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: cCardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                  ),
                  child: Text(
                    "Back",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: cTextSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 12),
          Expanded(
            flex: _currentStep == 0 ? 1 : 1,
            child: GestureDetector(
              onTap: _nextStep,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [cLimeAccent, const Color(0xFFA2D61E)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  _currentStep < _totalSteps - 1 ? "Next" : "Create Project",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    int? maxLength,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: cTextSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cCardBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            maxLength: maxLength,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hint,
              hintStyle: GoogleFonts.inter(
                fontSize: 14,
                color: cTextSecondary.withValues(alpha: 0.3),
              ),
              isDense: true,
              contentPadding: EdgeInsets.zero,
              counterText: "",
            ),
            style: GoogleFonts.inter(
              fontSize: 14,
              color: cTextPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEcosystemCard(String title, IconData icon) {
    final isSelected = _ecosystemType == title;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _ecosystemType = title),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isSelected ? cLimeAccent : cCardBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? Colors.black : cTextSecondary, size: 28),
              const SizedBox(height: 8),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: isSelected ? Colors.black : cTextSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: cTextSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: cCardBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            icon: Icon(Icons.arrow_drop_down, color: cLimeAccent),
            dropdownColor: cCardBg,
            items: items.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(
                  item,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Start Date",
          style: GoogleFonts.inter(
            fontSize: 14,
            color: cTextSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: _startDate,
              firstDate: DateTime.now().subtract(const Duration(days: 365)),
              lastDate: DateTime.now().add(const Duration(days: 365)),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.dark(
                      primary: cLimeAccent,
                      onPrimary: Colors.black,
                      surface: cCardBg,
                      onSurface: cTextPrimary,
                    ),
                  ),
                  child: child!,
                );
              },
            );
            if (date != null) {
              setState(() => _startDate = date);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cCardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${_startDate.day}/${_startDate.month}/${_startDate.year}",
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 16,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(Icons.calendar_today, color: cLimeAccent, size: 20),
              ],
            ),
          ),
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
          color: cCardBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: cLimeAccent.withValues(alpha: 0.5)),
        ),
        child: Icon(icon, color: cLimeAccent, size: 24),
      ),
    );
  }
}
