import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/features/calculator/domain/bill_input.dart';
import 'package:mizan/features/calculator/domain/wilayas.dart';
import 'package:mizan/features/calculator/presentation/bill_formatter.dart';

void main() {
  group('AlgeriaWilayas', () {
    test('lists all 58 wilayas with unique codes in order', () {
      expect(AlgeriaWilayas.all, hasLength(58));
      for (int i = 0; i < AlgeriaWilayas.all.length; i++) {
        final Wilaya wilaya = AlgeriaWilayas.all[i];
        expect(wilaya.code, (i + 1).toString().padLeft(2, '0'));
        expect(wilaya.nameAr, isNotEmpty);
        expect(wilaya.nameLatin, isNotEmpty);
      }
    });

    test('looks up wilayas by code and localizes their name', () {
      final Wilaya? alger = AlgeriaWilayas.byCode('16');
      expect(alger?.nameLatin, 'Alger');
      expect(alger?.nameAr, 'الجزائر');
      expect(alger?.alwaysChefLieu, isTrue);
      expect(alger?.zone, SupportZone.none);
      expect(alger?.localizedName('ar'), 'الجزائر');
      expect(alger?.localizedName('fr'), 'Alger');

      final Wilaya? wrongCode = AlgeriaWilayas.byCode('99');
      expect(wrongCode, isNull);
      expect(AlgeriaWilayas.byCode('1')?.nameLatin, 'Adrar');
    });
  });

  group('BillFormatter', () {
    test('uses the locale decimal and grouping separators', () {
      expect(BillFormatter('en').amount(1420.19), '1,420.19');
      expect(BillFormatter('ar').amount(1420.19), '1.420,19');
      expect(BillFormatter('fr').quantity(126.5), '126,5');
      expect(BillFormatter('de').price(1.7787), '1,7787');
      expect(BillFormatter('es').quantity(9.45), '9,45');
    });

    test('wraps money in left-to-right isolates for RTL safety', () {
      expect(BillFormatter('en').money(1234.5, 'DA'), '\u20661,234.50 DA\u2069');
      expect(
        BillFormatter('en').deduction(259.44, 'DA'),
        '\u2066\u2212259.44 DA\u2069',
      );
      expect(
        BillFormatter('en').money(-3.5, 'DA'),
        '\u2066\u22123.50 DA\u2069',
      );
    });
  });
}
