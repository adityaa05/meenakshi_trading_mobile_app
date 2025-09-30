import 'package:freezed_annotation/freezed_annotation.dart';

import '../../exceptions/http_exception.dart';

part 'network_state.freezed.dart';

@freezed
abstract class NetworkState<T> with _$NetworkState {
  const factory NetworkState.initial() = Initial<T>;
  const factory NetworkState.loading() = Loading<T>;
  const factory NetworkState.failure(AppException exception) = Failure<T>;
  const factory NetworkState.success(T data) = Success<T>;
}
