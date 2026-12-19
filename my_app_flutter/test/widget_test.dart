// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/theme/ridesure_theme.dart';
import 'package:my_app/widgets/common_widgets.dart';

void main() {
  testWidgets('GoSteadyLogo, StatusPill, and MetricCard render cleanly', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: RideSureTheme.light(),
        home: const Scaffold(
          body: Column(
            children: [
              GoSteadyLogo(height: 60),
              StatusPill(
                label: 'LIVE',
                color: RideSureColors.emerald,
                backgroundColor: RideSureColors.emeraldSoft,
              ),
              MetricCard(
                label: 'TrustScore',
                value: '89.5',
                icon: Icons.verified_user_rounded,
                accent: RideSureColors.emerald,
              ),
              RouteCorridorVisual(
                origin: 'Madhapur Metro',
                destination: 'IIIT Hyderabad',
                corridorCode: 'HYD-JUB-IIIT',
                overlapPct: 92,
                distanceKm: 9.4,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('LIVE'), findsOneWidget);
    expect(find.text('TrustScore'), findsOneWidget);
    expect(find.text('89.5'), findsOneWidget);
    expect(find.text('HYD-JUB-IIIT'), findsOneWidget);
    expect(find.text('92% match'), findsOneWidget);
  });
}
