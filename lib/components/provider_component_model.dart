import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'provider_component_widget.dart' show ProviderComponentWidget;
import 'package:flutter/material.dart';

class ProviderComponentModel extends FlutterFlowModel<ProviderComponentWidget> {
  ///  Local state fields for this component.

  int? loading = 1;

  /// Query cache managers for this widget.

  final _providerCacheManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> providerCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _providerCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearProviderCacheCache() => _providerCacheManager.clear();
  void clearProviderCacheCacheKey(String? uniqueKey) =>
      _providerCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearProviderCacheCache();
  }
}
