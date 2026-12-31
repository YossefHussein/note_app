# note_app

A new Flutter project.

## Environment configuration

1. Copy `.env.example` to `.env` and replace its values with your Supabase project URL, **publishable** key, and Sentry DSN.
2. Copy `lib/env.example.dart` to `lib/env.dart` and change its part directive to `part 'env.g.dart';`.
3. Generate the encrypted environment values and a temporary key file:

   ```powershell
   dart run build_runner clean
   dart run build_runner build --define flutter_secure_dotenv_generator:flutter_secure_dotenv=OUTPUT_FILE=encryption_key.json
   ```

4. Copy `ENCRYPTION_KEY` and `IV` from `encryption_key.json` into the matching constants in `lib/env.dart`, then delete `encryption_key.json`. Do not commit `lib/env.dart`, `.env`, or the key file.
5. Whenever `.env` changes, run the same generation command again, copy the new key and IV into `lib/env.dart`, and delete the temporary JSON file:

   ```powershell
   dart run build_runner clean
   dart run build_runner build --define flutter_secure_dotenv_generator:flutter_secure_dotenv=OUTPUT_FILE=encryption_key.json
   ```

The Supabase publishable key and Sentry DSN are intended for client apps. A DSN is a public client identifier, not a server-side secret. Protect data with Supabase Row Level Security and never put a Supabase secret/service-role key in a Flutter app. The encryption key is embedded in the compiled client too, so this package does not provide server-grade secrecy for client-side values.
