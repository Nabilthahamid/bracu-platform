import 'package:supabase_flutter/supabase_flutter.dart';

/// Reasons a data call can fail. Views turn these into translated text.
enum DataFailure { permissionDenied, notFound, invalidInput, network, unknown }

class DataException implements Exception {
  const DataException(this.failure, [this.detail]);
  final DataFailure failure;

  /// Raw server message, for logs and mapping only. Never shown to the user.
  final String? detail;

  @override
  String toString() => 'DataException($failure, $detail)';
}

/// Maps a Supabase/Postgres error to a [DataFailure]. Pure, so it can be unit tested.
DataFailure mapDataError(Object error) {
  if (error is DataException) return error.failure;
  if (error is PostgrestException) {
    switch (error.code) {
      case '42501':
        return DataFailure.permissionDenied;
      case 'P0002':
      case 'PGRST116':
        return DataFailure.notFound;
      case '23514': // check violation
      case '23502': // not null
      case '22023':
      case '23505': // unique
        return DataFailure.invalidInput;
    }
    return DataFailure.unknown;
  }
  if (error is AuthRetryableFetchException) return DataFailure.network;
  final text = error.toString();
  if (text.contains('SocketException') || text.contains('ClientException')) {
    return DataFailure.network;
  }
  return DataFailure.unknown;
}

DataException wrapDataError(Object error) => error is DataException
    ? error
    : DataException(mapDataError(error), error.toString());
