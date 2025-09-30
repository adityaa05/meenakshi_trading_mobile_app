import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../shared/utility/utils.dart';

class Observers extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    debugLog('''
{
  "provider": "${provider.name ?? provider.runtimeType}",
  "previous_value":"$previousValue",
  "newValue": "$newValue"
}''');
  }

  @override
  void didDisposeProvider(ProviderBase provider, ProviderContainer container) {
    debugLog('''
{
  "provider": "${provider.name ?? provider.runtimeType}",
  "newValue": "disposed"
}''');

    super.didDisposeProvider(provider, container);
  }
}
