
import 'package:flutter_test/flutter_test.dart';
import 'package:movie_explorer/main.dart';

void main() {
  testWidgets('Movie Explorer loads successfully', (WidgetTester tester) async {

    await tester.pumpWidget(MovieApp());

    expect(find.text('MOVIE EXPLORER'), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Trending Movies'), findsOneWidget);

  });
}
