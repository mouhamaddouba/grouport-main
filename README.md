# Grouport

تطبيق رحلات مشتركة: الراكب بيطلب مقعد عند سائق من المجتمع رايح بنفس طريقه، والسائق بينشر مقاعده الفاضية وبيقبل الركّاب.
Grouport is a community ride-sharing app for passengers and drivers (Flutter + GetX).

## التشغيل

- Flutter 3.50.4 / Dart 3.14 أو أحدث.
- `flutter pub get` ثم `flutter run`.

### مصدر البيانات

| الوضع | الأمر |
| --- | --- |
| سيرفر تجريبي داخل التطبيق (الافتراضي) | `flutter run` |
| السيرفر الأصلي | `flutter run --dart-define=USE_MOCK_API=false` |
| السيرفر التجريبي المستقل (`backend/`) | `flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080/api` |

السيرفر التجريبي بيرد على نفس endpoints السيرفر الأصلي وبنفس شكل الـ JSON (`{code, response}`)،
وبيستبدل إشعارات Firebase بطابور رسائل بيسحبها التطبيق من `GET /pull-notifications`.

تشغيل السيرفر المستقل:

```
cd backend
dart pub get
dart run bin/server.dart        # PORT=9000 لتغيير المنفذ
```

حسابات تجريبية (كلمة السر `12345678`):

- راكب: `+963944000111`
- سائق: `+963944000222`
- رمز التحقق: أي ٤ أرقام.

### الخريطة

على أندرويد بتشتغل خريطة Google الحقيقية (المفتاح موجود بالـ Manifest).
على الويب و iOS (ما في مفتاح Maps) بتشتغل خريطة مرسومة بالكود بنفس الدبابيس والمسارات.
`--dart-define=USE_LIVE_MAP=false` بيجبر الخريطة المرسومة على أندرويد كمان.

## التصميم

هوية "Shared Lane": ورق دافئ، نيلي هادي، كهرماني للنقاط والنجوم، وأخضر لكل شي معناه "انطلق".
خطوط Readex Pro و IBM Plex Sans Arabic. الحركة كلها بطيئة وناعمة (`lib/core/motion`):
دخول العناصر بتلاشي وانزياح بسيط، صفحات بتطلع بهدوء، أزرار بتنضغط وبترجع بنعومة، وشيتات بتنزلق بدون ارتداد.

## الاختبارات

```
flutter analyze
flutter test                      # رحلة الراكب، رحلة السائق، خطأ تسجيل الدخول
SHOTS_DIR=/tmp/shots flutter test # نفس الاختبارات مع حفظ صور الشاشات
cd backend && dart test           # اختبارات السيرفر
```
