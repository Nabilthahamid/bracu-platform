import 'package:bracu_platform/core/errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  DataFailure map(String code) =>
      mapDataError(PostgrestException(message: 'x', code: code));

  test('permission', () => expect(map('42501'), DataFailure.permissionDenied));
  test('not found', () {
    expect(map('P0002'), DataFailure.notFound);
    expect(map('PGRST116'), DataFailure.notFound);
  });
  test('invalid input', () {
    for (final c in ['23514', '23502', '22023', '23505']) {
      expect(map(c), DataFailure.invalidInput, reason: c);
    }
  });
  test(
    'other database error is unknown',
    () => expect(map('XX000'), DataFailure.unknown),
  );
  test('network', () {
    expect(
      mapDataError(AuthRetryableFetchException(message: 'offline')),
      DataFailure.network,
    );
    expect(
      mapDataError(Exception('SocketException: failed')),
      DataFailure.network,
    );
  });
  test('wrapDataError keeps an existing DataException', () {
    const e = DataException(DataFailure.notFound);
    expect(identical(wrapDataError(e), e), isTrue);
    expect(wrapDataError(StateError('x')).failure, DataFailure.unknown);
  });
}
