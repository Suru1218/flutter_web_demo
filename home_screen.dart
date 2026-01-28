import 'package:flutter/material.dart';
import 'dart:math' as math;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _timelineKey = GlobalKey();
  final GlobalKey _featuresKey = GlobalKey();
  final GlobalKey _statsKey = GlobalKey();
  final GlobalKey _useCasesKey = GlobalKey();
  final GlobalKey _techStackKey = GlobalKey();
  final GlobalKey _pricingKey = GlobalKey();
  final GlobalKey _testimonialsKey = GlobalKey();
  final GlobalKey _teamKey = GlobalKey();
  final GlobalKey _faqKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  
  late AnimationController _heroAnimController;
  late AnimationController _floatController;
  late AnimationController _particleController;
  late AnimationController _pulseController;
  
  bool _showStats = false;

  @override
  void initState() {
    super.initState();
    _heroAnimController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
    _particleController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final statsContext = _statsKey.currentContext;
    if (statsContext != null) {
      final RenderBox box = statsContext.findRenderObject() as RenderBox;
      final position = box.localToGlobal(Offset.zero);
      if (position.dy < MediaQuery.of(context).size.height && !_showStats) {
        setState(() => _showStats = true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _heroAnimController.dispose();
    _floatController.dispose();
    _particleController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    final isTablet = screenWidth >= 768 && screenWidth < 1024;

    return Scaffold(
      backgroundColor: const Color(0xFF1B1537),
      body: Stack(
        children: [
          _buildParticleBackground(),
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    _buildHeroSection(isMobile, isTablet),
                    _buildStatsSection(isMobile, isTablet),
                    _buildFeaturesSection(isMobile, isTablet),
                    _buildAboutSection(isMobile, isTablet),
                    _buildUseCasesSection(isMobile, isTablet),
                    _buildTechStackSection(isMobile, isTablet),
                    _buildTimelineSection(isMobile, isTablet),
                    _buildPricingSection(isMobile, isTablet),
                    _buildTestimonialsSection(isMobile, isTablet),
                    _buildTeamSection(isMobile, isTablet),
                    _buildFAQSection(isMobile, isTablet),
                    _buildNewsletterSection(isMobile, isTablet),
                    _buildCTASection(isMobile, isTablet),
                    _buildFooter(isMobile, isTablet),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildNavigationBar(isMobile),
          ),
        ],
      ),
    );
  }

  Widget _buildParticleBackground() {
    return AnimatedBuilder(
      animation: _particleController,
      builder: (context, child) {
        return Stack(
          children: List.generate(15, (index) {
            final offset = _particleController.value * 2 * math.pi;
            return Positioned(
              left: 50.0 + index * 80 + math.sin(offset + index) * 30,
              top: 100.0 + index * 60 + math.cos(offset + index) * 40,
              child: Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF2EF2FF).withOpacity(0.3),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2EF2FF).withOpacity(0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildNavigationBar(bool isMobile) {
    return Container(
      height: 80,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1B1537).withOpacity(0.95),
            const Color(0xFF1B1537).withOpacity(0.85),
          ],
        ),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFF2EF2FF).withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2EF2FF).withOpacity(0.5),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(Icons.bolt, color: Color(0xFF1B1537), size: 24),
              ),
              const SizedBox(width: 12),
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xFF2EF2FF), Color(0xFFFFFFFF)],
                ).createShader(bounds),
                child: const Text(
                  'SNS AIX',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
          if (!isMobile)
            Row(
              children: [
                _NavItem(label: 'Home', onTap: () => _scrollToSection(_heroKey)),
                const SizedBox(width: 35),
                _NavItem(label: 'Features', onTap: () => _scrollToSection(_featuresKey)),
                const SizedBox(width: 35),
                _NavItem(label: 'Use Cases', onTap: () => _scrollToSection(_useCasesKey)),
                const SizedBox(width: 35),
                _NavItem(label: 'Pricing', onTap: () => _scrollToSection(_pricingKey)),
                const SizedBox(width: 35),
                _NavItem(label: 'About', onTap: () => _scrollToSection(_aboutKey)),
                const SizedBox(width: 40),
                _GlowButton(
                  label: 'Get Started',
                  onPressed: () => _scrollToSection(_contactKey),
                ),
              ],
            )
          else
            IconButton(
              icon: const Icon(Icons.menu, color: Color(0xFF2EF2FF), size: 28),
              onPressed: () {},
            ),
        ],
      ),
    );
  }

  Widget _buildHeroSection(bool isMobile, bool isTablet) {
    return Container(
      key: _heroKey,
      height: MediaQuery.of(context).size.height,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : (isTablet ? 60 : 120)),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.5,
          colors: [
            const Color(0xFF2EF2FF).withOpacity(0.1),
            const Color(0xFF1B1537),
            const Color(0xFF0D0820),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -150,
            right: -150,
            child: AnimatedBuilder(
              animation: _heroAnimController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _heroAnimController.value * 2 * math.pi,
                  child: Container(
                    width: 500,
                    height: 500,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFF2EF2FF).withOpacity(0.15),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            bottom: -100,
            left: -100,
            child: AnimatedBuilder(
              animation: _heroAnimController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: -_heroAnimController.value * 2 * math.pi,
                  child: Container(
                    width: 400,
                    height: 400,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFF2EF2FF).withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: 1.0 + (_pulseController.value * 0.05),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF2EF2FF).withOpacity(0.5), width: 1),
                          borderRadius: BorderRadius.circular(30),
                          color: const Color(0xFF2EF2FF).withOpacity(0.1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF2EF2FF),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Now in Public Beta',
                              style: TextStyle(
                                fontSize: isMobile ? 12 : 14,
                                color: const Color(0xFF2EF2FF),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),
                TweenAnimationBuilder(
                  duration: const Duration(milliseconds: 800),
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (context, double value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 30 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      Text(
                        'Unleash the Power of',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isMobile ? 28 : (isTablet ? 42 : 58),
                          fontWeight: FontWeight.w300,
                          color: Colors.white.withOpacity(0.9),
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFF2EF2FF), Color(0xFFFFFFFF), Color(0xFF2EF2FF)],
                        ).createShader(bounds),
                        child: Text(
                          'Cognitive Intelligence',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isMobile ? 36 : (isTablet ? 52 : 72),
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.1,
                            letterSpacing: -1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'For Next-Gen Autonomous Systems',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isMobile ? 20 : (isTablet ? 28 : 36),
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF2EF2FF).withOpacity(0.8),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                TweenAnimationBuilder(
                  duration: const Duration(milliseconds: 1000),
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (context, double value, child) {
                    return Opacity(opacity: value, child: child);
                  },
                  child: Container(
                    constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : (isTablet ? 650 : 800)),
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 0 : 40),
                    child: Text(
                      'Transform your vision into reality with advanced neural architectures that learn, adapt, and evolve. Build intelligent systems that push the boundaries of what machines can achieve in complex, dynamic environments.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 15 : (isTablet ? 17 : 20),
                        color: Colors.white.withOpacity(0.7),
                        height: 1.7,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: [
                    _PrimaryButton(
                      label: 'Start Building Free',
                      icon: Icons.rocket_launch,
                      onPressed: () {},
                    ),
                    _SecondaryButton(
                      label: 'Watch Demo',
                      icon: Icons.play_circle_outline,
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _TrustBadge(icon: Icons.security, label: 'Enterprise Grade'),
                    SizedBox(width: isMobile ? 20 : 40),
                    _TrustBadge(icon: Icons.speed, label: 'Ultra Fast'),
                    SizedBox(width: isMobile ? 20 : 40),
                    _TrustBadge(icon: Icons.verified, label: '99.9% Uptime'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(bool isMobile, bool isTablet) {
    return Container(
      key: _statsKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 100),
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1B1537),
            const Color(0xFF1B1537).withOpacity(0.95),
          ],
        ),
      ),
      child: Wrap(
        spacing: isMobile ? 30 : 60,
        runSpacing: 40,
        alignment: WrapAlignment.center,
        children: [
          _StatCard(
            value: '250K+',
            label: 'Active Developers',
            icon: Icons.people_outline,
            animate: _showStats,
          ),
          _StatCard(
            value: '50M+',
            label: 'API Requests Daily',
            icon: Icons.api,
            animate: _showStats,
          ),
          _StatCard(
            value: '99.9%',
            label: 'System Uptime',
            icon: Icons.trending_up,
            animate: _showStats,
          ),
          _StatCard(
            value: '150+',
            label: 'Countries Served',
            icon: Icons.public,
            animate: _showStats,
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(bool isMobile, bool isTablet) {
    return Container(
      key: _featuresKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF2EF2FF).withOpacity(0.3)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'CORE CAPABILITIES',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF2EF2FF),
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Revolutionary Features',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : (isTablet ? 42 : 52),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Text(
              'Discover cutting-edge capabilities designed to accelerate your AI development journey',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isMobile ? 16 : 18,
                color: Colors.white.withOpacity(0.6),
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _FeatureCard(
                icon: Icons.psychology_outlined,
                title: 'Neural Architecture',
                description: 'Self-optimizing deep learning models that continuously adapt and improve performance across diverse scenarios',
                color: const Color(0xFF2EF2FF),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                ),
              ),
              _FeatureCard(
                icon: Icons.speed,
                title: 'Quantum Computing',
                description: 'Harness quantum algorithms for exponentially faster processing and breakthrough computational capabilities',
                color: const Color(0xFF00FF88),
                gradient: const LinearGradient(
                  colors: [Color(0xFF00FF88), Color(0xFF00CC6F)],
                ),
              ),
              _FeatureCard(
                icon: Icons.hub_outlined,
                title: 'Distributed Systems',
                description: 'Deploy globally distributed AI agents that collaborate seamlessly across edge and cloud infrastructure',
                color: const Color(0xFFFF6B9D),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B9D), Color(0xFFFF4081)],
                ),
              ),
              _FeatureCard(
                icon: Icons.security,
                title: 'Advanced Security',
                description: 'Military-grade encryption with zero-knowledge proofs ensuring complete data privacy and integrity',
                color: const Color(0xFFFFC947),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFC947), Color(0xFFFFB300)],
                ),
              ),
              _FeatureCard(
                icon: Icons.auto_awesome,
                title: 'Auto-Scaling',
                description: 'Intelligent resource allocation that scales dynamically based on real-time demand and workload patterns',
                color: const Color(0xFFB47EFF),
                gradient: const LinearGradient(
                  colors: [Color(0xFFB47EFF), Color(0xFF9C4DFF)],
                ),
              ),
              _FeatureCard(
                icon: Icons.code,
                title: 'Developer Tools',
                description: 'Comprehensive SDK with intuitive APIs, extensive documentation, and powerful debugging capabilities',
                color: const Color(0xFF2EF2FF),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(bool isMobile, bool isTablet) {
    return Container(
      key: _aboutKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.centerLeft,
          radius: 2,
          colors: [
            const Color(0xFF2EF2FF).withOpacity(0.05),
            const Color(0xFF1B1537),
          ],
        ),
      ),
      child: isMobile
          ? Column(
              children: [
                _buildAboutContent(isMobile, isTablet),
                const SizedBox(height: 50),
                _buildAboutVisual(),
              ],
            )
          : Row(
              children: [
                Expanded(child: _buildAboutContent(isMobile, isTablet)),
                const SizedBox(width: 80),
                Expanded(child: _buildAboutVisual()),
              ],
            ),
    );
  }

  Widget _buildAboutContent(bool isMobile, bool isTablet) {
    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF2EF2FF).withOpacity(0.3)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'ABOUT US',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF2EF2FF),
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Pioneering the Future of Intelligent Systems',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            fontSize: isMobile ? 28 : (isTablet ? 36 : 44),
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'We are at the forefront of artificial intelligence innovation, dedicated to empowering developers and organizations with next-generation cognitive frameworks.',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            fontSize: isMobile ? 15 : 17,
            color: Colors.white.withOpacity(0.7),
            height: 1.7,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Our platform combines state-of-the-art neural architectures with distributed computing paradigms, enabling machines to transcend traditional programming constraints and achieve unprecedented levels of autonomy and intelligence.',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            fontSize: isMobile ? 15 : 17,
            color: Colors.white.withOpacity(0.7),
            height: 1.7,
          ),
        ),
        const SizedBox(height: 40),
        Wrap(
          spacing: 30,
          runSpacing: 20,
          children: [
            _InfoBadge(icon: Icons.workspace_premium, label: 'Award Winning'),
            _InfoBadge(icon: Icons.groups, label: '500+ Team Members'),
            _InfoBadge(icon: Icons.emoji_events, label: 'Industry Leader'),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutVisual() {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, math.sin(_floatController.value * 2 * math.pi) * 10),
          child: Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF2EF2FF).withOpacity(0.2),
                width: 1,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF2EF2FF).withOpacity(0.05),
                  Colors.transparent,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFF6B9D),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFC947),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF00FF88),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                _CodeLine(text: 'import sns_aix'),
                _CodeLine(text: 'from neural import DeepMind'),
                const SizedBox(height: 20),
                _CodeLine(text: 'class IntelligentAgent:'),
                _CodeLine(text: '    def __init__(self):'),
                _CodeLine(text: '        self.brain = DeepMind()'),
                _CodeLine(text: '        self.learning_rate = 0.001'),
                const SizedBox(height: 20),
                _CodeLine(text: '    def evolve(self):'),
                _CodeLine(text: '        return self.brain.optimize()'),
                const SizedBox(height: 20),
                Row(
                  children: [
                    _CodeLine(text: '# Status: '),
                    AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        return Opacity(
                          opacity: 0.5 + (_pulseController.value * 0.5),
                          child: const Text(
                            'ACTIVE',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF00FF88),
                              fontWeight: FontWeight.bold,
                              fontFamily: 'monospace',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildUseCasesSection(bool isMobile, bool isTablet) {
    return Container(
      key: _useCasesKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF2EF2FF).withOpacity(0.3)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'USE CASES',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF2EF2FF),
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Transforming Industries',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : (isTablet ? 42 : 52),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _UseCaseCard(
                icon: Icons.local_hospital_outlined,
                title: 'Healthcare',
                description: 'AI-powered diagnostics and personalized treatment recommendations',
                industry: 'Medical',
              ),
              _UseCaseCard(
                icon: Icons.account_balance_outlined,
                title: 'Finance',
                description: 'Real-time fraud detection and automated trading strategies',
                industry: 'FinTech',
              ),
              _UseCaseCard(
                icon: Icons.precision_manufacturing,
                title: 'Manufacturing',
                description: 'Predictive maintenance and quality control automation',
                industry: 'Industrial',
              ),
              _UseCaseCard(
                icon: Icons.school_outlined,
                title: 'Education',
                description: 'Adaptive learning systems and intelligent tutoring',
                industry: 'EdTech',
              ),
              _UseCaseCard(
                icon: Icons.shopping_cart_outlined,
                title: 'Retail',
                description: 'Personalized recommendations and inventory optimization',
                industry: 'E-commerce',
              ),
              _UseCaseCard(
                icon: Icons.directions_car_outlined,
                title: 'Autonomous Vehicles',
                description: 'Self-driving systems with real-time decision making',
                industry: 'Transportation',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTechStackSection(bool isMobile, bool isTablet) {
    return Container(
      key: _techStackKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1B1537),
            const Color(0xFF2EF2FF).withOpacity(0.03),
            const Color(0xFF1B1537),
          ],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Powered By Cutting-Edge Technology',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 28 : (isTablet ? 36 : 44),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: [
              _TechBadge(label: 'TensorFlow'),
              _TechBadge(label: 'PyTorch'),
              _TechBadge(label: 'Kubernetes'),
              _TechBadge(label: 'Docker'),
              _TechBadge(label: 'GraphQL'),
              _TechBadge(label: 'gRPC'),
              _TechBadge(label: 'Redis'),
              _TechBadge(label: 'PostgreSQL'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineSection(bool isMobile, bool isTablet) {
    return Container(
      key: _timelineKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF2EF2FF).withOpacity(0.3)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'ROADMAP',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF2EF2FF),
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Development Journey',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : (isTablet ? 42 : 52),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 70),
          _TimelineItem(
            phase: 'Q1 2026',
            title: 'Foundation Architecture',
            description: 'Launch core neural network infrastructure with distributed computing capabilities and edge deployment',
            status: 'Completed',
            isMobile: isMobile,
          ),
          const SizedBox(height: 40),
          _TimelineItem(
            phase: 'Q2 2026',
            title: 'Cognitive Enhancement',
            description: 'Integrate advanced learning algorithms, real-time adaptation, and multi-modal processing systems',
            status: 'In Progress',
            isMobile: isMobile,
          ),
          const SizedBox(height: 40),
          _TimelineItem(
            phase: 'Q3 2026',
            title: 'Global Scaling',
            description: 'Expand worldwide infrastructure with quantum encryption and federated learning capabilities',
            status: 'Planned',
            isMobile: isMobile,
          ),
          const SizedBox(height: 40),
          _TimelineItem(
            phase: 'Q4 2026',
            title: 'Autonomous Evolution',
            description: 'Enable self-improving systems with independent innovation, meta-learning, and transfer capabilities',
            status: 'Future',
            isMobile: isMobile,
          ),
        ],
      ),
    );
  }

  Widget _buildPricingSection(bool isMobile, bool isTablet) {
    return Container(
      key: _pricingKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF2EF2FF).withOpacity(0.3)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'PRICING',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF2EF2FF),
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Choose Your Plan',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : (isTablet ? 42 : 52),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Flexible pricing for teams of all sizes',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 16 : 18,
              color: Colors.white.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _PricingCard(
                title: 'Starter',
                price: '\$0',
                period: 'Free Forever',
                features: [
                  '10K API calls/month',
                  'Basic neural models',
                  'Community support',
                  'Public documentation',
                  'Standard analytics',
                ],
                isMobile: isMobile,
                isPopular: false,
              ),
              _PricingCard(
                title: 'Professional',
                price: '\$99',
                period: 'per month',
                features: [
                  '1M API calls/month',
                  'Advanced AI models',
                  'Priority support',
                  'Custom integrations',
                  'Advanced analytics',
                  'Team collaboration',
                ],
                isMobile: isMobile,
                isPopular: true,
              ),
              _PricingCard(
                title: 'Enterprise',
                price: 'Custom',
                period: 'Contact Sales',
                features: [
                  'Unlimited API calls',
                  'Custom AI models',
                  'Dedicated support',
                  'On-premise deployment',
                  'SLA guarantees',
                  'White-label options',
                ],
                isMobile: isMobile,
                isPopular: false,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTestimonialsSection(bool isMobile, bool isTablet) {
    return Container(
      key: _testimonialsKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.5,
          colors: [
            const Color(0xFF2EF2FF).withOpacity(0.03),
            const Color(0xFF1B1537),
          ],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Trusted by Industry Leaders',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : (isTablet ? 42 : 52),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _TestimonialCard(
                quote: 'SNS AIX has completely transformed how we approach machine learning. The results are phenomenal.',
                author: 'Dr. Sarah Chen',
                position: 'Chief AI Officer, TechCorp',
                rating: 5,
                isMobile: isMobile,
              ),
              _TestimonialCard(
                quote: 'The most intuitive AI platform we\'ve ever used. Our development time decreased by 60%.',
                author: 'Marcus Rodriguez',
                position: 'VP Engineering, DataFlow Inc',
                rating: 5,
                isMobile: isMobile,
              ),
              _TestimonialCard(
                quote: 'Outstanding support and cutting-edge technology. SNS AIX is the future of intelligent systems.',
                author: 'Emily Watson',
                position: 'Director of Innovation, FutureLabs',
                rating: 5,
                isMobile: isMobile,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTeamSection(bool isMobile, bool isTablet) {
    return Container(
      key: _teamKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      child: Column(
        children: [
          Text(
            'Meet Our Team',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : (isTablet ? 42 : 52),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'World-class experts in AI and cognitive systems',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 16 : 18,
              color: Colors.white.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _TeamMemberCard(
                name: 'Dr. Alex Kumar',
                role: 'CEO & Founder',
                specialty: 'Neural Architecture',
                isMobile: isMobile,
              ),
              _TeamMemberCard(
                name: 'Jessica Park',
                role: 'CTO',
                specialty: 'Distributed Systems',
                isMobile: isMobile,
              ),
              _TeamMemberCard(
                name: 'Michael Zhang',
                role: 'Head of Research',
                specialty: 'Machine Learning',
                isMobile: isMobile,
              ),
              _TeamMemberCard(
                name: 'Sofia Martinez',
                role: 'VP Product',
                specialty: 'AI Strategy',
                isMobile: isMobile,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFAQSection(bool isMobile, bool isTablet) {
    return Container(
      key: _faqKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 60 : (isTablet ? 80 : 120),
      ),
      child: Column(
        children: [
          Text(
            'Frequently Asked Questions',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : (isTablet ? 42 : 52),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 70),
          Container(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              children: [
                _FAQItem(
                  question: 'What makes SNS AIX different from other platforms?',
                  answer: 'Our platform combines cutting-edge neural architectures with quantum computing capabilities, offering unparalleled performance and scalability.',
                ),
                const SizedBox(height: 20),
                _FAQItem(
                  question: 'How quickly can I get started?',
                  answer: 'You can start building in minutes. Simply sign up for a free account, access our comprehensive documentation, and begin deploying AI models immediately.',
                ),
                const SizedBox(height: 20),
                _FAQItem(
                  question: 'What kind of support do you offer?',
                  answer: 'We provide 24/7 support for all paid plans, including dedicated account managers for enterprise customers, comprehensive documentation, and an active community forum.',
                ),
                const SizedBox(height: 20),
                _FAQItem(
                  question: 'Is my data secure?',
                  answer: 'Absolutely. We use military-grade encryption, zero-knowledge architecture, and comply with all major data protection regulations including GDPR and CCPA.',
                ),
                const SizedBox(height: 20),
                _FAQItem(
                  question: 'Can I scale as my needs grow?',
                  answer: 'Yes! Our infrastructure is designed for seamless scaling. You can upgrade or downgrade your plan at any time without disruption to your services.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsletterSection(bool isMobile, bool isTablet) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 40 : 60,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 32 : (isTablet ? 60 : 80),
        vertical: isMobile ? 50 : (isTablet ? 60 : 70),
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2EF2FF).withOpacity(0.3),
            blurRadius: 40,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            Icons.mail_outline,
            size: isMobile ? 50 : 60,
            color: const Color(0xFF1B1537),
          ),
          const SizedBox(height: 20),
          Text(
            'Stay Updated',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 28 : (isTablet ? 36 : 42),
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1B1537),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Get the latest updates on AI innovations and platform features',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 15 : 17,
              color: const Color(0xFF1B1537).withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 30),
          Container(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Enter your email',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF1B1537),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1B1537),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Subscribe',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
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

  Widget _buildCTASection(bool isMobile, bool isTablet) {
    return Container(
      key: _contactKey,
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 40 : 60,
      ),
      child: AnimatedBuilder(
        animation: _floatController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, math.sin(_floatController.value * 2 * math.pi) * 8),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 32 : (isTablet ? 50 : 80),
                vertical: isMobile ? 50 : (isTablet ? 70 : 90),
              ),
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topLeft,
                  radius: 2,
                  colors: [
                    const Color(0xFF2EF2FF).withOpacity(0.15),
                    const Color(0xFF1B1537).withOpacity(0.95),
                  ],
                ),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: const Color(0xFF2EF2FF).withOpacity(0.3),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2EF2FF).withOpacity(0.2),
                    blurRadius: 50,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Ready to Transform Your AI Journey?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isMobile ? 28 : (isTablet ? 36 : 48),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Text(
                      'Join thousands of developers and organizations building the future with intelligent systems',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 16 : 18,
                        color: Colors.white.withOpacity(0.7),
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  _CTAButton(
                    label: 'Start Building Now',
                    icon: Icons.rocket_launch,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'No credit card required • Free forever plan',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF2EF2FF).withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFooter(bool isMobile, bool isTablet) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
        vertical: isMobile ? 50 : 70,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: const Color(0xFF2EF2FF).withOpacity(0.2),
            width: 1,
          ),
        ),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1B1537),
            const Color(0xFF0D0820),
          ],
        ),
      ),
      child: Column(
        children: [
          if (!isMobile)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.bolt, color: Color(0xFF1B1537)),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'SNS AIX',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Building the future of\nintelligent systems',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.6),
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _FooterColumn(
                    title: 'Product',
                    links: ['Features', 'Pricing', 'API Docs', 'Integration'],
                  ),
                ),
                Expanded(
                  child: _FooterColumn(
                    title: 'Company',
                    links: ['About Us', 'Careers', 'Blog', 'Press Kit'],
                  ),
                ),
                Expanded(
                  child: _FooterColumn(
                    title: 'Resources',
                    links: ['Documentation', 'Tutorials', 'Community', 'Support'],
                  ),
                ),
                Expanded(
                  child: _FooterColumn(
                    title: 'Legal',
                    links: ['Privacy', 'Terms', 'Security', 'Compliance'],
                  ),
                ),
              ],
            )
          else
            Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.bolt, color: Color(0xFF1B1537)),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'SNS AIX',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          const SizedBox(height: 50),
          Container(
            height: 1,
            color: const Color(0xFF2EF2FF).withOpacity(0.1),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '© 2026 SNS AIX. Pioneering Cognitive Intelligence.',
                style: TextStyle(
                  fontSize: isMobile ? 12 : 14,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
              if (!isMobile)
                Row(
                  children: [
                    _SocialIcon(icon: Icons.code),
                    const SizedBox(width: 16),
                    _SocialIcon(icon: Icons.hub_outlined),
                    const SizedBox(width: 16),
                    _SocialIcon(icon: Icons.terminal),
                    const SizedBox(width: 16),
                    _SocialIcon(icon: Icons.language),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// Widget Classes

class _NavItem extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _NavItem({required this.label, required this.onTap});

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.label,
              style: TextStyle(
                color: _isHovered ? const Color(0xFF2EF2FF) : Colors.white.withOpacity(0.9),
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _isHovered ? 40 : 0,
              height: 2,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                ),
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: const Color(0xFF2EF2FF).withOpacity(0.6),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ]
                    : [],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const _GlowButton({required this.label, required this.onPressed});

  @override
  State<_GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<_GlowButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2EF2FF).withOpacity(_isHovered ? 0.6 : 0.3),
                blurRadius: _isHovered ? 20 : 10,
                spreadRadius: _isHovered ? 2 : 0,
              ),
            ],
          ),
          child: Text(
            widget.label,
            style: const TextStyle(
              color: Color(0xFF1B1537),
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2EF2FF).withOpacity(_isHovered ? 0.6 : 0.3),
                blurRadius: _isHovered ? 25 : 15,
                spreadRadius: _isHovered ? 3 : 1,
              ),
            ],
          ),
          transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: const Color(0xFF1B1537), size: 22),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Color(0xFF1B1537),
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _SecondaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  State<_SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<_SecondaryButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
          decoration: BoxDecoration(
            color: _isHovered ? const Color(0xFF2EF2FF).withOpacity(0.1) : Colors.transparent,
            border: Border.all(color: const Color(0xFF2EF2FF), width: 2),
            borderRadius: BorderRadius.circular(12),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: const Color(0xFF2EF2FF).withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 1,
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: const Color(0xFF2EF2FF), size: 22),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Color(0xFF2EF2FF),
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrustBadge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TrustBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(0xFF00FF88), size: 18),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withOpacity(0.7),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final bool animate;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.animate,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0, end: animate ? 1 : 0),
      builder: (context, double value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        width: 250,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF2EF2FF).withOpacity(0.1),
              Colors.transparent,
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF2EF2FF).withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF2EF2FF), size: 40),
            const SizedBox(height: 16),
            Text(
              this.value,
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final Gradient gradient;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.gradient,
  });

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 340,
        height: 260,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(_isHovered ? 0.08 : 0.04),
              Colors.white.withOpacity(_isHovered ? 0.04 : 0.02),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered ? widget.color.withOpacity(0.5) : Colors.white.withOpacity(0.1),
            width: 1.5,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: widget.color.withOpacity(0.3),
                    blurRadius: 25,
                    spreadRadius: 2,
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                gradient: widget.gradient,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(widget.icon, color: const Color(0xFF1B1537), size: 28),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF2EF2FF).withOpacity(0.3)),
        borderRadius: BorderRadius.circular(25),
        color: const Color(0xFF2EF2FF).withOpacity(0.05),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF2EF2FF), size: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF2EF2FF),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeLine extends StatelessWidget {
  final String text;

  const _CodeLine({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: Colors.white.withOpacity(0.8),
          fontFamily: 'monospace',
          height: 1.5,
        ),
      ),
    );
  }
}

