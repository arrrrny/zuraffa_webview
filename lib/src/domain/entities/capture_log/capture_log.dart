import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/captured_exchange/captured_exchange.dart';

part 'capture_log.zorphy.dart';

@ZorphyValue()
abstract class $CaptureLog {
  List<CapturedExchange> get exchanges;
}
