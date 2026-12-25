import 'package:test/test.dart';

// The engine is shared with the app, so it is imported by path.
// ignore: avoid_relative_lib_imports
import '../../lib/features/network/mock/mock_engine.dart';

void main() {
  late DateTime now;
  late GrouportEngine engine;

  setUp(() {
    now = DateTime(2026, 12, 25, 18);
    engine = GrouportEngine(clock: () => now);
  });

  String login(String phone) {
    final r = engine.handle('POST', '/login', {
      'phone': phone,
      'password': '12345678',
    });
    expect(r.body['code'], 200);
    return r.body['response']['api_token'] as String;
  }

  test('login keeps the original user shape', () {
    final r = engine.handle('POST', '/login', {
      'phone': '+963944000222',
      'password': '12345678',
    });
    final user = r.body['response'] as Map;
    expect(user['roles'][0]['name'], 'driver');
    expect(user['balance']['amount'], isA<int>());
    expect(user['api_token'], isNotEmpty);
  });

  test('wrong password answers code 404, existing phone on register 403', () {
    expect(
      engine.handle('POST', '/login', {
        'phone': '+963944000111',
        'password': 'x',
      }).body['code'],
      404,
    );
    expect(
      engine.handle('POST', '/register', {
        'phone': '+963944000111',
        'name': 'A',
        'password': '123456',
        'type': 'customer',
      }).body['code'],
      403,
    );
  });

  test('unknown token answers HTTP 401', () {
    expect(
      engine.handle('GET', '/get-city-destinations', {}, token: 'nope').status,
      401,
    );
  });

  test('customer flow: request, drivers, confirm notification', () {
    final token = login('+963944000111');
    final places =
        engine
                .handle('GET', '/get-city-destinations', {}, token: token)
                .body['response']
            as List;
    expect(places.length, 8);
    expect(places.first['latitude'], isA<String>());

    final req = engine.handle('POST', '/create-trip-request', {
      'latitude': 33.51,
      'longitude': 36.28,
      'destination_id': 3,
    }, token: token);
    expect(req.body['response'], isA<List>());

    final drivers =
        engine.handle('GET', '/get-drivers', {}, token: token).body['response']
            as List;
    expect(drivers, isNotEmpty);
    expect(drivers.first['driver']['name'], isNotEmpty);

    engine.handle('POST', '/send-confirm-to-driver', {
      'trip_id': drivers.first['id'],
    }, token: token);
    expect(
      engine
          .handle('GET', '/pull-notifications', {}, token: token)
          .body['response'],
      isEmpty,
    );
    now = now.add(const Duration(seconds: 5));
    final events =
        engine
                .handle('GET', '/pull-notifications', {}, token: token)
                .body['response']
            as List;
    expect(events.single['data']['confirm_result'], '1');

    expect(
      engine.handle('POST', '/drop-from-trip', {
        'trip_id': drivers.first['id'],
      }, token: token).body['code'],
      200,
    );
    expect(
      engine.handle('POST', '/rate-driver', {
        'driver_user_id': drivers.first['driver']['id'],
        'amount': 20,
        'stars': 5,
      }, token: token).body['code'],
      200,
    );
  });

  test('driver flow: trip, requests, path, drops and ratings', () {
    final token = login('+963944000222');
    final trip = engine.handle('POST', '/create-trip', {
      'latitude': 33.51,
      'longitude': 36.28,
      'destination_id': 5,
    }, token: token);
    expect(trip.body['response']['id'], isA<int>());

    now = now.add(const Duration(seconds: 10));
    final requests =
        engine
                .handle('GET', '/pull-notifications', {}, token: token)
                .body['response']
            as List;
    expect(requests.length, 2);
    for (final r in requests) {
      expect(r['data']['customer_request'], contains('tripVsTripRequest'));
    }
    final id = RegExp(r'"tripVsTripRequest":\{"id":(\d+)')
        .firstMatch(requests.first['data']['customer_request'] as String)!
        .group(1);
    expect(
      engine.handle('POST', '/accept-customer-confirm', {
        'tripVsTripRequestId': int.parse(id!),
      }, token: token).body['code'],
      200,
    );

    final path =
        engine
                .handle('GET', '/get-trip-destinations-path', {}, token: token)
                .body['response']
            as List;
    expect(path, isNotEmpty);

    now = now.add(const Duration(seconds: 30));
    final rideEvents =
        engine
                .handle('GET', '/pull-notifications', {}, token: token)
                .body['response']
            as List;
    expect(
      rideEvents.any((e) => (e['data'] as Map).containsKey('drop_user_phone')),
      isTrue,
    );
    expect(
      rideEvents.any((e) => (e['data'] as Map).containsKey('rating_result')),
      isTrue,
    );

    final history =
        engine
                .handle('GET', '/get-trips-history', {}, token: token)
                .body['response']
            as List;
    expect(history.length, greaterThan(5));
  });

  test('names follow Accept-Language', () {
    final token = login('+963944000111');
    final ar =
        engine
                .handle(
                  'GET',
                  '/get-city-destinations',
                  {},
                  token: token,
                  lang: 'ar',
                )
                .body['response']
            as List;
    expect(ar.first['name'], 'ساحة الأمويين');
  });
}
