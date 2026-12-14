import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'tracing_settings.zorphy.dart';

@ZorphyValue()
abstract class $TracingSettings {
  List<String> get categories;
  String? get destination;
}
