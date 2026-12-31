import 'package:material_ui/material_ui.dart';
import 'package:note_app/service/auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'env.dart';

import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final env = Env.create();

  await Supabase.initialize(
    url: env.supabaseUrl,
    publishableKey: env.supabaseKey,
  );

  await SentryFlutter.init((options) {
    options.dsn = env.sentryDsn;
    // Adds request headers and IP for users, for more info visit:
    // https://docs.sentry.io/platforms/dart/guides/flutter/data-management/data-collected/
    options.sendDefaultPii = true;
    // Set tracesSampleRate to 1.0 to capture 100% of traces.
    // We recommend adjusting this value in production.
    options.tracesSampleRate = 1.0;
    // Configure Session Replay
    options.replay.sessionSampleRate = 0.1;
    options.replay.onErrorSampleRate = 1.0;
  }, appRunner: () => runApp(SentryWidget(child: const MainApp())));
  if (kDebugMode) {
    // Sends a sample error in debug builds. Remove these lines after confirming that your Sentry integration is working.
    await Sentry.captureException(StateError('This is a sample exception.'));
  }
}

final supabase = Supabase.instance.client;

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  AuthSupa().signUp("user@example.com", "passwe4ord");
                },
                child: Text('add',style: TextStyle() ),
              ),
            ),
            Text(supabase.auth.currentUser?.email ?? "no user"),
          ],
        ),
      ),
    );
  }
}
