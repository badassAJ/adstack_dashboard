import 'package:flutter/material.dart';

class SidebarWidget extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final bool compact;

  const SidebarWidget({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: compact ? 76 : 240,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Color(0xFFEBF0F6))),
      ),
      child: Column(
        children: [
          // Logo Block Header
          Container(
            height: 72,
            padding: EdgeInsets.symmetric(horizontal: compact ? 0 : 20),
            child: Row(
              mainAxisAlignment: compact ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                _LogoMark(),
                if (!compact) ...[
                  const SizedBox(width: 12),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Ad',
                          style: TextStyle(
                            color: Color(0xFFE84E6E),
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                        TextSpan(
                          text: 'stacks',
                          style: TextStyle(
                            color: Color(0xFF1A1A2E),
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFEBF0F6)),

          // Profile Node Card Section
          if (!compact)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.amber.shade600, width: 2),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(2.0),
                      child: CircleAvatar(
                        backgroundColor: Color(0xFFD0D3DC),
                        child: Icon(Icons.person, size: 40, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Pooja Mishra',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFD0D6E2)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Admin',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7A8095),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (!compact) const Divider(height: 1, color: Color(0xFFEBF0F6)),

          // Navigation list elements stack
          const SizedBox(height: 16),
          _NavItem(
            icon: Icons.home_filled,
            label: 'Home',
            selected: selectedIndex == 0,
            onTap: () => onItemSelected(0),
            compact: compact,
          ),
          _NavItem(
            icon: Icons.people_alt_outlined,
            label: 'Employees',
            selected: selectedIndex == 1,
            onTap: () => onItemSelected(1),
            compact: compact,
          ),
          _NavItem(
            icon: Icons.assignment_turned_in_outlined,
            label: 'Attendance',
            selected: selectedIndex == 2,
            onTap: () => onItemSelected(2),
            compact: compact,
          ),
          _NavItem(
            icon: Icons.insert_chart_outlined_rounded,
            label: 'Summary',
            selected: selectedIndex == 3,
            onTap: () => onItemSelected(3),
            compact: compact,
          ),
          _NavItem(
            icon: Icons.info_outline_rounded,
            label: 'Information',
            selected: selectedIndex == 4,
            onTap: () => onItemSelected(4),
            compact: compact,
          ),

          // Workspace Group
          if (!compact) ...[
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'WORKSPACES',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF9AA0B4),
                      letterSpacing: 1.0,
                    ),
                  ),
                  Icon(Icons.add, size: 18, color: Color(0xFF9AA0B4)),
                ],
              ),
            ),
            const _WorkspaceItem(label: 'Adstacks'),
            const _WorkspaceItem(label: 'Finance'),
          ],

          const Spacer(),
          _NavItem(
            icon: Icons.settings_outlined,
            label: 'Setting',
            selected: false,
            onTap: () {},
            compact: compact,
          ),
          _NavItem(
            icon: Icons.logout_rounded,
            label: 'Logout',
            selected: false,
            onTap: () {},
            compact: compact,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Center(
        child: Text(
          'AS',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 0 : 24,
            vertical: 6,
          ),
          child: Row(
            mainAxisAlignment: compact ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFF1A1A2E) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: selected ? Colors.white : const Color(0xFF7A8095),
                ),
              ),
              if (!compact) ...[
                const SizedBox(width: 14),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                    color: selected ? const Color(0xFF1A1A2E) : const Color(0xFF5A607F),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkspaceItem extends StatelessWidget {
  final String label;
  const _WorkspaceItem({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF4A4E69),
              fontWeight: FontWeight.w600,
            ),
          ),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: Color(0xFF7A8095)),
        ],
      ),
    );
  }
}