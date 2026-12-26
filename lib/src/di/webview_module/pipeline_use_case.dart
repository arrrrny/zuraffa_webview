part of '../webview_module.dart';

/// Runs a use case through its [ZfaPipeline] onion.
///
/// [ZfaUseCase.call] already owns the cancellation checkpoint and the
/// typed-failure boundary, so [execute] only has to unwrap the pipeline's
/// [Result] back into the value-or-throw shape the base class expects.
final class _PipelineUseCase<I extends ZorphyIntentBase, O>
    extends ZfaUseCase<I, O> {
  _PipelineUseCase(this._pipeline, this._inner);

  final ZfaPipeline<I, O> _pipeline;
  final ZfaUseCase<I, O> _inner;

  @override
  Future<O> execute(I intent, ZfaContext ctx) async {
    final result = await _pipeline.run(
      intent,
      ctx,
      handler: (input, context) => _inner.call(input, context),
    );
    return result.fold((value) => value, (failure) => throw failure);
  }
}
