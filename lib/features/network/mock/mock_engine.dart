// Grouport demo backend engine.
//
// Pure Dart (no Flutter imports) so the very same logic runs inside the app
// (through a Dio interceptor) and as a standalone HTTP server in `backend/`.
// It answers the original Grouport API with the original JSON shapes:
// every reply is `{ "code": 200, "response": ... }`, failures keep HTTP 200
// with another `code`, and an unknown token answers HTTP 401.
//
// Push notifications (Firebase in the original app) are simulated: the engine
// queues FCM-style data messages for each user, and the app collects the due
// ones from `GET /pull-notifications`.

import 'dart:convert';
import 'dart:math' as math;

class EngineReply {
  const EngineReply(this.status, this.body);
  final int status;
  final Map<String, dynamic> body;
}

class _Place {
  const _Place(this.id, this.names, this.lat, this.lng);
  final int id;
  final Map<String, String> names;
  final double lat;
  final double lng;
}

class _Car {
  const _Car(this.models, this.colors, this.number);
  final Map<String, String> models;
  final Map<String, String> colors;
  final String number;
}

class _User {
  _User({
    required this.id,
    required this.names,
    required this.phone,
    required this.password,
    required this.type,
    required this.balance,
    this.car,
    this.rating = 4.8,
    this.rides = 0,
  });

  final int id;
  final Map<String, String> names;
  final String phone;
  final String password;
  final String type;
  int balance;
  final _Car? car;
  double rating;
  int rides;
  String? token;
  int? lastRequestDestination;
  double lat = GrouportEngine.demoLat;
  double lng = GrouportEngine.demoLng;
}

class _Trip {
  _Trip({
    required this.id,
    required this.driver,
    required this.destination,
    required this.lat,
    required this.lng,
    required this.createdAt,
    this.seats = 4,
  });

  final int id;
  final _User driver;
  final _Place destination;
  final double lat;
  final double lng;
  final DateTime createdAt;
  final int seats;
  int status = 0;
  final List<_Request> accepted = [];
}

class _Request {
  _Request({
    required this.id,
    required this.trip,
    required this.passenger,
    required this.destination,
  });

  final int id;
  final _Trip trip;
  final _User passenger;
  final _Place destination;
  bool accepted = false;
}

class _Event {
  _Event(this.at, this.data);
  final DateTime at;
  final Map<String, String> data;
}

class GrouportEngine {
  GrouportEngine({DateTime Function()? clock, int seed = 7})
    : now = clock ?? DateTime.now,
      _random = math.Random(seed) {
    _seed();
  }

  /// Where the demo user "stands": near Umayyad Square, Damascus.
  static const double demoLat = 33.5112;
  static const double demoLng = 36.2795;

  /// Clock used to decide when queued notifications are due.
  DateTime Function() now;

  final math.Random _random;
  final Map<int, _User> _users = {};
  final List<_Place> _places = [];
  final Map<int, _Trip> _trips = {};
  final Map<int, _Request> _requests = {};
  final Map<int, List<_Event>> _inbox = {};
  final Map<int, List<Map<String, dynamic>>> _history = {};
  int _nextUser = 100;
  int _nextTrip = 300;
  int _nextRequest = 900;

  // ---------------------------------------------------------------------------
  // seed data

