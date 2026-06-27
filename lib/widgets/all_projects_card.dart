import 'package:flutter/material.dart';

class AllProjectsCard extends StatelessWidget {
  const AllProjectsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E), // 👈 Reverted back to signature dark navy
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'All Projects',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          const _ProjectTile(
            title: 'Technology behind the Blockchain',
            subtitle: 'Project #1  •  See project details',
            highlighted: true,
          ),
          const SizedBox(height: 12),
          const _ProjectTile(
            title: 'Technology behind the Blockchain',
            subtitle: 'Project #1  •  See project details',
          ),
          const SizedBox(height: 12),
          const _ProjectTile(
            title: 'Technology behind the Blockchain',
            subtitle: 'Project #1  •  See project details',
          ),
        ],
      ),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool highlighted;

  const _ProjectTile({required this.title, required this.subtitle, this.highlighted = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: highlighted ? const Color(0xFFE84E6E) : const Color(0xFF252542), // High contrast surfaces
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: highlighted ? Colors.white.withOpacity(0.2) : const Color(0xFF3A3A5C),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.view_in_ar_outlined,
              color: highlighted ? Colors.white : const Color(0xFF4ACFE6),
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 11, color: highlighted ? Colors.white70 : const Color(0xFF8888AA)),
                    children: [
                      const TextSpan(text: 'Project #1   •   '),
                      TextSpan(
                        text: 'See project details',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: highlighted ? Colors.white : const Color(0xFFE84E6E),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            Icons.edit_outlined,
            size: 16,
            color: highlighted ? Colors.white : const Color(0xFF8888AA),
          ),
        ],
      ),
    );
  }
}