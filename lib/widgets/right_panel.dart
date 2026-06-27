import 'package:flutter/material.dart';

class RightPanelWidget extends StatelessWidget {
  const RightPanelWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'GENERAL 10:00 AM TO 7:00 PM',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 20),
        const _CalendarWidget(),
        const SizedBox(height: 20),
        const _CelebrationSection(
          title: 'Today Birthday',
          avatarCount: 2,
          total: 2,
          actionLabel: 'Birthday Wishing',
        ),
        const SizedBox(height: 20),
        const _CelebrationSection(
          title: 'Anniversary',
          avatarCount: 3,
          total: 3,
          actionLabel: 'Anniversary Wishing',
        ),
      ],
    );
  }
}

class _CalendarWidget extends StatelessWidget {
  const _CalendarWidget();

  final List<String> days = const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
  final List<int?> dates = const [
    null,
    null,
    null,
    null,
    null,
    null,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    null,
    null,
    null,
    null,
    null,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _MonthYearBtn(label: 'OCT'),
              const SizedBox(width: 12),
              _MonthYearBtn(label: '2023'),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days.map((d) => _DayLabel(d)).toList(),
          ),
          const SizedBox(height: 6),
          ...List.generate(6, (row) {
            final weekDates = dates.sublist(row * 7, (row + 1) * 7);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: weekDates.map((d) {
                  if (d == null) return const SizedBox(width: 32, height: 32);
                  return _DateCell(
                    date: d,
                    isToday: d == 27,
                    isHighlighted: d == 30,
                    isInRange: d >= 27 && d <= 30,
                  );
                }).toList(),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _MonthYearBtn extends StatelessWidget {
  final String label;
  const _MonthYearBtn({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE2E6EE)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Color(0xFF5A607F),
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 14,
            color: Color(0xFF5A607F),
          ),
        ],
      ),
    );
  }
}

class _DayLabel extends StatelessWidget {
  final String label;
  const _DayLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF9AA0B4),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _DateCell extends StatelessWidget {
  final int date;
  final bool isToday;
  final bool isHighlighted;
  final bool isInRange;

  const _DateCell({
    required this.date,
    this.isToday = false,
    this.isHighlighted = false,
    this.isInRange = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = Colors.transparent;
    Color textColor = const Color(0xFF2D3142);

    if (isHighlighted) {
      bgColor = const Color(0xFF635BEE);
      textColor = Colors.white;
    } else if (isToday) {
      bgColor = const Color(0xFFE84E6E);
      textColor = Colors.white;
    } else if (isInRange) {
      bgColor = const Color(0xFFEEECFF);
      textColor = const Color(0xFF635BEE);
    }

    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      child: Center(
        child: Text(
          '$date',
          style: TextStyle(
            fontSize: 11,
            color: textColor,
            fontWeight: isToday || isHighlighted
                ? FontWeight.bold
                : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _CelebrationSection extends StatelessWidget {
  final String title;
  final int avatarCount;
  final int total;
  final String actionLabel;

  const _CelebrationSection({
    required this.title,
    required this.avatarCount,
    required this.total,
    required this.actionLabel,
  });

  static const List<Color> avatarGradients = [
    Color(0xFFE5989B),
    Color(0xFFB5E2FA),
    Color(0xFFEDDCD2),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        // 👈 FIXED: Using a solid deep navy/indigo shade instead of a transparent opacity mask
        color: const Color(0xFF21213E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 14),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.star, color: Colors.amber, size: 14),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Avatars Row Track
          SizedBox(
            height: 38,
            width: double.infinity,
            child: Stack(
              children: List.generate(avatarCount, (i) {
                return Positioned(
                  left: i * 24.0,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: avatarGradients[i % avatarGradients.length],
                      // 👈 FIXED: Matches the inner container background so borders blend smoothly everywhere
                      border: Border.all(
                        color: const Color(0xFF21213E),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.face_outlined,
                      size: 20,
                      color: Color(0xFF21213E),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 14),

          // Total Stats Counter Row
          Row(
            children: [
              const Text(
                'Total',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 12),
              Container(height: 14, width: 1.5, color: Colors.white24),
              const SizedBox(width: 12),
              Text(
                '$total',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Button Container CTA
          Container(
            width: double.infinity,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                colors: [Color(0xFF9E7CFA), Color(0xFF7446F6)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.send, size: 14, color: Colors.white),
              label: Text(
                actionLabel,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