class _UseCaseCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final String industry;

  const _UseCaseCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.industry,
  });

  @override
  State<_UseCaseCard> createState() => _UseCaseCardState();
}

class _UseCaseCardState extends State<_UseCaseCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 320,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF2EF2FF).withOpacity(_isHovered ? 0.08 : 0.03),
              Colors.transparent,
            ],
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFF2EF2FF).withOpacity(_isHovered ? 0.4 : 0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(widget.icon, color: const Color(0xFF2EF2FF), size: 36),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2EF2FF).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    widget.industry,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF2EF2FF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.6),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechBadge extends StatelessWidget {
  final String label;

  const _TechBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF2EF2FF).withOpacity(0.1),
            const Color(0xFF2EF2FF).withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF2EF2FF).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String phase;
  final String title;
  final String description;
  final String status;
  final bool isMobile;

  const _TimelineItem({
    required this.phase,
    required this.title,
    required this.description,
    required this.status,
    required this.isMobile,
  });

  Color _getStatusColor() {
    switch (status) {
      case 'Completed':
        return const Color(0xFF00FF88);
      case 'In Progress':
        return const Color(0xFF2EF2FF);
      case 'Planned':
        return const Color(0xFFFFC947);
      default:
        return Colors.white.withOpacity(0.5);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 700),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF2EF2FF).withOpacity(0.05),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF2EF2FF).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFF2EF2FF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF2EF2FF).withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  phase,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF2EF2FF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getStatusColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _getStatusColor(),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      status,
                      style: TextStyle(
                        fontSize: 11,
                        color: _getStatusColor(),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(
              fontSize: 15,
              color: Colors.white.withOpacity(0.7),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _PricingCard extends StatefulWidget {
  final String title;
  final String price;
  final String period;
  final List<String> features;
  final bool isMobile;
  final bool isPopular;

  const _PricingCard({
    required this.title,
    required this.price,
    required this.period,
    required this.features,
    required this.isMobile,
    required this.isPopular,
  });

  @override
  State<_PricingCard> createState() => _PricingCardState();
}

class _PricingCardState extends State<_PricingCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: widget.isMobile ? double.infinity : 320,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: widget.isPopular
                ? [
                    const Color(0xFF2EF2FF).withOpacity(0.15),
                    const Color(0xFF2EF2FF).withOpacity(0.05),
                  ]
                : [
                    Colors.white.withOpacity(0.05),
                    Colors.transparent,
                  ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.isPopular
                ? const Color(0xFF2EF2FF).withOpacity(0.5)
                : const Color(0xFF2EF2FF).withOpacity(_isHovered ? 0.3 : 0.2),
            width: widget.isPopular ? 2 : 1,
          ),
          boxShadow: widget.isPopular
              ? [
                  BoxShadow(
                    color: const Color(0xFF2EF2FF).withOpacity(0.2),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ]
              : [],
        ),
        transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.isPopular)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'MOST POPULAR',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF1B1537),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            if (widget.isPopular) const SizedBox(height: 16),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.price,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (widget.price != 'Custom')
                  Padding(
                    padding: const EdgeInsets.only(top: 10, left: 4),
                    child: Text(
                      '/${widget.period}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.period,
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 30),
            ...widget.features.map((feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Color(0xFF00FF88),
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          feature,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                gradient: widget.isPopular
                    ? const LinearGradient(
                        colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                      )
                    : null,
                color: widget.isPopular ? null : Colors.transparent,
                border: Border.all(
                  color: widget.isPopular ? Colors.transparent : const Color(0xFF2EF2FF),
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Get Started',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: widget.isPopular ? const Color(0xFF1B1537) : const Color(0xFF2EF2FF),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final String quote;
  final String author;
  final String position;
  final int rating;
  final bool isMobile;

  const _TestimonialCard({
    required this.quote,
    required this.author,
    required this.position,
    required this.rating,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isMobile ? double.infinity : 360,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.05),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF2EF2FF).withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(
              rating,
              (index) => const Icon(
                Icons.star,
                color: Color(0xFFFFC947),
                size: 18,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            '"$quote"',
            style: TextStyle(
              fontSize: 15,
              color: Colors.white.withOpacity(0.8),
              height: 1.6,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                  ),
                ),
                child: const Icon(Icons.person, color: Color(0xFF1B1537)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    author,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    position,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TeamMemberCard extends StatefulWidget {
  final String name;
  final String role;
  final String specialty;
  final bool isMobile;

  const _TeamMemberCard({
    required this.name,
    required this.role,
    required this.specialty,
    required this.isMobile,
  });

  @override
  State<_TeamMemberCard> createState() => _TeamMemberCardState();
}

class _TeamMemberCardState extends State<_TeamMemberCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: widget.isMobile ? double.infinity : 260,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF2EF2FF).withOpacity(_isHovered ? 0.08 : 0.03),
              Colors.transparent,
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF2EF2FF).withOpacity(_isHovered ? 0.4 : 0.2),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2EF2FF).withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(Icons.person, color: Color(0xFF1B1537), size: 50),
            ),
            const SizedBox(height: 20),
            Text(
              widget.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.role,
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF2EF2FF).withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF2EF2FF).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                widget.specialty,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FAQItem extends StatefulWidget {
  final String question;
  final String answer;

  const _FAQItem({required this.question, required this.answer});

  @override
  State<_FAQItem> createState() => _FAQItemState();
}

class _FAQItemState extends State<_FAQItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF2EF2FF).withOpacity(0.05),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF2EF2FF).withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.question,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Icon(
                  _isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: const Color(0xFF2EF2FF),
                ),
              ],
            ),
          ),
          if (_isExpanded) ...[
            const SizedBox(height: 16),
            Text(
              widget.answer,
              style: TextStyle(
                fontSize: 15,
                color: Colors.white.withOpacity(0.7),
                height: 1.6,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CTAButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _CTAButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  State<_CTAButton> createState() => _CTAButtonState();
}

class _CTAButtonState extends State<_CTAButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2EF2FF), Color(0xFF00D4FF)],
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2EF2FF).withOpacity(_isHovered ? 0.6 : 0.4),
                blurRadius: _isHovered ? 35 : 25,
                spreadRadius: _isHovered ? 5 : 3,
              ),
            ],
          ),
          transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: const Color(0xFF1B1537), size: 24),
              const SizedBox(width: 12),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Color(0xFF1B1537),
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> links;

  const _FooterColumn({required this.title, required this.links});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        ...links.map((link) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                link,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),
            )),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;

  const _SocialIcon({required this.icon});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _isHovered ? const Color(0xFF2EF2FF).withOpacity(0.1) : Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: _isHovered ? const Color(0xFF2EF2FF) : Colors.white.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Icon(
          widget.icon,
          color: _isHovered ? const Color(0xFF2EF2FF) : Colors.white.withOpacity(0.6),
          size: 20,
        ),
      ),
    );
  }
}