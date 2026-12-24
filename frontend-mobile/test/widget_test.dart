import 'package:bright_ideas_mobile/app.dart';
import 'package:bright_ideas_mobile/services/api_client.dart';
import 'package:bright_ideas_mobile/services/bright_ideas_api.dart';
import 'package:bright_ideas_mobile/services/message_stream.dart';
import 'package:bright_ideas_mobile/services/token_store.dart';
import 'package:bright_ideas_mobile/state/feed_controller.dart';
import 'package:bright_ideas_mobile/state/saved_controller.dart';
import 'package:bright_ideas_mobile/state/session_controller.dart';
import 'package:bright_ideas_mobile/state/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Bright Ideas app renders', (WidgetTester tester) async {
    final tokens = MemoryTokenStore();
    final client = ApiClient(baseUrl: 'http://api.test/api', tokens: tokens);
    final api = BrightIdeasApi(client);
    final session = SessionController(api, tokens);
    final feed = FeedController(api);
    final saved = SavedController(api);
    final settings = SettingsController();
    final stream = MessageStream(api);

    await tester.pumpWidget(BrightIdeasApp(
      api: api,
      session: session,
      feed: feed,
      saved: saved,
      settings: settings,
      stream: stream,
    ));

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
