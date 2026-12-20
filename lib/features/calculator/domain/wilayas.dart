import 'bill_input.dart';

/// One Algerian wilaya with its Arabic and Latin names.
class Wilaya {
  const Wilaya(this.code, this.nameAr, this.nameLatin);

  /// Two-digit official code (`01` to `58`).
  final String code;

  /// Arabic name, shown when the app language is Arabic.
  final String nameAr;

  /// Latin name, shown in every other language.
  final String nameLatin;

  /// State support zone derived from [code].
  SupportZone get zone => AlgeriaZones.zoneForWilayaCode(code);

  /// Whether every commune of this wilaya uses the chef-lieu housing tax.
  bool get alwaysChefLieu =>
      AlgeriaZones.alwaysChefLieuWilayas.contains(code);

  /// Name for the given app [languageCode].
  String localizedName(String languageCode) =>
      languageCode == 'ar' ? nameAr : nameLatin;
}

/// The 58 wilayas of Algeria, ordered by official code.
abstract final class AlgeriaWilayas {
  static const List<Wilaya> all = <Wilaya>[
    Wilaya('01', 'أدرار', 'Adrar'),
    Wilaya('02', 'الشلف', 'Chlef'),
    Wilaya('03', 'الأغواط', 'Laghouat'),
    Wilaya('04', 'أم البواقي', 'Oum El Bouaghi'),
    Wilaya('05', 'باتنة', 'Batna'),
    Wilaya('06', 'بجاية', 'Béjaïa'),
    Wilaya('07', 'بسكرة', 'Biskra'),
    Wilaya('08', 'بشار', 'Béchar'),
    Wilaya('09', 'البليدة', 'Blida'),
    Wilaya('10', 'البويرة', 'Bouira'),
    Wilaya('11', 'تمنراست', 'Tamanrasset'),
    Wilaya('12', 'تبسة', 'Tébessa'),
    Wilaya('13', 'تلمسان', 'Tlemcen'),
    Wilaya('14', 'تيارت', 'Tiaret'),
    Wilaya('15', 'تيزي وزو', 'Tizi Ouzou'),
    Wilaya('16', 'الجزائر', 'Alger'),
    Wilaya('17', 'الجلفة', 'Djelfa'),
    Wilaya('18', 'جيجل', 'Jijel'),
    Wilaya('19', 'سطيف', 'Sétif'),
    Wilaya('20', 'سعيدة', 'Saïda'),
    Wilaya('21', 'سكيكدة', 'Skikda'),
    Wilaya('22', 'سيدي بلعباس', 'Sidi Bel Abbès'),
    Wilaya('23', 'عنابة', 'Annaba'),
    Wilaya('24', 'قالمة', 'Guelma'),
    Wilaya('25', 'قسنطينة', 'Constantine'),
    Wilaya('26', 'المدية', 'Médéa'),
    Wilaya('27', 'مستغانم', 'Mostaganem'),
    Wilaya('28', 'المسيلة', "M'Sila"),
    Wilaya('29', 'معسكر', 'Mascara'),
    Wilaya('30', 'ورقلة', 'Ouargla'),
    Wilaya('31', 'وهران', 'Oran'),
    Wilaya('32', 'البيض', 'El Bayadh'),
    Wilaya('33', 'إليزي', 'Illizi'),
    Wilaya('34', 'برج بوعريريج', 'Bordj Bou Arreridj'),
    Wilaya('35', 'بومرداس', 'Boumerdès'),
    Wilaya('36', 'الطارف', 'El Tarf'),
    Wilaya('37', 'تندوف', 'Tindouf'),
    Wilaya('38', 'تيسمسيلت', 'Tissemsilt'),
    Wilaya('39', 'الوادي', 'El Oued'),
    Wilaya('40', 'خنشلة', 'Khenchela'),
    Wilaya('41', 'سوق أهراس', 'Souk Ahras'),
    Wilaya('42', 'تيبازة', 'Tipaza'),
    Wilaya('43', 'ميلة', 'Mila'),
    Wilaya('44', 'عين الدفلى', 'Aïn Defla'),
    Wilaya('45', 'النعامة', 'Naâma'),
    Wilaya('46', 'عين تموشنت', 'Aïn Témouchent'),
    Wilaya('47', 'غرداية', 'Ghardaïa'),
    Wilaya('48', 'غليزان', 'Relizane'),
    Wilaya('49', 'تيميمون', 'Timimoun'),
    Wilaya('50', 'برج باجي مختار', 'Bordj Badji Mokhtar'),
    Wilaya('51', 'أولاد جلال', 'Ouled Djellal'),
    Wilaya('52', 'بني عباس', 'Béni Abbès'),
    Wilaya('53', 'عين صالح', 'In Salah'),
    Wilaya('54', 'عين قزام', 'In Guezzam'),
    Wilaya('55', 'تقرت', 'Touggourt'),
    Wilaya('56', 'جانت', 'Djanet'),
    Wilaya('57', 'المغير', "El M'Ghair"),
    Wilaya('58', 'المنيعة', 'El Meniaa'),
  ];

  /// Wilaya with [code] (single-digit codes are accepted), or null.
  static Wilaya? byCode(String code) {
    final String normalized;
    try {
      normalized = AlgeriaZones.normalizeWilayaCode(code);
    } on ArgumentError {
      return null;
    }
    for (final Wilaya wilaya in all) {
      if (wilaya.code == normalized) {
        return wilaya;
      }
    }
    return null;
  }
}
