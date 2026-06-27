import 'package:flutter/material.dart';

class TopCreatorsCard extends StatelessWidget {
  const TopCreatorsCard({super.key});

  static const _creators = [
    {'name': '@maddison_c21', 'artworks': '9821', 'rating': 0.85},
    {'name': '@karl.will02', 'artworks': '7032', 'rating': 0.65},
    {'name': '@maddison_c21', 'artworks': '9821', 'rating': 0.85},
    {'name': '@maddison_c21', 'artworks': '9821', 'rating': 0.75},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E), // 👈 Reverted to Navy Blue
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Top Creators',
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                flex: 5,
                child: Text('Name', style: TextStyle(color: Color(0xFF8888AA), fontSize: 11, fontWeight: FontWeight.w600)),
              ),
              Expanded(
                flex: 3,
                child: Text('Artworks', style: TextStyle(color: Color(0xFF8888AA), fontSize: 11, fontWeight: FontWeight.w600)),
              ),
              Expanded(
                flex: 4,
                child: Text('Rating', style: TextStyle(color: Color(0xFF8888AA), fontSize: 11, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(color: Color(0xFF2A2A44), height: 1),
          const SizedBox(height: 12),
          ..._creators.map((c) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 15,
                            backgroundColor: Color(0xFF3A3A5C),
                            child: Icon(Icons.person, size: 16, color: Colors.white54),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              c['name'] as String,
                              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        c['artworks'] as String,
                        style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: LinearProgressIndicator(
                        value: c['rating'] as double,
                        backgroundColor: const Color(0xFF2A2A44),
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF8B78F0)),
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}