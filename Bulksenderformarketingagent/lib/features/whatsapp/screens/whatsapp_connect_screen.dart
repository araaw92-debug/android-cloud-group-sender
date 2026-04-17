import 'package:autoreply/features/subscription/services/subscription_service.dart';
import 'package:autoreply/features/whatsapp/services/whatsapp_api_service.dart';
import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

class WhatsappConnectScreen extends StatefulWidget {
  const WhatsappConnectScreen({super.key});

  @override
  State<WhatsappConnectScreen> createState() => _WhatsappConnectScreenState();
}

class _WhatsappConnectScreenState extends State<WhatsappConnectScreen>
    with TickerProviderStateMixin {
  final _phoneCtrl = TextEditingController();
  final _api = WhatsappApiService();
  final SubscriptionService _subscriptionService = SubscriptionService.instance;
  bool _isLoading = false;
  bool _isManagingSession = false;
  bool _isCheckingStatus = false;
  WhatsappPairingSession? _pairingSession;
  ActiveWhatsappInstance? _linkedInstance;
  Timer? _statusTimer;
  int _statusPollCount = 0;

  late AnimationController _pulseCtrl;
  late AnimationController _slideCtrl;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );

    _slideCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _slideCtrl.forward();
    });
    _loadLinkedInstance();
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _slideCtrl.dispose();
    _statusTimer?.cancel();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadLinkedInstance() async {
    try {
      final linked = await _api.getSavedOrActiveInstance();
      if (!mounted) return;
      setState(() {
        _linkedInstance = linked;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _linkedInstance = null;
      });
    }
  }

  void _getPairingCode() async {
    final phone = _phoneCtrl.text.trim();
    if (phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Enter your WhatsApp number'),
          backgroundColor: Colors.red.shade400,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _pairingSession = null;
      _isCheckingStatus = false;
    });

    try {
      final session = await _api.requestPairingCode(phone);
      if (mounted) {
        setState(() {
          _isLoading = false;
          _pairingSession = session;
          _isCheckingStatus = true;
        });
        _startStatusPolling();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to get code: $e'), backgroundColor: Colors.red.shade400),
        );
      }
    }
  }

  void _startStatusPolling() {
    _statusTimer?.cancel();
    _statusPollCount = 0;
    _statusTimer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      final session = _pairingSession;
      if (!mounted || session == null) {
        timer.cancel();
        return;
      }

      _statusPollCount++;
      final status = await _api.getConnectionStatus(session.instanceId);
      if (!mounted) return;

      if (status.connected) {
        timer.cancel();
        setState(() {
          _isCheckingStatus = false;
        });
        await _api.saveLinkedInstance(
          instanceId: session.instanceId,
          linkedNumber: status.wid ?? session.phone,
          linkedName: status.name,
        );
        await _subscriptionService.updateWhatsappSession(
          sessionId: session.instanceId,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('WhatsApp connected${status.name != null ? ': ${status.name}' : ''}'),
            backgroundColor: const Color(0xFF25D366),
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context, true);
        return;
      }

      if (_statusPollCount >= 20) {
        timer.cancel();
        setState(() {
          _isCheckingStatus = false;
        });
      }
    });
  }

  void _copyCode() {
    if (_pairingSession != null && _pairingSession!.pairCode.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: _pairingSession!.pairCode));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white, size: 18),
              SizedBox(width: 8),
              Text('Code copied!'),
            ],
          ),
          backgroundColor: const Color(0xFF25D366),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  Future<void> _logoutSession() async {
    final instanceId = _linkedInstance?.instanceId ?? '';
    if (instanceId.isEmpty) return;

    setState(() => _isManagingSession = true);
    try {
      await _api.logoutInstance(instanceId);
      await _subscriptionService.clearWhatsappSession();
      _statusTimer?.cancel();
      if (!mounted) return;
      setState(() {
        _linkedInstance = null;
        _pairingSession = null;
        _isCheckingStatus = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('WhatsApp logged out and local session cleared')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isManagingSession = false);
      }
    }
  }

  Future<void> _reconnectSession() async {
    final instanceId = _linkedInstance?.instanceId ?? '';
    if (instanceId.isEmpty) return;

    setState(() => _isManagingSession = true);
    try {
      await _api.reconnectInstance(instanceId);
      await Future<void>.delayed(const Duration(seconds: 2));
      await _loadLinkedInstance();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reconnect request sent to server')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Reconnect failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isManagingSession = false);
      }
    }
  }

  Future<void> _resetSession() async {
    final instanceId = _linkedInstance?.instanceId ?? '';
    if (instanceId.isEmpty) return;

    setState(() {
      _isManagingSession = true;
      _pairingSession = null;
      _isCheckingStatus = false;
    });

    try {
      await _api.resetInstanceAndRequestPairing(instanceId);
      await _subscriptionService.clearWhatsappSession();
      await _loadLinkedInstance();
      if (!mounted) return;
      setState(() {
        _linkedInstance = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Server session cleared. Generate a new pairing code to relogin.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Reset failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isManagingSession = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final qrImage = _pairingSession?.qrCode;
    final hasPairCode = (_pairingSession?.pairCode ?? '').isNotEmpty;
    final hasQrImage = qrImage != null && qrImage.startsWith('data:image');

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF075E54),
              Color(0xFF128C7E),
              Color(0xFF25D366),
            ],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── Custom App Bar ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white, size: 20),
                    ),
                    const Expanded(
                      child: Text(
                        'Connect WhatsApp',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // Balance
                  ],
                ),
              ),

              // ── Content ──
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(parent: _slideCtrl, curve: Curves.easeOutCubic)),
                    child: FadeTransition(
                      opacity: _slideCtrl,
                      child: Column(
                        children: [
                          const SizedBox(height: 20),

                          // ── WhatsApp Icon with Pulse ──
                          AnimatedBuilder(
                            animation: _pulseAnim,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _pulseAnim.value,
                                child: child,
                              );
                            },
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withValues(alpha: 0.15),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.3),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF25D366).withValues(alpha: 0.3),
                                    blurRadius: 30,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: const Icon(Icons.chat_rounded, color: Colors.white, size: 48),
                            ),
                          ),


                          const SizedBox(height: 28),

                          if (_linkedInstance != null) ...[
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.18),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Current Session',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    _linkedInstance?.linkedNumber?.isNotEmpty == true
                                        ? _linkedInstance!.linkedNumber!
                                        : _linkedInstance!.instanceId,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  if ((_linkedInstance?.linkedName ?? '').isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        _linkedInstance!.linkedName!,
                                        style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.8),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 14),
                                  Wrap(
                                    spacing: 10,
                                    runSpacing: 10,
                                    children: [
                                      _sessionActionButton(
                                        label: 'Reconnect',
                                        icon: Icons.refresh_rounded,
                                        color: const Color(0xFF25D366),
                                        onTap: _isManagingSession ? null : _reconnectSession,
                                      ),
                                      _sessionActionButton(
                                        label: 'Logout',
                                        icon: Icons.logout_rounded,
                                        color: Colors.orange,
                                        onTap: _isManagingSession ? null : _logoutSession,
                                      ),
                                      _sessionActionButton(
                                        label: 'Reset Session',
                                        icon: Icons.delete_sweep_rounded,
                                        color: Colors.redAccent,
                                        onTap: _isManagingSession ? null : _resetSession,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                          ],

                          // ── Glass Card ──
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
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
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Icon(Icons.phone_android_rounded, color: Colors.white, size: 20),
                                    ),
                                    const SizedBox(width: 12),
                                    const Text(
                                      'Enter Phone Number',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Padding(
                                  padding: const EdgeInsets.only(left: 48),
                                  child: Text(
                                    'Your WhatsApp registered number with country code',
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.6),
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 18),

                                // Phone Input
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                                  ),
                                  child: TextField(
                                    controller: _phoneCtrl,
                                    keyboardType: TextInputType.phone,
                                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 1),
                                    cursorColor: Colors.white,
                                    decoration: InputDecoration(
                                      hintText: '+91 98765 43210',
                                      hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3), fontSize: 15),
                                      prefixIcon: Icon(Icons.dialpad_rounded, color: Colors.white.withValues(alpha: 0.5), size: 20),
                                      border: InputBorder.none,
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 18),

                                // Submit Button
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed: (_isLoading || _isManagingSession)
                                        ? null
                                        : _getPairingCode,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: const Color(0xFF075E54),
                                      disabledBackgroundColor: Colors.white.withValues(alpha: 0.5),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                      elevation: 0,
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(
                                            height: 22, width: 22,
                                            child: CircularProgressIndicator(
                                              color: Color(0xFF075E54),
                                              strokeWidth: 2.5,
                                            ),
                                          )
                                        : const Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.link_rounded, size: 20),
                                              SizedBox(width: 8),
                                              Text(
                                                'GET PAIRING CODE',
                                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 0.5),
                                              ),
                                            ],
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ── Pairing Code Result ──
                          if (_pairingSession != null) ...[
                            const SizedBox(height: 24),
                            TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeOutBack,
                              builder: (context, value, child) {
                                return Transform.scale(
                                  scale: value,
                                  child: Opacity(opacity: value.clamp(0.0, 1.0), child: child),
                                );
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 24),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.15),
                                      blurRadius: 25,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    if (_isCheckingStatus) ...[
                                      const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          color: Color(0xFF25D366),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      const Text(
                                        'Waiting for WhatsApp confirmation...',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF128C7E),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                    ],
                                    Container(
                                      width: 50, height: 50,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF25D366).withValues(alpha: 0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.check_circle_rounded, color: Color(0xFF25D366), size: 30),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      hasPairCode ? 'Your Pairing Code' : 'Scan QR to Connect',
                                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF555A6E)),
                                    ),
                                    const SizedBox(height: 14),

                                    if (hasPairCode)
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [Color(0xFF075E54), Color(0xFF128C7E)],
                                          ),
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Text(
                                          _pairingSession!.pairCode,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 28,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 6,
                                            fontFamily: 'monospace',
                                          ),
                                        ),
                                      ),
                                    if (!hasPairCode && hasQrImage)
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(14),
                                        child: Image.memory(
                                          base64Decode(qrImage.split(',').last),
                                          width: 220,
                                          height: 220,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    if (!hasPairCode && !hasQrImage)
                                      const Text(
                                        'Pair code not available yet. Please try again in a few seconds.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Color(0xFF555A6E),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                    const SizedBox(height: 16),
                                    Text(
                                      'Instance ID: ${_pairingSession!.instanceId}',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF555A6E),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    if (hasPairCode)
                                      TextButton.icon(
                                        onPressed: _copyCode,
                                        icon: const Icon(Icons.copy_rounded, size: 16),
                                        label: const Text('Copy Code', style: TextStyle(fontWeight: FontWeight.w600)),
                                        style: TextButton.styleFrom(foregroundColor: const Color(0xFF128C7E)),
                                      ),

                                    const SizedBox(height: 16),
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0FAF6),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Column(
                                        children: [
                                          _StepRow(number: '1', text: 'Open WhatsApp on your phone'),
                                          const SizedBox(height: 10),
                                          _StepRow(number: '2', text: 'Go to Linked Devices'),
                                          const SizedBox(height: 10),
                                          _StepRow(number: '3', text: hasPairCode ? 'Tap "Link with Phone Number"' : 'Tap "Link a device"'),
                                          const SizedBox(height: 10),
                                          _StepRow(number: '4', text: hasPairCode ? 'Enter the code above' : 'Scan the QR code above'),
                                        ],
                                      ),
                                    ),
                                    if (!_isCheckingStatus) ...[
                                      const SizedBox(height: 12),
                                      TextButton.icon(
                                        onPressed: _pairingSession == null ? null : _startStatusPolling,
                                        icon: const Icon(Icons.refresh_rounded, size: 18),
                                        label: const Text('Check Connection'),
                                        style: TextButton.styleFrom(
                                          foregroundColor: const Color(0xFF128C7E),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],

                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _sessionActionButton({
  required String label,
  required IconData icon,
  required Color color,
  required VoidCallback? onTap,
}) {
  return SizedBox(
    height: 40,
    child: ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}

class _StepRow extends StatelessWidget {
  final String number;
  final String text;
  const _StepRow({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24, height: 24,
          decoration: const BoxDecoration(
            color: Color(0xFF25D366),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(number, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(text, style: const TextStyle(fontSize: 13, color: Color(0xFF2C3E50), fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}