  void _seed() {
    _places.addAll(const [
      _Place(
        1,
        {
          'en': 'Umayyad Square',
          'ar': 'ساحة الأمويين',
          'de': 'Umayyaden-Platz',
        },
        33.5131,
        36.2764,
      ),
      _Place(
        2,
        {'en': 'Mazzeh', 'ar': 'المزة', 'de': 'Mazzeh'},
        33.5027,
        36.2463,
      ),
      _Place(
        3,
        {'en': 'Bab Touma', 'ar': 'باب توما', 'de': 'Bab Touma'},
        33.5139,
        36.3166,
      ),
      _Place(
        4,
        {'en': 'Malki', 'ar': 'المالكي', 'de': 'Malki'},
        33.5226,
        36.2829,
      ),
      _Place(
        5,
        {'en': 'Jaramana', 'ar': 'جرمانا', 'de': 'Dscharamana'},
        33.4871,
        36.3462,
      ),
      _Place(
        6,
        {'en': 'Dummar', 'ar': 'دمّر', 'de': 'Dummar'},
        33.5331,
        36.2311,
      ),
      _Place(
        7,
        {'en': 'Hamidiyeh Souq', 'ar': 'سوق الحميدية', 'de': 'Hamidiyya-Suk'},
        33.5110,
        36.3031,
      ),
      _Place(
        8,
        {'en': 'Kafr Sousa', 'ar': 'كفرسوسة', 'de': 'Kafr Sousa'},
        33.4981,
        36.2681,
      ),
    ]);

    _add(
      _User(
        id: 1,
        names: const {
          'en': 'Lina Haddad',
          'ar': 'لينا حداد',
          'de': 'Lina Haddad',
        },
        phone: '+963944000111',
        password: '12345678',
        type: 'customer',
        balance: 140,
        rides: 23,
      ),
    );
    _add(
      _User(
        id: 2,
        names: const {
          'en': 'Omar Khalil',
          'ar': 'عمر خليل',
          'de': 'Omar Khalil',
        },
        phone: '+963944000222',
        password: '12345678',
        type: 'driver',
        balance: 860,
        rides: 148,
        rating: 4.9,
        car: const _Car(
          {'en': 'Kia Rio', 'ar': 'كيا ريو', 'de': 'Kia Rio'},
          {'en': 'Pearl white', 'ar': 'أبيض لؤلؤي', 'de': 'Perlweiß'},
          '21457',
        ),
      ),
    );

    const drivers = [
      [
        {'en': 'Rami Saleh', 'ar': 'رامي صالح', 'de': 'Rami Saleh'},
        {
          'en': 'Hyundai Elantra',
          'ar': 'هيونداي إلنترا',
          'de': 'Hyundai Elantra',
        },
        {'en': 'Graphite', 'ar': 'رمادي غامق', 'de': 'Graphit'},
        '33018',
        4.9,
      ],
      [
        {'en': 'Nour Aziz', 'ar': 'نور عزيز', 'de': 'Nour Aziz'},
        {'en': 'Toyota Corolla', 'ar': 'تويوتا كورولا', 'de': 'Toyota Corolla'},
        {'en': 'Silver', 'ar': 'فضي', 'de': 'Silber'},
        '45702',
        4.8,
      ],
      [
        {'en': 'Fadi Mansour', 'ar': 'فادي منصور', 'de': 'Fadi Mansour'},
        {'en': 'Kia Cerato', 'ar': 'كيا سيراتو', 'de': 'Kia Cerato'},
        {'en': 'Midnight blue', 'ar': 'كحلي', 'de': 'Mitternachtsblau'},
        '18833',
        4.7,
      ],
      [
        {'en': 'Hala Darwish', 'ar': 'هالة درويش', 'de': 'Hala Darwish'},
        {'en': 'Skoda Octavia', 'ar': 'سكودا أوكتافيا', 'de': 'Skoda Octavia'},
        {'en': 'Sand beige', 'ar': 'بيج رملي', 'de': 'Sandbeige'},
        '50264',
        5.0,
      ],
    ];
    for (var i = 0; i < drivers.length; i++) {
      final d = drivers[i];
      _add(
        _User(
          id: 10 + i,
          names: Map<String, String>.from(d[0] as Map),
          phone: '+9639441000${i + 1}${i + 4}',
          password: '12345678',
          type: 'driver',
          balance: 300 + i * 90,
          rides: 60 + i * 17,
          rating: (d[4] as num).toDouble(),
          car: _Car(
            Map<String, String>.from(d[1] as Map),
            Map<String, String>.from(d[2] as Map),
            d[3] as String,
          ),
        ),
      );
    }

    const passengers = [
      {'en': 'Sara Youssef', 'ar': 'سارة يوسف', 'de': 'Sara Youssef'},
      {'en': 'Karim Najjar', 'ar': 'كريم نجار', 'de': 'Karim Najjar'},
      {'en': 'Maya Hamdan', 'ar': 'مايا حمدان', 'de': 'Maya Hamdan'},
      {'en': 'Yazan Ali', 'ar': 'يزن علي', 'de': 'Yazan Ali'},
    ];
    for (var i = 0; i < passengers.length; i++) {
      _add(
        _User(
          id: 20 + i,
          names: passengers[i],
          phone: '+96394420$i${i + 3}${i + 5}0',
          password: '12345678',
          type: 'customer',
          balance: 80 + i * 20,
        ),
      );
    }

    // Past rides so the driver statistics screen has a story to tell.
    final base = DateTime(2026, 12, 24, 18, 40);
    final omar = _users[2]!;
    final names = [
      [_users[20]!, _users[21]!],
      [_users[22]!],
      [_users[23]!, _users[20]!, _users[22]!],
      [_users[21]!],
      [_users[22]!, _users[23]!],
    ];
    for (var i = 0; i < names.length; i++) {
      final from = _places[(i * 3) % _places.length];
      final to = _places[(i * 3 + 2) % _places.length];
      _history.putIfAbsent(omar.id, () => []).add({
        'id': 4180 - i * 7,
        'date': base.subtract(Duration(hours: i * 19 + 2)).toIso8601String(),
        'from': from.names,
        'to': to.names,
        'passengers': names[i].map((u) => u.names).toList(),
        'points': 40 + names[i].length * 25,
        'distance_km': 4.2 + i * 1.7,
        'stars': i == 3 ? 4 : 5,
      });
    }
    final lina = _users[1]!;
    for (var i = 0; i < 3; i++) {
      final from = _places[(i + 1) % _places.length];
      final to = _places[(i + 4) % _places.length];
      _history.putIfAbsent(lina.id, () => []).add({
        'id': 4170 - i * 9,
        'date': base.subtract(Duration(hours: i * 26 + 5)).toIso8601String(),
        'from': from.names,
        'to': to.names,
        'passengers': [_users[10 + i]!.names],
        'points': 50,
        'distance_km': 3.8 + i * 2.1,
        'stars': 5,
      });
    }
  }

