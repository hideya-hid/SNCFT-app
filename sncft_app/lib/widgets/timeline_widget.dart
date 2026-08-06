import 'package:flutter/material.dart';
import '../models/station.dart';

class TimelineWidget extends StatelessWidget {
  final List<Station> stations;
  final ScrollController scrollController;

  const TimelineWidget(
      {super.key, required this.stations, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(20),
      itemCount: stations.length,
      itemBuilder: (context, index) {
        final station = stations[index];
        return IntrinsicHeight(
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: station.isTerminus
                          ? const Color(0xFFF59E0B)
                          : const Color(0xFF475569),
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: const Color(0xFF0B0F19), width: 2),
                    ),
                  ),
                  if (index != stations.length - 1)
                    Expanded(
                      child: Container(
                        width: 2,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        station.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 14),
                      ),
                      Text(
                        station.nameAr,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
