import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ecosync/screens/user_type_screen.dart';

class MetaMaskConnectionScreen extends StatefulWidget {
  const MetaMaskConnectionScreen({super.key});

  @override
  State<MetaMaskConnectionScreen> createState() => _MetaMaskConnectionScreenState();
}

class _MetaMaskConnectionScreenState extends State<MetaMaskConnectionScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  
  // Flow State
  bool _isConnected = false;
  bool _isSigning = false;
  String? _walletAddress;

  // Theme Colors
  final Color cDarkBg = const Color(0xFF0A0E0D);
  final Color cLimeAccent = const Color(0xFFC8FF3D);
  final Color cCardBg = const Color(0xFF1A1F1E);
  final Color cTextPrimary = const Color(0xFFFFFFFF);
  final Color cTextSecondary = const Color(0xFFB0B0B0);

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _handleWalletAction() async {
    if (!_isConnected) {
      // Step 1: Connect Wallet
      setState(() => _isConnected = true); // Show loading state if needed, but here we just toggle for demo
      
      // Simulate connection delay
      await Future.delayed(const Duration(seconds: 1));
      
      setState(() {
        _walletAddress = "0x71C...9A23";
      });
    } else {
      // Step 2: Sign Message (SIWE)
      setState(() => _isSigning = true);
      
      // Simulate Signature delay
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() => _isSigning = false);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UserTypeScreen(walletAddress: _walletAddress),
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
          // Background Gradient
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF050807),
                    const Color(0xFF0A0E0D),
                    const Color(0xFF121816),
                  ],
                ),
              ),
            ),
          ),

          // Animated Background Orbs
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFF6851B).withValues(alpha: 0.15), // MetaMask Orange
                    Colors.transparent,
                  ],
                  radius: 0.7,
                ),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  
                  // MetaMask Logo Container
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Pulse Effect
                      if (_isSigning)
                        AnimatedBuilder(
                          animation: _pulseController,
                          builder: (context, child) {
                            return Container(
                              width: 120 + (_pulseController.value * 30),
                              height: 120 + (_pulseController.value * 30),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: cLimeAccent.withValues(alpha: 0.1 * (1 - _pulseController.value)),
                              ),
                            );
                          },
                        ),
                      // Icon Container
                      Container(
                        width: 120,
                        height: 120,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: cCardBg.withValues(alpha: 0.8),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (_isConnected && !_isSigning) 
                                  ? cLimeAccent.withValues(alpha: 0.2) 
                                  : const Color(0xFFF6851B).withValues(alpha: 0.2),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: _isSigning 
                          ? Icon(Icons.fingerprint, size: 48, color: cLimeAccent)
                          : const Icon(
                              Icons.account_balance_wallet_outlined, 
                              size: 48, 
                              color: Color(0xFFF6851B),
                            ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 40),
                  
                  Text(
                    _isConnected ? "Sign to Verify" : "Connect your Wallet",
                    style: GoogleFonts.outfit(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: cTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _isConnected 
                        ? "Please sign the message in your wallet to prove ownership. No gas fee required."
                        : "To ensure a secure and unique identity, please connect your MetaMask wallet to continue.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: cTextSecondary,
                      height: 1.5,
                    ),
                  ),

                  if (_isConnected) ...[
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: cCardBg,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: cLimeAccent.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8, height: 8,
                            decoration: BoxDecoration(color: cLimeAccent, shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _walletAddress ?? "",
                            style: GoogleFonts.sourceCodePro(
                              color: cTextPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  
                  const Spacer(),
                  
                  // Action Button
                  GestureDetector(
                    onTap: _isSigning ? null : _handleWalletAction,
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: _isConnected 
                              ? [cLimeAccent, const Color(0xFFA2D61E)]
                              : [const Color(0xFFF6851B), const Color(0xFFE2761B)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: _isConnected 
                                ? cLimeAccent.withValues(alpha: 0.4)
                                : const Color(0xFFF6851B).withValues(alpha: 0.4),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: _isSigning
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
                                Icon(
                                  _isConnected ? Icons.fingerprint : Icons.link, 
                                  color: _isConnected ? cDarkBg : Colors.white
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  _isConnected ? "Request Signature" : "Connect MetaMask",
                                  style: GoogleFonts.outfit(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: _isConnected ? cDarkBg : Colors.white,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  if (!_isConnected)
                    Text(
                      "By connecting, you agree to our Terms of Service",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: cTextSecondary.withValues(alpha: 0.5),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