  void _add(_User u) => _users[u.id] = u;

  // ---------------------------------------------------------------------------
  // entry point

  EngineReply handle(
    String method,
    String path,
    Map<String, dynamic> body, {
    String? token,
    String lang = 'en',
  }) {
    final l = ['ar', 'en', 'de'].contains(lang) ? lang : 'en';
    final route = path.split('?').first;
    try {
      switch ('${method.toUpperCase()} $route') {
        case 'POST /login':
          return _login(body, l);
        case 'POST /register':
          return _register(body, l);
      }

      final user = _byToken(token);
      if (user == null) {
        return const EngineReply(401, {'message': 'Unauthenticated.'});
      }

      switch ('${method.toUpperCase()} $route') {
        case 'GET /get-city-destinations':
          return _ok(_places.map((p) => _placeJson(p, l)).toList());
        case 'GET /get-user-info':
          return _ok(_userJson(user, l));
        case 'GET /pull-notifications':
          return _ok(_pull(user));
        case 'GET /get-trips-history':
          return _ok(_historyJson(user, l));
        case 'POST /create-trip':
          return _createTrip(user, body, l);
        case 'POST /accept-customer-confirm':
          return _acceptCustomer(user, body);
        case 'GET /get-trip-destinations-path':
          return _startTrip(user, l);
        case 'POST /create-trip-request':
          return _createRequest(user, body);
        case 'GET /get-drivers':
          return _activeTrips(user, l);
        case 'POST /send-confirm-to-driver':
          return _confirmToDriver(user, body, l);
        case 'POST /drop-from-trip':
          return _drop(user, body, l);
        case 'POST /rate-driver':
          return _rate(user, body);
      }
      return const EngineReply(404, {'code': 404, 'message': 'Not found'});
    } catch (e) {
      return EngineReply(200, {'code': 500, 'message': '$e', 'response': null});
    }
  }

