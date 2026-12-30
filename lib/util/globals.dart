import 'package:audioplayers/audioplayers.dart';
import 'package:pocket_scat/util/file_sharer.dart';
import 'package:pocket_scat/util/location_source.dart';
import 'package:pocket_scat/util/location_tracker.dart';
import 'package:pocket_scat/util/quote.dart';
import 'package:pocket_scat/util/simulated_location_source.dart';

const APP_NAME = 'Kölner Zoo - Tierstimmen';

FileSharer fileSharer = FileSharer();
AudioPlayer audioPlayer = AudioPlayer();
LocationTracker locationTracker = LocationTracker(
  const bool.fromEnvironment('SIMULATE_LOCATION') ? const SimulatedLocationSource() : const DeviceLocationSource(),
);
Quote? quoteBeingShared;
