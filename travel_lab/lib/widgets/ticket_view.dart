import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../app_styles.dart';
import '../travel_data.dart';
import 'common.dart';

class TicketView extends StatelessWidget {
  const TicketView({super.key, required this.flight, this.onTap, this.detailed = false});
  final Flight flight;
  final VoidCallback? onTap;
  final bool detailed;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18);
    final header = detailed ? Colors.white : AppStyles.deep;
    final title = detailed ? AppStyles.deep : Colors.white;
    final caption = detailed ? AppStyles.muted : const Color(0xFFD7ECE5);
    return Semantics(
      button: onTap != null,
      child: Material(
        color: detailed ? AppStyles.honey : AppStyles.mint,
        borderRadius: radius, clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap, child: Column(mainAxisSize: MainAxisSize.min, children: [
            Ink(
              color: header,
              child: Padding(padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                child: Row(children: [
                  Expanded(flex: 3, child: _Airport(code: flight.from, title: title, caption: caption)),
                  Expanded(flex: 2, child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Stack(alignment: Alignment.center, children: [
                      TicketDashes(color: detailed ? AppStyles.teal : const Color(0xFFA4D4C8)),
                      ColoredBox(color: header, child: Transform.rotate(
                        angle: math.pi / 2, child: Icon(Icons.flight, size: 20, color: title),
                      )),
                    ]),
                    const SizedBox(height: 4),
                    Text(flight.duration, textAlign: TextAlign.center,
                      style: TextStyle(color: title, fontSize: 11)),
                  ])),
                  Expanded(flex: 3, child: _Airport(code: flight.to, title: title, caption: caption, end: true)),
                ]),
              ),
            ),
            SizedBox(height: 16, child: Stack(alignment: Alignment.center, children: [
              const Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                child: TicketDashes(color: Color(0xFF87A69F))),
              for (final left in [true, false])
                Positioned(left: left ? -6 : null, right: left ? null : -6, child: Container(
                  width: 12, height: 12,
                  decoration: const BoxDecoration(color: AppStyles.paper, shape: BoxShape.circle),
                )),
            ])),
            Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 12), child: Row(
              crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(flex: 3, child: InfoField('Date', flight.date)),
                Expanded(flex: 2, child: InfoField('Departs', flight.departs)),
                Expanded(flex: 2, child: InfoField('Flight', flight.number)),
              ],
            )),
          ]),
        ),
      ),
    );
  }
}

class _Airport extends StatelessWidget {
  const _Airport({required this.code, required this.title, required this.caption, this.end = false});
  final String code;
  final Color title, caption;
  final bool end;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
    children: [
      Text(code, style: TextStyle(
        fontSize: 26, fontWeight: FontWeight.bold, color: title, letterSpacing: 1.2)),
      Text(airportCities[code] ?? code, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: TextStyle(color: caption, fontSize: 12)),
    ],
  );
}

class TicketDashes extends StatelessWidget {
  const TicketDashes({super.key, required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final count = (constraints.maxWidth / 8).floor();
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      for (var i = 0; i < count; i++) SizedBox(width: 4, height: 1, child: ColoredBox(color: color)),
    ]);
  });
}