  // ---------------------------------------------------------------------------
  // helpers

  EngineReply _ok(Object? response) => EngineReply(200, {
    'code': 200,
    'message': 'success',
    'response': response,
  });

  EngineReply _fail(int code, String message) =>
      EngineReply(200, {'code': code, 'message': message, 'response': null});

  String _digits(Object? phone) => '$phone'.replaceAll(RegExp(r'[^0-9]'), '');

  _User? _byPhone(Object? phone) {
    final d = _digits(phone);
    if (d.isEmpty) return null;
    for (final u in _users.values) {
      final ud = _digits(u.phone);
      if (ud == d || ud.endsWith(d) && d.length >= 9 || d.endsWith(ud)) {
        return u;
      }
    }
    return null;
  }

  _User? _byToken(String? token) {
    if (token == null || token.isEmpty) return null;
    final t = token.replaceFirst('Bearer ', '').trim();
    for (final u in _users.values) {
      if (u.token == t) return u;
    }
    return null;
  }

  int _int(Object? v) => v is num ? v.toInt() : int.parse('$v');
  double _double(Object? v, double fallback) => v == null
      ? fallback
      : (v is num ? v.toDouble() : double.tryParse('$v') ?? fallback);

  String _stamp(DateTime t) => t.toUtc().toIso8601String();

  Map<String, dynamic> _placeJson(_Place p, String l) => {
    'id': p.id,
    'name': p.names[l],
    'latitude': p.lat.toStringAsFixed(6),
    'longitude': p.lng.toStringAsFixed(6),
    'status': 1,
    'created_at': '2026-01-04T09:00:00.000000Z',
    'updated_at': '2026-01-04T09:00:00.000000Z',
  };

  Map<String, dynamic>? _carJson(_Car? c, String l) => c == null
      ? null
      : {'model': c.models[l], 'color': c.colors[l], 'number': c.number};

  Map<String, dynamic> _userJson(_User u, String l) => {
    'id': u.id,
    'name': u.names[l],
    'phone': u.phone,
    'image': null,
    'api_token': u.token,
    'roles': [
      {'id': u.type == 'driver' ? 2 : 3, 'name': u.type},
    ],
    'balance': {'amount': u.balance},
    'rating': u.rating,
    'rides_count': u.rides,
    'car': _carJson(u.car, l),
  };

  /// Small person card used inside notifications and trip lists.
  Map<String, dynamic> _personJson(
    _User u,
    String l, {
    _Place? destination,
    int? requestId,
  }) => {
    'id': u.id,
    'name': u.names[l],
    'phone': u.phone,
    'rating': u.rating,
    'car': _carJson(u.car, l),
    'destination': destination == null ? null : _placeJson(destination, l),
    'tripVsTripRequest': {'id': requestId ?? 0},
  };

  double _km(double lat1, double lng1, double lat2, double lng2) {
    const r = 6371.0;
    final dLat = (lat2 - lat1) * math.pi / 180;
    final dLng = (lng2 - lng1) * math.pi / 180;
    final a =
        math.pow(math.sin(dLat / 2), 2) +
        math.cos(lat1 * math.pi / 180) *
            math.cos(lat2 * math.pi / 180) *
            math.pow(math.sin(dLng / 2), 2);
    return r * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  }

  void _queue(_User to, Duration after, Map<String, String> data) {
    _inbox.putIfAbsent(to.id, () => []).add(_Event(now().add(after), data));
  }

  List<Map<String, dynamic>> _pull(_User u) {
    final box = _inbox[u.id];
    if (box == null || box.isEmpty) return [];
    final t = now();
    final due = box.where((e) => !e.at.isAfter(t)).toList()
      ..sort((a, b) => a.at.compareTo(b.at));
    box.removeWhere(due.contains);
    return due.map((e) => {'data': e.data}).toList();
  }

