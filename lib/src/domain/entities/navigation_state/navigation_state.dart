import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'navigation_state.zorphy.dart';

@ZorphyValue()
abstract class $NavigationState {
  Uri? get url;
  String? get title;
  bool get isLoading;
  double get progress;
  bool get canGoBack;
  bool get canGoForward;
}
