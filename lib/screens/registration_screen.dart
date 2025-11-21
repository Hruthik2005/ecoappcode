import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'otp_verification_screen.dart';

class RegistrationScreen extends StatefulWidget {
  final String userType;
  final String? walletAddress;
  const RegistrationScreen({super.key, required this.userType, this.walletAddress});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;

  final _formKey = GlobalKey<FormState>();
  
  // Common Controllers
  final _fullNameController = TextEditingController();
  final _mobileController = TextEditingController();
  
  // NGO Specific
  final _ngoNameController = TextEditingController();
  final _designationController = TextEditingController();
  final _projectIdController = TextEditingController();
  final _districtController = TextEditingController();
  final _villageController = TextEditingController();
  final _emailController = TextEditingController();
  
  // Panchayat Specific
  final _blockController = TextEditingController();
  final _panchayatNameController = TextEditingController();
  final _wardNoController = TextEditingController();
  final _roleController = TextEditingController();
  
  // Community Specific
  final _groupNameController = TextEditingController();
  final _leaderNameController = TextEditingController();

  // File Upload
  File? _selectedFile;
  String? _selectedFileName;
  final ImagePicker _picker = ImagePicker();

  bool _isLoading = false;

  // Plant App Theme
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);
  final Color cError = const Color(0xFFFF5252);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _fullNameController.dispose();
    _mobileController.dispose();
    _ngoNameController.dispose();
    _designationController.dispose();
    _projectIdController.dispose();
    _districtController.dispose();
    _villageController.dispose();
    _emailController.dispose();
    _blockController.dispose();
    _panchayatNameController.dispose();
    _wardNoController.dispose();
    _roleController.dispose();
    _groupNameController.dispose();
    _leaderNameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _selectedFile = File(image.path);
          _selectedFileName = image.name;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking file: $e')),
      );
    }
  }

  void _submitRegistration() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() => _isLoading = false);
        // Navigate to OTP Verification
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OtpVerificationScreen(
              userType: widget.userType,
              mobileNumber: _mobileController.text,
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cDarkBg,
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?w=800',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: cDarkBg),
            ),
          ),

          // Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    cDarkBg.withValues(alpha: 0.3),
                    cDarkBg.withValues(alpha: 0.8),
                    cDarkBg,
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: FadeTransition(
                  opacity: _fadeController,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back Button
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: cCardBg.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.arrow_back, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Title
                      Text(
                        _getTitle(),
                        style: GoogleFonts.outfit(
                          fontSize: 32,
                          color: cTextPrimary,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Complete your profile to join the network.",
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: cTextSecondary,
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Form
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            if (widget.userType == 'ngo') _buildNgoFields(),
                            if (widget.userType == 'panchayat') _buildPanchayatFields(),
                            if (widget.userType == 'community') _buildCommunityFields(),
                            
                            const SizedBox(height: 16),
                            _buildTextField(
                              controller: _mobileController,
                              label: "Mobile Number",
                              icon: Icons.phone_android,
                              keyboardType: TextInputType.phone,
                              maxLength: 10,
                              validator: (value) {
                                if (value == null || value.isEmpty) return 'Required';
                                if (value.length != 10) return 'Must be 10 digits';
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Submit Button
                      GestureDetector(
                        onTap: _isLoading ? null : _submitRegistration,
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
                          child: _isLoading
                              ? Center(
                                  child: SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: cDarkBg,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Verify & Submit",
                                      style: GoogleFonts.outfit(
                                        fontSize: 16,
                                        color: cDarkBg,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Icon(Icons.arrow_forward,
                                        color: cDarkBg, size: 20),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getTitle() {
    switch (widget.userType) {
      case 'ngo': return "NGO Registration";
      case 'panchayat': return "Panchayat Representative Registration";
      case 'community': return "Community Group Registration";
      default: return "Registration";
    }
  }

  Widget _buildNgoFields() {
    return Column(
      children: [
        _buildTextField(
          controller: _ngoNameController,
          label: "NGO Name",
          icon: Icons.business,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _fullNameController,
          label: "Full Name",
          icon: Icons.person,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _designationController,
          label: "Designation",
          icon: Icons.badge,
          hint: "e.g. Field Worker, Project Lead",
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _projectIdController,
          label: "Project ID / Region",
          icon: Icons.map,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildTextField(controller: _districtController, label: "District", icon: Icons.location_city)),
            const SizedBox(width: 16),
            Expanded(child: _buildTextField(controller: _villageController, label: "Village", icon: Icons.holiday_village)),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _emailController,
          label: "Official Email (Optional)",
          icon: Icons.email,
          keyboardType: TextInputType.emailAddress,
          validator: (val) => null, // Optional
        ),
        const SizedBox(height: 24),
        _buildFileUpload(
          label: "NGO Registration Document",
          hint: "Upload certificate (JPEG/PDF)",
        ),
        const SizedBox(height: 24),
        Text(
          "Your wallet address will be linked to your NGO account.",
          style: GoogleFonts.inter(
            fontSize: 12,
            color: cTextSecondary.withValues(alpha: 0.7),
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildPanchayatFields() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildTextField(controller: _districtController, label: "District", icon: Icons.location_city)),
            const SizedBox(width: 16),
            Expanded(child: _buildTextField(controller: _blockController, label: "Block / Taluk", icon: Icons.grid_view)),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _panchayatNameController,
          label: "Panchayat Name",
          icon: Icons.account_balance,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _wardNoController,
          label: "Ward Number",
          icon: Icons.numbers,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _fullNameController,
          label: "Full Name",
          icon: Icons.person,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _roleController,
          label: "Role",
          icon: Icons.work,
          hint: "e.g. President, Secretary",
        ),
        const SizedBox(height: 24),
        _buildFileUpload(
          label: "Govt ID Upload",
          hint: "Aadhaar front/back or Govt ID",
        ),
        const SizedBox(height: 24),
        Text(
          "Your verified wallet represents your ward for validation tasks.",
          style: GoogleFonts.inter(
            fontSize: 12,
            color: cTextSecondary.withValues(alpha: 0.7),
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildCommunityFields() {
    return Column(
      children: [
        _buildTextField(
          controller: _fullNameController,
          label: "Full Name",
          icon: Icons.person,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _groupNameController,
          label: "Group Name",
          icon: Icons.groups,
          hint: "SHG / Fisherfolk Group",
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _villageController,
          label: "Village Name",
          icon: Icons.holiday_village,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _leaderNameController,
          label: "Group Leader Name (Optional)",
          icon: Icons.person_outline,
          validator: (val) => null,
        ),
        const SizedBox(height: 24),
        _buildFileUpload(
          label: "Proof (Optional)",
          hint: "Upload ID or Group Photo",
        ),
        const SizedBox(height: 24),
        Text(
          "Your wallet will be used for community-level reporting.",
          style: GoogleFonts.inter(
            fontSize: 12,
            color: cTextSecondary.withValues(alpha: 0.7),
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildFileUpload({required String label, required String hint}) {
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
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
            color: cCardBg.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _selectedFile != null ? cLimeAccent : Colors.white.withValues(alpha: 0.1),
              width: 1,
              style: BorderStyle.solid,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _pickImage,
              borderRadius: BorderRadius.circular(14),
              child: _selectedFile != null
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.file(
                            _selectedFile!,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check_circle, color: cLimeAccent, size: 32),
                            const SizedBox(height: 8),
                            Text(
                              _selectedFileName ?? "File Selected",
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "Tap to change",
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.cloud_upload_outlined, color: cLimeAccent, size: 32),
                        const SizedBox(height: 8),
                        Text(
                          hint,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: cTextSecondary.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? hint,
    TextInputType? keyboardType,
    int? maxLength,
    String? Function(String?)? validator,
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
          decoration: BoxDecoration(
            color: cCardBg.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLength: maxLength,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: cTextPrimary,
            ),
            validator: validator ?? (value) {
              if (value == null || value.isEmpty) {
                return 'This field is required';
              }
              return null;
            },
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: cTextSecondary),
              hintText: hint,
              counterText: "", // Hide counter
              hintStyle: GoogleFonts.inter(color: cTextSecondary.withValues(alpha: 0.5)),
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              errorStyle: GoogleFonts.inter(
                color: cError,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
