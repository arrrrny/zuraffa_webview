/// The process-wide headless WebView pool, as presentation reads it.
///
/// It is the settings surface of the pool: the live-instance cap and how many
/// views are live. Admission itself is the platform adapter's concern, so this
/// port names none of it.
abstract interface class HeadlessViewPoolPort {
  /// The live-instance cap; it is never below one.
  int get maxLiveInstances;

  /// Sets the cap.
  ///
  /// A pool refuses a change while views are registered or a value below one.
  set maxLiveInstances(int value);

  /// The number of live headless views.
  int get liveCount;

  /// The number of headless views waiting for a live slot.
  int get queuedCount;
}
