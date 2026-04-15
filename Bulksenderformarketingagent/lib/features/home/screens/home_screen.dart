import 'package:autoreply/core/models/card_data.dart';
import 'package:autoreply/features/templates/screens/template_library_screen.dart';
import 'package:autoreply/features/contacts/screens/contact_groups_screen.dart';
import 'package:autoreply/features/whatsapp/screens/whatsapp_connect_screen.dart';
import 'package:autoreply/features/whatsapp/services/whatsapp_api_service.dart';
import 'package:autoreply/features/campaigns/screens/campaign_wizard_screen.dart';
import 'package:autoreply/features/auth/google_auth/services/google_auth_service.dart';
import 'package:autoreply/features/auth/google_auth/screens/google_sign_in_screen.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
// HOME SCREEN with Drawer Toggle
// ─────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final WhatsappApiService _whatsappApiService = WhatsappApiService();
  final GoogleAuthService _authService = GoogleAuthService();
  late AnimationController _cardAnimController;
  late AnimationController _fabController;
  late AnimationController _drawerIconController;
  bool _isLoadingLinkedAccount = true;
  ActiveWhatsappInstance? _activeInstance;
  Map<String, String> _userInfo = {};

  @override
  void initState() {
    super.initState();
    _cardAnimController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _fabController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _drawerIconController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 350));
    // Start animations after build
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _cardAnimController.forward();
        _fabController.forward();
      }
    });
    _loadLinkedWhatsapp();
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    final info = await _authService.getUserInfo();
    setState(() {
      _userInfo = info;
    });
  }

  Future<void> _handleSignOut() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _authService.signOut();
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const GoogleSignInScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  void dispose() {
    _cardAnimController.dispose();
    _fabController.dispose();
    _drawerIconController.dispose();
    super.dispose();
  }

  Future<void> _loadLinkedWhatsapp() async {
    setState(() {
      _isLoadingLinkedAccount = true;
    });

    try {
      final activeInstance = await _whatsappApiService.getSavedOrActiveInstance();
      if (!mounted) return;
      setState(() {
        _activeInstance = activeInstance;
        _isLoadingLinkedAccount = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _activeInstance = null;
        _isLoadingLinkedAccount = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const AppDrawer(),
      onDrawerChanged: (isOpen) {
        if (isOpen) {
          _drawerIconController.forward();
        } else {
          _drawerIconController.reverse();
        }
      },
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF4A90D9),
                  Color(0xFF357ABD),
                  Color(0xFFEEF2F7),
                  Color(0xFFF5F7FA),
                ],
                stops: [0.0, 0.3, 0.3, 1.0],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                const SizedBox(height: 8),
                Expanded(child: _buildCardsSection()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          DrawerToggleButton(
            controller: _drawerIconController,
            onTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
          ),
          const Spacer(),
          const Text(
            'BulkSender',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Colors.white),
              onPressed: () {},
            ),
          ),
          const SizedBox(width: 8),
          // User Profile Menu
          PopupMenuButton<String>(
            offset: const Offset(0, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFF).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(8),
              child: _userInfo['photo']?.isNotEmpty == true
                  ? CircleAvatar(
                      radius: 16,
                      backgroundImage: NetworkImage(_userInfo['photo']!),
                    )
                  : const Icon(Icons.account_circle, color: Colors.white, size: 32),
            ),
            itemBuilder: (context) => [
              PopupMenuItem(
                enabled: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _userInfo['name'] ?? 'User',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      _userInfo['email'] ?? '',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person_outline),
                    SizedBox(width: 12),
                    Text('Profile'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings_outlined),
                    SizedBox(width: 12),
                    Text('Settings'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'signout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 12),
                    Text('Sign Out', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
            onSelected: (value) async {
              if (value == 'signout') {
                await _handleSignOut();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCardsSection() {
    final linkedSubtitle = _isLoadingLinkedAccount
        ? 'Checking linked WhatsApp...'
        : _activeInstance != null
            ? (_activeInstance!.linkedNumber?.isNotEmpty ?? false)
                ? 'Linked: ${_activeInstance!.linkedNumber}'
                : 'Linked successfully'
            : 'Link your WhatsApp account';
    final linkedTitle = _activeInstance != null ? 'WhatsApp Linked' : 'Connect WhatsApp';

    final connectWhatsApp = CardData(
      title: linkedTitle,
      subtitle: linkedSubtitle,
      icon: Icons.chat_rounded,
      gradientColors: [const Color(0xFF25D366), const Color(0xFF128C7E)],
      iconBgColor: const Color(0xFF25D366),
      delay: 0,
    );

    final gridCards = [
      CardData(
        title: 'Contact List',
        subtitle: 'Manage contacts',
        icon: Icons.contacts_rounded,
        gradientColors: [const Color(0xFF4285F4), const Color(0xFF1A73E8)],
        iconBgColor: const Color(0xFF4285F4),
        delay: 100,
      ),
      CardData(
        title: 'Templates',
        subtitle: 'Message templates',
        icon: Icons.description_rounded,
        gradientColors: [const Color(0xFFFF9800), const Color(0xFFE65100)],
        iconBgColor: const Color(0xFFFF9800),
        delay: 200,
      ),
      CardData(
        title: 'Send Message',
        subtitle: 'Bulk sender',
        icon: Icons.send_rounded,
        gradientColors: [const Color(0xFF2196F3), const Color(0xFF0D47A1)],
        iconBgColor: const Color(0xFF2196F3),
        delay: 300,
      ),
      CardData(
        title: 'Settings',
        subtitle: 'App settings',
        icon: Icons.settings_rounded,
        gradientColors: [const Color(0xFF9C27B0), const Color(0xFF6A1B9A)],
        iconBgColor: const Color(0xFF9C27B0),
        delay: 400,
      ),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF5F7FA),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28), topRight: Radius.circular(28)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(28), topRight: Radius.circular(28)),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
          child: Column(
            children: [
              AnimatedCardWrapper(
                controller: _cardAnimController,
                delay: connectWhatsApp.delay,
                child: FeatureCardWidget(
                  data: connectWhatsApp,
                  onTap: () async {
                    final connected = await Navigator.push<bool>(
                      context,
                      MaterialPageRoute(builder: (context) => const WhatsappConnectScreen()),
                    );

                    await _loadLinkedWhatsapp();

                    if (connected == true && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            _activeInstance?.linkedNumber != null
                                ? 'WhatsApp connected: ${_activeInstance!.linkedNumber}'
                                : 'WhatsApp connected successfully',
                          ),
                          backgroundColor: Color(0xFF25D366),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: 4),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.95,
                ),
                itemCount: gridCards.length,
                itemBuilder: (context, index) {
                  return AnimatedCardWrapper(
                    controller: _cardAnimController,
                    delay: gridCards[index].delay,
                    child: GridFeatureCardWidget(
                      data: gridCards[index],
                      onTap: () {
                        if (index == 1) { // Templates
                           Navigator.push(context, MaterialPageRoute(builder: (context) => const TemplateLibraryScreen()));
                        } else if (index == 0) { // Contact List
                           Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactGroupsScreen()));
                        } else if (index == 2) { // Send Message
                           Navigator.push(context, MaterialPageRoute(builder: (context) => const CampaignWizardScreen()));
                        }
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DrawerToggleButton extends StatelessWidget {
  final AnimationController controller;
  final VoidCallback onTap;

  const DrawerToggleButton({super.key, required this.controller, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF).withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: AnimatedIcon(
          icon: AnimatedIcons.menu_close,
          progress: controller,
          color: Colors.white,
          size: 26,
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF4A90D9), Color(0xFF357ABD), Color(0xFF2C6BAE)]),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: const Color(0xFFFFFFFF).withValues(alpha: 0.6), width: 2),
                        boxShadow: [
                          BoxShadow(
                              color: const Color(0xFF000000).withValues(alpha: 0.15),
                              blurRadius: 12,
                              offset: const Offset(0, 4))
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 28,
                        backgroundColor: Color(0xFF6BAEE0),
                        child: Icon(Icons.person, color: Colors.white, size: 32),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('User Name',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600)),
                          Text('user@email.com',
                              style: TextStyle(
                                  color: const Color(0xFFFFFFFF).withValues(alpha: 0.7),
                                  fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              _DrawerMenuItem(icon: Icons.privacy_tip_rounded, title: 'Privacy Policy', onTap: () => Navigator.pop(context)),
              _DrawerMenuItem(icon: Icons.info_rounded, title: 'About Us', onTap: () => Navigator.pop(context)),
              _DrawerMenuItem(icon: Icons.mail_rounded, title: 'Contact Us', onTap: () => Navigator.pop(context)),
              _DrawerMenuItem(icon: Icons.share_rounded, title: 'Share App', onTap: () => Navigator.pop(context)),
              _DrawerMenuItem(icon: Icons.star_rounded, title: 'Rate Us', onTap: () => Navigator.pop(context)),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text('Version 1.0.0',
                    style: TextStyle(
                        color: const Color(0xFFFFFFFF).withValues(alpha: 0.5), fontSize: 12)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerMenuItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const _DrawerMenuItem({required this.icon, required this.title, required this.onTap});

  @override
  State<_DrawerMenuItem> createState() => _DrawerMenuItemState();
}

class _DrawerMenuItemState extends State<_DrawerMenuItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isHovered = true),
      onTapUp: (_) { setState(() => _isHovered = false); widget.onTap(); },
      onTapCancel: () => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: _isHovered ? const Color(0xFFFFFFFF).withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(widget.icon, color: const Color(0xFFFFFFFF).withValues(alpha: 0.85), size: 22),
            const SizedBox(width: 16),
            Text(widget.title,
                style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class AnimatedCardWrapper extends StatelessWidget {
  final AnimationController controller;
  final int delay;
  final Widget child;

  const AnimatedCardWrapper({super.key, required this.controller, required this.delay, required this.child});

  @override
  Widget build(BuildContext context) {
    final delayedAnimation = CurvedAnimation(
      parent: controller,
      curve: Interval(delay / 1000, (delay + 500) / 1000, curve: Curves.easeOutCubic),
    );

    return AnimatedBuilder(
      animation: delayedAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 40 * (1 - delayedAnimation.value)),
          child: Opacity(opacity: delayedAnimation.value, child: child),
        );
      },
      child: child,
    );
  }
}

class FeatureCardWidget extends StatefulWidget {
  final CardData data;
  final VoidCallback onTap;
  const FeatureCardWidget({super.key, required this.data, required this.onTap});

  @override
  State<FeatureCardWidget> createState() => _FeatureCardWidgetState();
}

class _FeatureCardWidgetState extends State<FeatureCardWidget> with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(vsync: this, duration: const Duration(milliseconds: 150), lowerBound: 0.0, upperBound: 0.04);
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleController,
      builder: (context, child) {
        return Transform.scale(scale: 1.0 - _scaleController.value, child: child);
      },
      child: GestureDetector(
        onTapDown: (_) { _scaleController.forward(); setState(() => _isPressed = true); },
        onTapUp: (_) { _scaleController.reverse(); setState(() => _isPressed = false); widget.onTap(); },
        onTapCancel: () { _scaleController.reverse(); setState(() => _isPressed = false); },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: _isPressed ? widget.data.gradientColors[0].withValues(alpha: 0.25) : const Color(0xFF000000).withValues(alpha: 0.06),
                  blurRadius: _isPressed ? 20 : 12,
                  offset: const Offset(0, 4),
                  spreadRadius: _isPressed ? 2 : 0)
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: widget.data.gradientColors),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: widget.data.gradientColors[0].withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: Icon(widget.data.icon, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.data.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Color(0xFF1A1D26), letterSpacing: 0.2)),
                      const SizedBox(height: 4),
                      Text(widget.data.subtitle, style: TextStyle(fontSize: 13, color: Colors.grey.shade500, fontWeight: FontWeight.w400)),
                    ],
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(color: widget.data.gradientColors[0].withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)),
                  child: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: widget.data.gradientColors[0]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GridFeatureCardWidget extends StatefulWidget {
  final CardData data;
  final VoidCallback onTap;
  const GridFeatureCardWidget({super.key, required this.data, required this.onTap});

  @override
  State<GridFeatureCardWidget> createState() => _GridFeatureCardWidgetState();
}

class _GridFeatureCardWidgetState extends State<GridFeatureCardWidget> with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(vsync: this, duration: const Duration(milliseconds: 150), lowerBound: 0.0, upperBound: 0.04);
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleController,
      builder: (context, child) {
        return Transform.scale(scale: 1.0 - _scaleController.value, child: child);
      },
      child: GestureDetector(
        onTapDown: (_) { _scaleController.forward(); setState(() => _isPressed = true); },
        onTapUp: (_) { _scaleController.reverse(); setState(() => _isPressed = false); widget.onTap(); },
        onTapCancel: () { _scaleController.reverse(); setState(() => _isPressed = false); },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: _isPressed ? widget.data.gradientColors[0].withValues(alpha: 0.25) : const Color(0xFF000000).withValues(alpha: 0.06),
                  blurRadius: _isPressed ? 16 : 10,
                  offset: const Offset(0, 4),
                  spreadRadius: _isPressed ? 1 : 0)
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: widget.data.gradientColors),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: widget.data.gradientColors[0].withValues(alpha: 0.25), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: Icon(widget.data.icon, color: Colors.white, size: 28),
                ),
                const Spacer(),
                Text(widget.data.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1D26), letterSpacing: 0.2)),
                const SizedBox(height: 4),
                Text(widget.data.subtitle, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontWeight: FontWeight.w400)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
