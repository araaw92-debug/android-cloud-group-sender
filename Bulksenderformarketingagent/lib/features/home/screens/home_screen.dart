import 'package:autoreply/core/models/card_data.dart';
import 'package:autoreply/features/templates/screens/template_library_screen.dart';
import 'package:autoreply/features/contacts/screens/contact_groups_screen.dart';
import 'package:autoreply/features/whatsapp/screens/whatsapp_connect_screen.dart';
import 'package:autoreply/features/whatsapp/screens/group_message_screen.dart';
import 'package:autoreply/features/group_bulk_sender/screens/group_bulk_sender_screen.dart';
import 'package:autoreply/features/group_sender_status/screens/group_sender_status_screen.dart';
import 'dart:async';
import 'package:autoreply/features/autoreply/screens/autoreply_dashboard_screen.dart';
import 'package:autoreply/features/whatsapp/services/whatsapp_api_service.dart';
import 'package:autoreply/features/campaigns/screens/campaign_wizard_screen.dart';
import 'package:autoreply/features/campaign_status/screens/campaign_status_screen.dart';
import 'package:autoreply/features/auth/google_auth/services/google_auth_service.dart';
import 'package:autoreply/features/auth/google_auth/screens/google_sign_in_screen.dart';
import 'package:autoreply/features/subscription/models/app_user_subscription.dart';
import 'package:autoreply/features/subscription/screens/upgrade_plan_screen.dart';
import 'package:autoreply/features/subscription/screens/subscription_profile_screen.dart';
import 'package:autoreply/features/subscription/services/subscription_service.dart';
import 'package:autoreply/features/info/screens/app_info_screens.dart';
import 'dart:ui';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
// HOME SCREEN with Premium Dashboard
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
  final SubscriptionService _subscriptionService = SubscriptionService.instance;
  late AnimationController _cardAnimController;
  late AnimationController _fabController;
  late AnimationController _drawerIconController;
  late AnimationController _marqueeController;
  Timer? _premiumBannerHideTimer;
  bool _isLoadingLinkedAccount = true;
  bool _hidePremiumHeroBanner = false;
  ActiveWhatsappInstance? _activeInstance;
  Map<String, String> _userInfo = {};
  int _currentTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _cardAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _drawerIconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _marqueeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
    // Start animations after build
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _cardAnimController.forward();
        _fabController.forward();
      }
    });
    _subscriptionService.currentUserNotifier.addListener(
      _handleSubscriptionChanged,
    );
    _loadLinkedWhatsapp();
    _loadUserInfo();
    _syncPlanOnOpen();
  }

  Future<void> _syncPlanOnOpen() async {
    await _subscriptionService.syncPlanFromPanel();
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
    _subscriptionService.currentUserNotifier.removeListener(
      _handleSubscriptionChanged,
    );
    _premiumBannerHideTimer?.cancel();
    _cardAnimController.dispose();
    _fabController.dispose();
    _drawerIconController.dispose();
    _marqueeController.dispose();
    super.dispose();
  }

  void _handleSubscriptionChanged() {
    _schedulePremiumBannerVisibility(
      _subscriptionService.currentUserNotifier.value,
    );
  }

  void _schedulePremiumBannerVisibility(AppUserSubscription? subscription) {
    _premiumBannerHideTimer?.cancel();

    if (subscription == null || !subscription.isPremium) {
      if (_hidePremiumHeroBanner && mounted) {
        setState(() {
          _hidePremiumHeroBanner = false;
        });
      }
      return;
    }

    final activationTime = subscription.premiumActivatedAt;
    if (activationTime == null) {
      if (_hidePremiumHeroBanner && mounted) {
        setState(() {
          _hidePremiumHeroBanner = false;
        });
      }
      return;
    }

    final hideAt = activationTime.add(const Duration(minutes: 5));
    final remaining = hideAt.difference(DateTime.now());

    if (remaining <= Duration.zero) {
      if (!_hidePremiumHeroBanner && mounted) {
        setState(() {
          _hidePremiumHeroBanner = true;
        });
      }
      return;
    }

    if (_hidePremiumHeroBanner && mounted) {
      setState(() {
        _hidePremiumHeroBanner = false;
      });
    }

    _premiumBannerHideTimer = Timer(remaining, () {
      if (!mounted) {
        return;
      }
      setState(() {
        _hidePremiumHeroBanner = true;
      });
    });
  }

  Future<void> _loadLinkedWhatsapp() async {
    setState(() {
      _isLoadingLinkedAccount = true;
    });

    try {
      final activeInstance = await _whatsappApiService
          .getSavedOrActiveInstance();
      if (activeInstance != null && activeInstance.instanceId.isNotEmpty) {
        await _subscriptionService.updateWhatsappSession(
          sessionId: activeInstance.instanceId,
        );
      }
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
      drawer: AppDrawer(userInfo: _userInfo, onSignOut: _handleSignOut),
      onDrawerChanged: (isOpen) {
        if (isOpen) {
          _drawerIconController.forward();
        } else {
          _drawerIconController.reverse();
        }
      },
      body: Stack(
        children: [
          // Premium gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF667EEA),
                  Color(0xFF764BA2),
                  Color(0xFFF093FB),
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                const SizedBox(height: 6),
                Expanded(
                  child: _currentTabIndex == 0
                      ? ValueListenableBuilder<AppUserSubscription?>(
                          valueListenable:
                              _subscriptionService.currentUserNotifier,
                          builder: (context, subscription, _) {
                            return _buildDashboardContent(subscription);
                          },
                        )
                      : _currentTabIndex == 1
                      ? _buildCrmTab()
                      : _buildPremiumTab(),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              _buildNavItem(
                index: 0,
                icon: Icons.home_rounded,
                activeIcon: Icons.home_rounded,
                label: 'Home',
              ),
              _buildNavItem(
                index: 1,
                icon: Icons.people_outline_rounded,
                activeIcon: Icons.people_alt_rounded,
                label: 'CRM',
              ),
              _buildNavItem(
                index: 2,
                icon: Icons.workspace_premium_outlined,
                activeIcon: Icons.workspace_premium_rounded,
                label: 'Premium',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    final isActive = _currentTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (_currentTabIndex != index) {
            setState(() => _currentTabIndex = index);
          }
        },
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 6),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF667EEA).withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  isActive ? activeIcon : icon,
                  key: ValueKey(isActive),
                  size: 22,
                  color: isActive
                      ? const Color(0xFF667EEA)
                      : const Color(0xFF94A3B8),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  color: isActive
                      ? const Color(0xFF667EEA)
                      : const Color(0xFF94A3B8),
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 3),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: isActive ? 20 : 0,
                height: 3,
                decoration: BoxDecoration(
                  gradient: isActive
                      ? const LinearGradient(
                          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                        )
                      : null,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCrmTab() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFE8EEF5),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6366F1).withValues(alpha: 0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.people_alt_rounded,
                color: Colors.white,
                size: 34,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'CRM',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1D26),
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Customer relationship management\ncoming soon',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade500,
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumTab() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFE8EEF5),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7C3AED), Color(0xFFEC4899)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF7C3AED).withValues(alpha: 0.28),
                      blurRadius: 18,
                      offset: const Offset(0, 7),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Premium Plans',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1D26),
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Unlock full sending power and advanced automation by upgrading your plan.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const UpgradePlanScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.bolt_rounded),
                  label: const Text('Purchase Plan'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: const Color(0xFF7C3AED),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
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

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          DrawerToggleButton(
            controller: _drawerIconController,
            onTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
          ),
          const SizedBox(width: 10),
          // Marquee scrolling text
          Expanded(
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.2),
                  width: 0.5,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: _MarqueeWidget(
                  controller: _marqueeController,
                  text:
                      '🚀 ChatsFlow  •  Bulk Messaging  •  Smart Campaigns  •  WhatsApp Automation  •  ',
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Premium quick access
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.workspace_premium_rounded,
                color: Colors.white,
                size: 20,
              ),
              padding: EdgeInsets.zero,
              onPressed: () {
                if (_currentTabIndex != 3) {
                  setState(() => _currentTabIndex = 3);
                }
              },
            ),
          ),
          const SizedBox(width: 6),
          // User Profile Menu
          PopupMenuButton<String>(
            offset: const Offset(0, 45),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 8,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.25),
                  width: 0.5,
                ),
              ),
              child: _userInfo['photo']?.isNotEmpty == true
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        _userInfo['photo']!,
                        width: 38,
                        height: 38,
                        fit: BoxFit.cover,
                      ),
                    )
                  : const Icon(
                      Icons.account_circle,
                      color: Colors.white,
                      size: 24,
                    ),
            ),
            itemBuilder: (context) => [
              PopupMenuItem(
                enabled: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _userInfo['name'] ?? 'User',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      _userInfo['email'] ?? '',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person_outline, size: 18),
                    SizedBox(width: 10),
                    Text('Profile', style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings_outlined, size: 18),
                    SizedBox(width: 10),
                    Text('Settings', style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'signout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red, size: 18),
                    SizedBox(width: 10),
                    Text(
                      'Sign Out',
                      style: TextStyle(color: Colors.red, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
            onSelected: (value) async {
              if (value == 'profile') {
                if (!mounted) {
                  return;
                }
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SubscriptionProfileScreen(),
                  ),
                );
                return;
              }

              if (value == 'signout') {
                await _handleSignOut();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardContent(AppUserSubscription? subscription) {
    final linkedNumber = WhatsappApiService.formatLinkedNumber(
      _activeInstance?.linkedNumber,
    );
    final linkedSubtitle = _isLoadingLinkedAccount
        ? 'Checking linked WhatsApp...'
        : _activeInstance != null
        ? (linkedNumber?.isNotEmpty ?? false)
              ? 'Linked: $linkedNumber'
              : 'Linked successfully'
        : 'Link your WhatsApp account';
    final linkedTitle = _activeInstance != null
        ? 'WhatsApp Linked'
        : 'Connect WhatsApp';

    final connectWhatsApp = CardData(
      title: linkedTitle,
      subtitle: linkedSubtitle,
      icon: Icons.chat_rounded,
      gradientColors: [const Color(0xFF25D366), const Color(0xFF128C7E)],
      iconBgColor: const Color(0xFF25D366),
      delay: 0,
    );

    final autoReplyCard = CardData(
      title: 'AutoReply',
      subtitle: 'Reply template, welcome, keyword and menu automation',
      icon: Icons.auto_awesome_rounded,
      gradientColors: [const Color(0xFF43CEA2), const Color(0xFF185A9D)],
      iconBgColor: const Color(0xFF43CEA2),
      delay: 50,
    );

    // Section 1 - Messaging Tools
    final messagingCards = [
      CardData(
        title: 'Send Message',
        subtitle: 'Bulk sender',
        icon: Icons.send_rounded,
        gradientColors: [const Color(0xFF667EEA), const Color(0xFF764BA2)],
        iconBgColor: const Color(0xFF667EEA),
        delay: 100,
      ),
      CardData(
        title: 'Group Message',
        subtitle: 'Send to groups',
        icon: Icons.groups_rounded,
        gradientColors: [const Color(0xFF11998E), const Color(0xFF38EF7D)],
        iconBgColor: const Color(0xFF11998E),
        delay: 200,
      ),
      CardData(
        title: 'Group Sender',
        subtitle: 'Multi-group',
        icon: Icons.hub_rounded,
        gradientColors: [const Color(0xFFF093FB), const Color(0xFFF5576C)],
        iconBgColor: const Color(0xFFF093FB),
        delay: 300,
      ),
    ];

    // Section 2 - Management Tools
    final managementCards = [
      CardData(
        title: 'Contacts',
        subtitle: 'Manage list',
        icon: Icons.contacts_rounded,
        gradientColors: [const Color(0xFF4FACFE), const Color(0xFF00F2FE)],
        iconBgColor: const Color(0xFF4FACFE),
        delay: 400,
      ),
      CardData(
        title: 'Templates',
        subtitle: 'Message templates',
        icon: Icons.description_rounded,
        gradientColors: [const Color(0xFFFA709A), const Color(0xFFFEE140)],
        iconBgColor: const Color(0xFFFA709A),
        delay: 500,
      ),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(
          0xFFE8EEF5,
        ), // Slightly darker blue-grey to make white cards pop
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(0, 20, 0, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!_shouldHideSubscriptionBanner(subscription)) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildSubscriptionBanner(subscription),
                ),
                const SizedBox(height: 14),
              ],
              // WhatsApp Connect Card (full width)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AnimatedCardWrapper(
                  controller: _cardAnimController,
                  delay: connectWhatsApp.delay,
                  child: _WhatsAppConnectCard(
                    data: connectWhatsApp,
                    isLoading: _isLoadingLinkedAccount,
                    onTap: () async {
                      final connected = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const WhatsappConnectScreen(),
                        ),
                      );

                      await _loadLinkedWhatsapp();

                      if (connected == true && context.mounted) {
                        final linkedNumber =
                            WhatsappApiService.formatLinkedNumber(
                              _activeInstance?.linkedNumber,
                            );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              linkedNumber != null
                                  ? 'WhatsApp connected: $linkedNumber'
                                  : 'WhatsApp connected successfully',
                            ),
                            backgroundColor: const Color(0xFF25D366),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AnimatedCardWrapper(
                  controller: _cardAnimController,
                  delay: autoReplyCard.delay,
                  child: _WhatsAppConnectCard(
                    data: autoReplyCard,
                    isLoading: false,
                    subtitleMarqueeController: _marqueeController,
                    onTap: _openAutoReplyOrShowPremium,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              // Section 1: Messaging
              _buildSectionHeader('📨  Messaging', 'Send messages & campaigns'),
              const SizedBox(height: 10),
              _buildHorizontalCardRow(messagingCards, sectionIndex: 0),
              const SizedBox(height: 22),
              // Section 2: Management
              _buildSectionHeader(
                '⚙️  Management',
                'Contacts, templates & more',
              ),
              const SizedBox(height: 10),
              _buildHorizontalCardRow(managementCards, sectionIndex: 1),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1D26),
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalCardRow(
    List<CardData> cards, {
    required int sectionIndex,
  }) {
    return SizedBox(
      height: 128,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: cards.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: AnimatedCardWrapper(
              controller: _cardAnimController,
              delay: cards[index].delay,
              child: _CompactFeatureCard(
                data: cards[index],
                onTap: () => _handleCardTap(sectionIndex, index),
              ),
            ),
          );
        },
      ),
    );
  }

  void _openAutoReplyOrShowPremium() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AutoReplyDashboardScreen()),
    );
  }

  void _handleCardTap(int sectionIndex, int index) {
    if (sectionIndex == 0) {
      // Messaging section
      switch (index) {
        case 0: // Send Message
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CampaignWizardScreen(),
            ),
          );
          break;
        case 1: // Group Message
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const GroupMessageScreen()),
          );
          break;
        case 2: // Group Sender
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const GroupBulkSenderScreen(),
            ),
          );
          break;
      }
    } else if (sectionIndex == 1) {
      // Management section
      switch (index) {
        case 0: // Contacts
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ContactGroupsScreen(),
            ),
          );
          break;
        case 1: // Templates
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TemplateLibraryScreen(),
            ),
          );
          break;
      }
    }
  }

  Widget _buildSubscriptionBanner(AppUserSubscription? subscription) {
    final planLabel = subscription?.planLabel ?? 'Free';
    final isPremium = subscription?.isPremium ?? false;
    final messagesLeft =
        subscription?.freeMessagesLeft ?? AppUserSubscription.freeMessageLimit;
    final sessionCount = subscription?.sessionCount ?? 0;
    final trialOver = subscription?.trialOver ?? false;
    final trialEndsAt = subscription?.trialEndsAt;
    final trialStartedAt = subscription?.trialStartedAt;

    String trialText = '';
    if (!isPremium) {
      if (trialOver) {
        trialText = (subscription?.trialStatusMessage ?? '').isNotEmpty
            ? (subscription?.trialStatusMessage ?? '')
            : 'Your trial is over. Please upgrade to continue.';
      } else if (trialEndsAt != null) {
        final remaining = trialEndsAt.difference(DateTime.now());
        if (remaining.isNegative) {
          trialText = 'Your trial is over. Please upgrade to continue.';
        } else {
          final hours = remaining.inHours;
          final minutes = remaining.inMinutes % 60;
          trialText = '1-day trial active: ${hours}h ${minutes}m left';
        }
      } else {
        trialText = '1-day trial active';
      }
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isPremium
              ? const [Color(0xFF0F9D58), Color(0xFF34A853)]
              : const [Color(0xFF1D3557), Color(0xFF457B9D)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.workspace_premium_rounded, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$planLabel Plan',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  isPremium ? 'Unlimited' : '$messagesLeft left',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                onPressed: () async {
                  await _subscriptionService.syncPlanFromPanel();
                  if (!context.mounted) {
                    return;
                  }
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Syncing...')));
                },
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                tooltip: 'Sync plan',
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            isPremium
                ? 'Premium user visible in app. Group messaging and autoreply unlocked.'
                : 'Free user visible in app. 10 direct messages allowed, group send locked, up to 5 auto-reply flows/templates.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 12,
            ),
          ),
          if (!isPremium) ...[
            const SizedBox(height: 8),
            Text(
              trialText,
              style: TextStyle(
                color: trialOver
                    ? const Color(0xFFFFE082)
                    : const Color(0xFFC8FFD4),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (trialStartedAt != null || trialEndsAt != null) ...[
              const SizedBox(height: 4),
              Text(
                'Trial: ${_formatDateTime(trialStartedAt)} to ${_formatDateTime(trialEndsAt)}',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 11,
                ),
              ),
            ],
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const UpgradePlanScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.workspace_premium_rounded, size: 18),
                label: const Text('Become Pro User'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1D3557),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            'Email: ${subscription?.email ?? _userInfo['email'] ?? ''}',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'WhatsApp sessions: $sessionCount',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  bool _shouldHideSubscriptionBanner(AppUserSubscription? subscription) {
    if (!(subscription?.isPremium ?? false)) {
      return false;
    }
    return _hidePremiumHeroBanner;
  }

  String _formatDateTime(DateTime? value) {
    if (value == null) {
      return '-';
    }
    final local = value.toLocal();
    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    final year = local.year.toString();
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    return '$day/$month/$year $hour:$minute';
  }

  Widget _buildQuickStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF667EEA).withValues(alpha: 0.4),
            blurRadius: 18,
            offset: const Offset(0, 8),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.analytics_rounded,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: 8),
              const Text(
                'Quick Overview',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Today',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _buildStatItem('Messages', '0', Icons.message_rounded),
              const SizedBox(width: 16),
              _buildStatItem('Contacts', '0', Icons.people_rounded),
              const SizedBox(width: 16),
              _buildStatItem('Campaigns', '0', Icons.campaign_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white.withValues(alpha: 0.9), size: 18),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 9,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MARQUEE WIDGET
// ─────────────────────────────────────────────
class _MarqueeWidget extends StatelessWidget {
  final AnimationController controller;
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? textColor;

  const _MarqueeWidget({
    required this.controller,
    required this.text,
    this.fontSize = 13,
    this.fontWeight = FontWeight.w500,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      color: textColor ?? Colors.white.withValues(alpha: 0.95),
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: 0.3,
      height: 1.0,
    );

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final textPainter = TextPainter(
              text: TextSpan(text: text, style: textStyle),
              maxLines: 1,
              textDirection: TextDirection.ltr,
            )..layout();
            final textWidth = textPainter.width;
            final totalWidth = textWidth + constraints.maxWidth;
            final offset =
                constraints.maxWidth - (controller.value * totalWidth);

            return ClipRect(
              child: Stack(
                children: [
                  Positioned(
                    left: offset,
                    top: 0,
                    bottom: 0,
                    child: SizedBox(
                      width: textWidth,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          text,
                          style: textStyle,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.clip,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// DRAWER TOGGLE BUTTON
// ─────────────────────────────────────────────
class DrawerToggleButton extends StatelessWidget {
  final AnimationController controller;
  final VoidCallback onTap;

  const DrawerToggleButton({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 0.5,
          ),
        ),
        child: AnimatedIcon(
          icon: AnimatedIcons.menu_close,
          progress: controller,
          color: Colors.white,
          size: 22,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PREMIUM DRAWER
// ─────────────────────────────────────────────
class AppDrawer extends StatelessWidget {
  final Map<String, String> userInfo;
  final VoidCallback onSignOut;

  const AppDrawer({super.key, required this.userInfo, required this.onSignOut});

  void _openScreen(BuildContext context, Widget screen) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF667EEA).withValues(alpha: 0.92),
                  const Color(0xFF764BA2).withValues(alpha: 0.95),
                  const Color(0xFF4A1A7A).withValues(alpha: 0.98),
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  // Profile section
                  _buildProfileSection(context),
                  const SizedBox(height: 8),
                  // Divider
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      height: 0.5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.0),
                            Colors.white.withValues(alpha: 0.3),
                            Colors.white.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Menu items
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Column(
                        children: [
                          _DrawerMenuItem(
                            icon: Icons.dashboard_rounded,
                            title: 'Dashboard',
                            subtitle: 'Home screen',
                            accentColor: const Color(0xFF4FACFE),
                            onTap: () => Navigator.pop(context),
                          ),
                          _DrawerMenuItem(
                            icon: Icons.campaign_rounded,
                            title: 'Campaign Status',
                            subtitle: 'View all campaign history',
                            accentColor: const Color(0xFF38EF7D),
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const CampaignStatusScreen(),
                                ),
                              );
                            },
                          ),
                          _DrawerMenuItem(
                            icon: Icons.hub_rounded,
                            title: 'Group Sender Status',
                            subtitle: 'View group sender history',
                            accentColor: const Color(0xFFF093FB),
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const GroupSenderStatusScreen(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 6),
                          _buildDrawerDivider(),
                          const SizedBox(height: 6),
                          _DrawerMenuItem(
                            icon: Icons.privacy_tip_rounded,
                            title: 'Privacy Policy',
                            subtitle: 'View policy',
                            accentColor: const Color(0xFFFBC2EB),
                            onTap: () => _openScreen(
                              context,
                              const PrivacyPolicyScreen(),
                            ),
                          ),
                          _DrawerMenuItem(
                            icon: Icons.info_rounded,
                            title: 'About Us',
                            subtitle: 'Know more',
                            accentColor: const Color(0xFF00F2FE),
                            onTap: () =>
                                _openScreen(context, const AboutUsScreen()),
                          ),
                          _DrawerMenuItem(
                            icon: Icons.mail_rounded,
                            title: 'Contact Us',
                            subtitle: 'Get in touch',
                            accentColor: const Color(0xFFFA709A),
                            onTap: () =>
                                _openScreen(context, const ContactUsScreen()),
                          ),
                          _DrawerMenuItem(
                            icon: Icons.gavel_rounded,
                            title: 'Terms & Conditions',
                            subtitle: 'Read usage terms',
                            accentColor: const Color(0xFFFFD700),
                            onTap: () => _openScreen(
                              context,
                              const TermsAndConditionsScreen(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Sign out + Version
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Column(
                      children: [
                        _buildDrawerDivider(),
                        const SizedBox(height: 8),
                        _DrawerMenuItem(
                          icon: Icons.logout_rounded,
                          title: 'Sign Out',
                          subtitle: 'See you later',
                          accentColor: const Color(0xFFFF6B6B),
                          onTap: () {
                            Navigator.pop(context);
                            onSignOut();
                          },
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'ChatsFlow v1.0.0',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.4),
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.15),
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.5),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF764BA2).withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: userInfo['photo']?.isNotEmpty == true
                  ? CircleAvatar(
                      radius: 22,
                      backgroundImage: NetworkImage(userInfo['photo']!),
                    )
                  : const CircleAvatar(
                      radius: 22,
                      backgroundColor: Color(0xFF9B7ADB),
                      child: Icon(Icons.person, color: Colors.white, size: 24),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userInfo['name'] ?? 'User',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    userInfo['email'] ?? 'user@email.com',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF38EF7D).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFF38EF7D).withValues(alpha: 0.4),
                  width: 0.5,
                ),
              ),
              child: const Text(
                'PRO',
                style: TextStyle(
                  color: Color(0xFF38EF7D),
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 0.5,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.0),
              Colors.white.withValues(alpha: 0.2),
              Colors.white.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DRAWER MENU ITEM
// ─────────────────────────────────────────────
class _DrawerMenuItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const _DrawerMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
  });

  @override
  State<_DrawerMenuItem> createState() => _DrawerMenuItemState();
}

class _DrawerMenuItemState extends State<_DrawerMenuItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isHovered = true),
      onTapUp: (_) {
        setState(() => _isHovered = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: _isHovered
              ? Colors.white.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: widget.accentColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(widget.icon, color: widget.accentColor, size: 17),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    widget.subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: Colors.white.withValues(alpha: 0.3),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ANIMATED CARD WRAPPER
// ─────────────────────────────────────────────
class AnimatedCardWrapper extends StatelessWidget {
  final AnimationController controller;
  final int delay;
  final Widget child;

  const AnimatedCardWrapper({
    super.key,
    required this.controller,
    required this.delay,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final delayedAnimation = CurvedAnimation(
      parent: controller,
      curve: Interval(
        delay / 1000,
        (delay + 500) / 1000,
        curve: Curves.easeOutCubic,
      ),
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

// ─────────────────────────────────────────────
// WHATSAPP CONNECT CARD
// ─────────────────────────────────────────────
class _WhatsAppConnectCard extends StatefulWidget {
  final CardData data;
  final bool isLoading;
  final VoidCallback onTap;
  final AnimationController? subtitleMarqueeController;

  const _WhatsAppConnectCard({
    required this.data,
    required this.isLoading,
    required this.onTap,
    this.subtitleMarqueeController,
  });

  @override
  State<_WhatsAppConnectCard> createState() => _WhatsAppConnectCardState();
}

class _WhatsAppConnectCardState extends State<_WhatsAppConnectCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 0.03,
    );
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
        return Transform.scale(
          scale: 1.0 - _scaleController.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: (_) {
          _scaleController.forward();
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          _scaleController.reverse();
          setState(() => _isPressed = false);
          widget.onTap();
        },
        onTapCancel: () {
          _scaleController.reverse();
          setState(() => _isPressed = false);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: widget.data.gradientColors,
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.4),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: _isPressed
                    ? widget.data.gradientColors[0].withValues(alpha: 0.4)
                    : widget.data.gradientColors[0].withValues(alpha: 0.3),
                blurRadius: _isPressed ? 18 : 14,
                offset: const Offset(0, 6),
                spreadRadius: _isPressed ? 2 : 1,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: widget.isLoading
                    ? const Padding(
                        padding: EdgeInsets.all(10),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(widget.data.icon, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.data.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    if (widget.subtitleMarqueeController != null)
                      SizedBox(
                        height: 14,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: _MarqueeWidget(
                            controller: widget.subtitleMarqueeController!,
                            text: '${widget.data.subtitle}   •   ',
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            textColor: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      )
                    else
                      Text(
                        widget.data.subtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.8),
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 13,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// COMPACT FEATURE CARD (for horizontal scroll)
// ─────────────────────────────────────────────
class _CompactFeatureCard extends StatefulWidget {
  final CardData data;
  final VoidCallback onTap;

  const _CompactFeatureCard({required this.data, required this.onTap});

  @override
  State<_CompactFeatureCard> createState() => _CompactFeatureCardState();
}

class _CompactFeatureCardState extends State<_CompactFeatureCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 0.04,
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 56) / 2.5; // Compact card width

    return AnimatedBuilder(
      animation: _scaleController,
      builder: (context, child) {
        return Transform.scale(
          scale: 1.0 - _scaleController.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: (_) {
          _scaleController.forward();
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          _scaleController.reverse();
          setState(() => _isPressed = false);
          widget.onTap();
        },
        onTapCancel: () {
          _scaleController.reverse();
          setState(() => _isPressed = false);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: cardWidth,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF000000).withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: _isPressed
                    ? widget.data.gradientColors[0].withValues(alpha: 0.3)
                    : const Color(0xFF000000).withValues(alpha: 0.08),
                blurRadius: _isPressed ? 16 : 10,
                offset: const Offset(0, 4),
                spreadRadius: _isPressed ? 1 : 0,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon container
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: widget.data.gradientColors,
                    ),
                    borderRadius: BorderRadius.circular(11),
                    boxShadow: [
                      BoxShadow(
                        color: widget.data.gradientColors[0].withValues(
                          alpha: 0.25,
                        ),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(widget.data.icon, color: Colors.white, size: 18),
                ),
                const SizedBox(height: 8),
                // Title
                Text(
                  widget.data.title,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1D26),
                    letterSpacing: 0.1,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                // Subtitle
                Text(
                  widget.data.subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                // Arrow
                Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: widget.data.gradientColors[0].withValues(
                        alpha: 0.08,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 11,
                      color: widget.data.gradientColors[0],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// CRM FEATURE CARD (side-by-side layout)
// ─────────────────────────────────────────────
class _CrmFeatureCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _CrmFeatureCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  State<_CrmFeatureCard> createState() => _CrmFeatureCardState();
}

class _CrmFeatureCardState extends State<_CrmFeatureCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 0.04,
    );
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
        return Transform.scale(
          scale: 1.0 - _scaleController.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: (_) {
          _scaleController.forward();
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          _scaleController.reverse();
          setState(() => _isPressed = false);
          widget.onTap();
        },
        onTapCancel: () {
          _scaleController.reverse();
          setState(() => _isPressed = false);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isPressed
                  ? widget.gradientColors[0].withValues(alpha: 0.3)
                  : const Color(0xFF000000).withValues(alpha: 0.06),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: _isPressed
                    ? widget.gradientColors[0].withValues(alpha: 0.2)
                    : const Color(0xFF000000).withValues(alpha: 0.06),
                blurRadius: _isPressed ? 16 : 10,
                offset: const Offset(0, 4),
                spreadRadius: _isPressed ? 1 : 0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon + Arrow row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: widget.gradientColors,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: widget.gradientColors[0].withValues(
                            alpha: 0.3,
                          ),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(widget.icon, color: Colors.white, size: 20),
                  ),
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: widget.gradientColors[0].withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 11,
                      color: widget.gradientColors[0],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Title
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1D26),
                  letterSpacing: 0.1,
                ),
              ),
              const SizedBox(height: 3),
              // Subtitle
              Text(
                widget.subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// LEGACY WIDGETS (kept for compatibility)
// ─────────────────────────────────────────────
class FeatureCardWidget extends StatefulWidget {
  final CardData data;
  final VoidCallback onTap;
  const FeatureCardWidget({super.key, required this.data, required this.onTap});

  @override
  State<FeatureCardWidget> createState() => _FeatureCardWidgetState();
}

class _FeatureCardWidgetState extends State<FeatureCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 0.04,
    );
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
        return Transform.scale(
          scale: 1.0 - _scaleController.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: (_) {
          _scaleController.forward();
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          _scaleController.reverse();
          setState(() => _isPressed = false);
          widget.onTap();
        },
        onTapCancel: () {
          _scaleController.reverse();
          setState(() => _isPressed = false);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _isPressed
                    ? widget.data.gradientColors[0].withValues(alpha: 0.25)
                    : const Color(0xFF000000).withValues(alpha: 0.06),
                blurRadius: _isPressed ? 20 : 12,
                offset: const Offset(0, 4),
                spreadRadius: _isPressed ? 2 : 0,
              ),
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
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: widget.data.gradientColors,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: widget.data.gradientColors[0].withValues(
                          alpha: 0.3,
                        ),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(widget.data.icon, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.data.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1D26),
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.data.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: widget.data.gradientColors[0].withValues(
                      alpha: 0.08,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: widget.data.gradientColors[0],
                  ),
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
  const GridFeatureCardWidget({
    super.key,
    required this.data,
    required this.onTap,
  });

  @override
  State<GridFeatureCardWidget> createState() => _GridFeatureCardWidgetState();
}

class _GridFeatureCardWidgetState extends State<GridFeatureCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 0.04,
    );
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
        return Transform.scale(
          scale: 1.0 - _scaleController.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: (_) {
          _scaleController.forward();
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          _scaleController.reverse();
          setState(() => _isPressed = false);
          widget.onTap();
        },
        onTapCancel: () {
          _scaleController.reverse();
          setState(() => _isPressed = false);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _isPressed
                    ? widget.data.gradientColors[0].withValues(alpha: 0.25)
                    : const Color(0xFF000000).withValues(alpha: 0.06),
                blurRadius: _isPressed ? 16 : 10,
                offset: const Offset(0, 4),
                spreadRadius: _isPressed ? 1 : 0,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: widget.data.gradientColors,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: widget.data.gradientColors[0].withValues(
                          alpha: 0.25,
                        ),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(widget.data.icon, color: Colors.white, size: 26),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.data.title,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1D26),
                          letterSpacing: 0.2,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.data.subtitle,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w400,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