  /// Fast-forwards every queued notification (handy for tests and demos).
  void releaseAllNotifications() {
    final t = now();
    for (final box in _inbox.values) {
      for (var i = 0; i < box.length; i++) {
        box[i] = _Event(t, box[i].data);
      }
    }
  }

  // ---------------------------------------------------------------------------
  // auth

  String _newToken(_User u) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final s = List.generate(32, (_) => chars[_random.nextInt(chars.length)]);
    return '${u.id}|${s.join()}';
  }

  EngineReply _login(Map<String, dynamic> body, String l) {
    final u = _byPhone(body['phone']);
    if (u == null || '${body['password']}' != u.password) {
      return _fail(404, 'No account with this phone number');
    }
    u.token = _newToken(u);
    return _ok(_userJson(u, l));
  }

  EngineReply _register(Map<String, dynamic> body, String l) {
    if (_byPhone(body['phone']) != null) {
      return _fail(403, 'This account already exists');
    }
    final name = '${body['name'] ?? ''}'.trim();
    final type = body['type'] == 'driver' ? 'driver' : 'customer';
    final u = _User(
      id: _nextUser++,
      names: {'en': name, 'ar': name, 'de': name},
      phone: '${body['phone']}',
      password: '${body['password']}',
      type: type,
      balance: 50,
      rating: 5.0,
      car: type == 'driver'
          ? const _Car(
              {'en': 'Your car', 'ar': 'سيارتك', 'de': 'Dein Auto'},
              {'en': 'Not set', 'ar': 'غير محدد', 'de': 'Nicht gesetzt'},
              '00000',
            )
          : null,
    );
    _add(u);
    u.token = _newToken(u);
    return _ok(_userJson(u, l));
  }

  // ---------------------------------------------------------------------------
  // driver

  _Trip? _activeTripOf(_User driver) {
    final list = _trips.values
        .where((t) => t.driver.id == driver.id && t.status < 2)
        .toList();
    return list.isEmpty ? null : list.last;
  }

  EngineReply _createTrip(_User driver, Map<String, dynamic> body, String l) {
    if (driver.type != 'driver') {
      return _fail(403, 'Only drivers can create trips');
    }
    final place = _places.firstWhere(
      (p) => p.id == _int(body['destination_id']),
      orElse: () => _places.first,
    );
    // A new trip replaces any trip that never started.
    _trips.removeWhere((_, t) => t.driver.id == driver.id && t.status == 0);
    final trip = _Trip(
      id: _nextTrip++,
      driver: driver,
      destination: place,
      lat: _double(body['latitude'], demoLat),
      lng: _double(body['longitude'], demoLng),
      createdAt: now(),
      seats: (body['seats'] == null ? 4 : _int(body['seats'])).clamp(1, 4),
    );
    _trips[trip.id] = trip;

    // Two neighbours ask to join within a few seconds.
    final pool = _users.values.where((u) => u.id >= 20 && u.id < 30).toList()
      ..shuffle(_random);
    final count = math.min(2, trip.seats);
    for (var i = 0; i < count; i++) {
      final p = pool[i];
      final dropAt = _places
          .where((x) => x.id != place.id)
          .elementAt((trip.id + i * 3) % (_places.length - 1));
      final req = _Request(
        id: _nextRequest++,
        trip: trip,
        passenger: p,
        destination: i == 0 ? dropAt : place,
      );
      _requests[req.id] = req;
      _queue(driver, Duration(milliseconds: 3200 + i * 4600), {
        'customer_request': jsonEncode(
          _personJson(p, l, destination: req.destination, requestId: req.id),
        ),
      });
    }

    return _ok({
      'id': trip.id,
      'driver_user_id': driver.id,
      'destination_id': place.id,
      'latitude': trip.lat.toStringAsFixed(6),
      'longitude': trip.lng.toStringAsFixed(6),
      'status': 0,
      'seats': trip.seats,
      'created_at': _stamp(trip.createdAt),
      'updated_at': _stamp(trip.createdAt),
    });
  }

  EngineReply _acceptCustomer(_User driver, Map<String, dynamic> body) {
    final req = _requests[_int(body['tripVsTripRequestId'])];
    if (req == null || req.trip.driver.id != driver.id) {
      return _fail(404, 'Request not found');
    }
    if (!req.accepted) {
      req.accepted = true;
      req.trip.accepted.add(req);
    }
    return _ok([]);
  }

  EngineReply _startTrip(_User driver, String l) {
    final trip = _activeTripOf(driver);
    if (trip == null) return _fail(404, 'No active trip');
    trip.status = 1;

    final stops = <_Place>[];
    for (final r in trip.accepted) {
      if (!stops.contains(r.destination)) stops.add(r.destination);
    }
    stops.remove(trip.destination);
    stops.add(trip.destination);

    // Passengers leave one by one, then each one rates the ride.
    var t = 6500;
    var totalPoints = 0;
    for (final r in trip.accepted) {
      final stars = 4 + _random.nextInt(2);
      final points = 30 + _random.nextInt(4) * 10;
      totalPoints += points;
      _queue(driver, Duration(milliseconds: t), {
        'drop_user_phone': r.passenger.phone,
      });
      _queue(driver, Duration(milliseconds: t + 1300), {
        'rating_result': jsonEncode({
          'stars': stars,
          'points': points,
          'passenger': r.passenger.names[l],
        }),
      });
      t += 5200;
    }
    driver.balance += totalPoints;
    driver.rides += 1;
    if (trip.accepted.isNotEmpty) {
      _history.putIfAbsent(driver.id, () => []).insert(0, {
        'id': trip.id + 4000,
        'date': now().toIso8601String(),
        'from': {
          'en': 'Current location',
          'ar': 'موقعي الحالي',
          'de': 'Aktueller Standort',
        },
        'to': trip.destination.names,
        'passengers': trip.accepted.map((r) => r.passenger.names).toList(),
        'points': totalPoints,
        'distance_km': _km(
          trip.lat,
          trip.lng,
          trip.destination.lat,
          trip.destination.lng,
        ),
        'stars': 5,
      });
    }

    return _ok(
      stops
          .map(
            (p) => {
              'id': p.id,
              'name': p.names[l],
              'latitude': p.lat.toStringAsFixed(6),
              'longitude': p.lng.toStringAsFixed(6),
            },
          )
          .toList(),
    );
  }

  // ---------------------------------------------------------------------------
  // customer

  EngineReply _createRequest(_User customer, Map<String, dynamic> body) {
    customer.lastRequestDestination = _int(body['destination_id']);
    customer.lat = _double(body['latitude'], demoLat);
    customer.lng = _double(body['longitude'], demoLng);

    // Make sure a few community drivers are heading the same way.
    final place = _places.firstWhere(
      (p) => p.id == customer.lastRequestDestination,
      orElse: () => _places.first,
    );
    _trips.removeWhere((_, t) => t.driver.id >= 10 && t.driver.id < 20);
    final offsets = const [
      [0.0042, -0.0031],
      [-0.0036, 0.0049],
      [0.0068, 0.0058],
      [-0.0061, -0.0047],
    ];
    for (var i = 0; i < 4; i++) {
      final driver = _users[10 + i]!;
      final trip = _Trip(
        id: _nextTrip++,
        driver: driver,
        destination: place,
        lat: customer.lat + offsets[i][0],
        lng: customer.lng + offsets[i][1],
        createdAt: now().subtract(Duration(minutes: 3 + i * 4)),
        seats: 4 - (i % 3),
      );
      _trips[trip.id] = trip;
    }
    return _ok([]);
  }

  EngineReply _activeTrips(_User customer, String l) {
    final dest = customer.lastRequestDestination;
    final trips = _trips.values
        .where(
          (t) =>
              t.status == 0 &&
              t.driver.id != customer.id &&
              (dest == null || t.destination.id == dest),
        )
        .toList();
    return _ok(
      trips.map((t) {
        final km = _km(customer.lat, customer.lng, t.lat, t.lng);
        return {
          'id': t.id,
          'driver_user_id': t.driver.id,
          'longitude': t.lng.toStringAsFixed(6),
          'latitude': t.lat.toStringAsFixed(6),
          'status': t.status,
          'created_at': _stamp(t.createdAt),
          'updated_at': _stamp(t.createdAt),
          'seats_left': t.seats - t.accepted.length,
          'distance_km': double.parse(km.toStringAsFixed(1)),
          'eta_min': math.max(2, (km * 3.2).round()),
          'destination': _placeJson(t.destination, l),
          'driver': {
            'id': t.driver.id,
            'name': t.driver.names[l],
            'phone': t.driver.phone,
            'rating': t.driver.rating,
            'car': _carJson(t.driver.car, l),
          },
        };
      }).toList(),
    );
  }

  EngineReply _confirmToDriver(
    _User customer,
    Map<String, dynamic> body,
    String l,
  ) {
    final trip = _trips[_int(body['trip_id'])];
    if (trip == null) return _fail(404, 'Trip not found');
    final req = _Request(
      id: _nextRequest++,
      trip: trip,
      passenger: customer,
      destination: trip.destination,
    )..accepted = true;
    _requests[req.id] = req;
    trip.accepted.add(req);

    _queue(customer, const Duration(milliseconds: 3400), {
      'confirm_result': '1',
      'trip_id': '${trip.id}',
      'driver': jsonEncode(
        _personJson(
          trip.driver,
          l,
          destination: trip.destination,
          requestId: req.id,
        ),
      ),
    });
    return _ok([]);
  }

  EngineReply _drop(_User customer, Map<String, dynamic> body, String l) {
    final trip = _trips[_int(body['trip_id'])];
    if (trip == null) return _fail(404, 'Trip not found');
    trip.accepted.removeWhere((r) => r.passenger.id == customer.id);
    customer.rides += 1;
    _history.putIfAbsent(customer.id, () => []).insert(0, {
      'id': trip.id + 4000,
      'date': now().toIso8601String(),
      'from': {
        'en': 'Current location',
        'ar': 'موقعي الحالي',
        'de': 'Aktueller Standort',
      },
      'to': trip.destination.names,
      'passengers': [trip.driver.names],
      'points': 0,
      'distance_km': _km(
        customer.lat,
        customer.lng,
        trip.destination.lat,
        trip.destination.lng,
      ),
      'stars': 5,
    });
    return _ok([]);
  }

  EngineReply _rate(_User customer, Map<String, dynamic> body) {
    final driver = _users[_int(body['driver_user_id'])];
    if (driver == null) return _fail(404, 'Driver not found');
    final amount = _int(body['amount'] ?? 0).clamp(0, customer.balance);
    final stars = _int(body['stars'] ?? 5).clamp(1, 5);
    customer.balance -= amount;
    driver.balance += amount;
    driver.rating = double.parse(
      ((driver.rating * 20 + stars) / 21).toStringAsFixed(2),
    );
    final h = _history[customer.id];
    if (h != null && h.isNotEmpty) {
      h.first['stars'] = stars;
      h.first['points'] = amount;
    }
    return _ok([]);
  }

  List<Map<String, dynamic>> _historyJson(_User u, String l) {
    String n(Object? names) => (names as Map)[l] as String;
    return (_history[u.id] ?? [])
        .map(
          (h) => {
            'id': h['id'],
            'date': h['date'],
            'from': n(h['from']),
            'to': n(h['to']),
            'passengers': (h['passengers'] as List)
                .map((p) => {'name': n(p)})
                .toList(),
            'points': h['points'],
            'distance_km': double.parse(
              (h['distance_km'] as num).toStringAsFixed(1),
            ),
            'stars': h['stars'],
          },
        )
        .toList();
  }
}
