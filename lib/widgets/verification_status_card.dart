import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/colors.dart';

class VerificationStatusCard extends StatefulWidget {
  final bool isVerified;
  final VoidCallback? onVerifyPressed;

  const VerificationStatusCard({
    Key? key,
    required this.isVerified,
    this.onVerifyPressed,
  }) : super(key: key);

  @override
  State<VerificationStatusCard> createState() => _VerificationStatusCardState();
}

class _VerificationStatusCardState extends State<VerificationStatusCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    if (!widget.isVerified) {
      _animationController.repeat(reverse: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isVerified ? 1.0 : _pulseAnimation.value,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: widget.isVerified
                    ? [
                        Colors.green.shade50,
                        Colors.green.shade100,
                      ]
                    : [
                        Colors.orange.shade50,
                        Colors.orange.shade100,
                      ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: widget.isVerified
                    ? Colors.green.shade300
                    : Colors.orange.shade300,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: (widget.isVerified ? Colors.green : Colors.orange)
                      .withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                // Status icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: widget.isVerified
                        ? Colors.green
                        : Colors.orange,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (widget.isVerified ? Colors.green : Colors.orange)
                            .withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    widget.isVerified
                        ? Icons.verified_user
                        : Icons.pending,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Status text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.isVerified
                            ? 'Account Verified'
                            : 'Verification Pending',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: widget.isVerified
                              ? Colors.green.shade700
                              : Colors.orange.shade700,
                        ),
                      ),
                      
                      const SizedBox(height: 4),
                      
                      Text(
                        widget.isVerified
                            ? 'Your documents have been verified successfully'
                            : 'Upload your Aadhaar and License to get verified',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: widget.isVerified
                              ? Colors.green.shade600
                              : Colors.orange.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Action button
                if (!widget.isVerified) ...[
                  const SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.orange,
                          Colors.orange.shade600,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: widget.onVerifyPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      child: Text(
                        'Verify Now',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
