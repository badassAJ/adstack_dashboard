import 'package:flutter/material.dart';
import 'widgets/sidebar.dart';
import 'widgets/top_banner.dart';
import 'widgets/all_projects_card.dart';
import 'widgets/top_creators_card.dart';
import 'widgets/performance_chart.dart';
import 'widgets/right_panel.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Smooth, adaptive breakpoints for modern web dev tools
    final bool isMobile = screenWidth < 768;
    final bool isTablet = screenWidth >= 768 && screenWidth < 1240;
    final bool isDesktop = screenWidth >= 1240;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      drawer: isMobile
          ? Drawer(
              child: SidebarWidget(
                selectedIndex: _selectedIndex,
                onItemSelected: (i) {
                  setState(() => _selectedIndex = i);
                  Navigator.pop(context);
                },
              ),
            )
          : null,
      body: Row(
        children: [
          if (!isMobile)
            SidebarWidget(
              selectedIndex: _selectedIndex,
              onItemSelected: (i) => setState(() => _selectedIndex = i),
              compact: isTablet,
            ),
          Expanded(
            child: Column(
              children: [
                _TopBar(isMobile: isMobile),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Central Scrollable Dashboard Work Area
                      Expanded(
                        flex: 7,
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: EdgeInsets.all(isMobile ? 12 : 24),
                          child: Column(
                            children: [
                              const TopBannerWidget(),
                              const SizedBox(height: 24),
                              
                              // Fully Fluid Adaptive Mid Grid Layer
                              Flex(
                                direction: isTablet || isMobile ? Axis.vertical : Axis.horizontal,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildAdaptiveBlock(child: const AllProjectsCard(), isStacked: isTablet || isMobile),
                                  if (!isTablet && !isMobile) const SizedBox(width: 20),
                                  if (isTablet || isMobile) const SizedBox(height: 24),
                                  _buildAdaptiveBlock(child: const TopCreatorsCard(), isStacked: isTablet || isMobile),
                                ],
                              ),
                              const SizedBox(height: 24),
                              const PerformanceChartWidget(),
                              
                              // Inline layout configuration logic for Mobile & Tablet viewports
                              if (!isDesktop) ...[
                                const SizedBox(height: 24),
                                const RightPanelWidget(),
                              ]
                            ],
                          ),
                        ),
                      ),
                      
                      // Permanent Desktop Right Anchor Column Panel
                      if (isDesktop) ...[
                        Container(width: 1, color: const Color(0xFFEBF0F6)),
                        Container(
                          width: 340,
                          color: const Color(0xFF041E42),
                          child: const SingleChildScrollView(
                            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                            child: RightPanelWidget(),
                          ),
                        ),
                      ]
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdaptiveBlock({required Widget child, required bool isStacked}) {
    if (isStacked) return SizedBox(width: double.infinity, child: child);
    return Expanded(child: child);
  }
}

// ─── TopBar Header Row (Refactored to handle narrow mobile widths safely) ────
class _TopBar extends StatelessWidget {
  final bool isMobile;
  const _TopBar({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      color: const Color(0xFFF4F6FA),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          if (isMobile) ...[
            Builder(
              builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu, color: Color(0xFF1A1A2E)),
                onPressed: () => Scaffold.of(ctx).openDrawer(),
              ),
            ),
          ] else ...[
            const Text(
              'Home',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.black38),
            ),
          ],
          const Spacer(),
          
          // ─── FIXED SEARCH BAR CAPSULE ───
          Container(
            width: isMobile ? 130 : 260, // 👈 Clean static width adjustments based on responsive mode
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A2E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    style: TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search',
                      hintStyle: TextStyle(color: Colors.white38),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                Icon(Icons.search, color: Colors.white70, size: 16),
                SizedBox(width: 12),
              ],
            ),
          ),
          SizedBox(width: isMobile ? 8 : 16),
          
          if (!isMobile) ...[
            _TopIconBtn(icon: Icons.assignment_outlined),
            const SizedBox(width: 8),
            _TopIconBtn(icon: Icons.notifications_none_outlined, badge: true, badgeColor: Colors.amber),
            const SizedBox(width: 8),
            _TopIconBtn(icon: Icons.power_settings_new_outlined),
            const SizedBox(width: 12),
          ],
          
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.amber.shade600, width: 1.5),
            ),
            child: CircleAvatar(
              radius: isMobile ? 14 : 16, // Scales size cleanly to fit ultra-narrow viewports
              backgroundColor: const Color(0xFFD0D3DC),
              child: Icon(Icons.person, color: Colors.white, size: isMobile ? 16 : 18),
            ),
          ),
        ],
      ),
    );
  }
}
class _TopIconBtn extends StatelessWidget {
  final IconData icon;
  final bool badge;
  final Color badgeColor;

  const _TopIconBtn({required this.icon, this.badge = false, this.badgeColor = Colors.red});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icon, size: 20, color: const Color(0xFF555577)),
        if (badge)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: badgeColor,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFF4F6FA), width: 1),
              ),
            ),
          ),
      ],
    );
  }
}