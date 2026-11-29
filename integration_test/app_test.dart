// App journeys of `test/app/` replayed on a device (#473): real Android
// engine, rendering, Isar native library and file system, with the same
// fake TMDB and faked plugins as on the host.
//
//   flutter test integration_test/app_test.dart -d <device id>
//
// Runs nightly on an Android emulator (`.github/workflows/nightly.yml`).
// Under this runner the clock is real: waits in the journeys take real time.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/app/journeys/discover_add_test.dart' as discover_add;
import '../test/app/journeys/export_import_test.dart' as export_import;
import '../test/app/journeys/first_launch_test.dart' as first_launch;
import '../test/app/journeys/lists_test.dart' as lists;
import '../test/app/journeys/movie_seen_test.dart' as movie_seen;
import '../test/app/journeys/offline_errors_test.dart' as offline_errors;
import '../test/app/journeys/series_test.dart' as series;
import '../test/app/journeys/swipe_test.dart' as swipe;
import '../test/app/journeys/together_test.dart' as together;
import 'fixtures.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  _installFixtures();

  group('first launch', first_launch.main);
  group('discover and add', discover_add.main);
  group('movie seen', movie_seen.main);
  group('series', series.main);
  group('swipe', swipe.main);
  group('lists', lists.main);
  group('export and import', export_import.main);
  group('together', together.main);
  group('offline and errors', offline_errors.main);
}

/// The journeys read `test/fixtures/` relative to the working directory, as
/// `flutter test` runs them from the package root. A device has no package
/// checkout: write the embedded copies into a scratch directory and work from
/// there (the harness also puts its scratch databases under it).
void _installFixtures() {
  final root = Directory.systemTemp.createTempSync('mediavore_it_');
  for (final MapEntry(:key, :value) in embeddedFixtures.entries) {
    File('${root.path}/test/fixtures/$key')
      ..createSync(recursive: true)
      ..writeAsBytesSync(base64Decode(value));
  }
  Directory.current = root;
}
