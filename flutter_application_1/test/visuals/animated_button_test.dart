import 'package:flutter_application_1/visuals/customWidgets/animations/animatedButton.dart';
import 'package:flutter_application_1/visuals/customWidgets/animations/menu_icon_animation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows the progress animation before handling the tap', (
    tester,
  ) async {
    var pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AnimatedImageButton(
            name: 'progress',
            imagePath: 'lib/assets/images/mainMenu/progress.png',
            onPressed: () => pressed = true,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pump();

    expect(find.byType(MenuIconAnimation), findsOneWidget);
    expect(pressed, isFalse);

    await tester.pump(const Duration(milliseconds: 449));
    expect(pressed, isFalse);

    await tester.pumpAndSettle();
    expect(pressed, isTrue);
  });

  testWidgets('skips the animation when reduced motion is enabled', (
    tester,
  ) async {
    var pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: AnimatedImageButton(
              name: 'progress',
              imagePath: 'lib/assets/images/mainMenu/progress.png',
              onPressed: () => pressed = true,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pump();

    expect(pressed, isTrue);
    expect(find.byType(MenuIconAnimation), findsNothing);
  });
}
