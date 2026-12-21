// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Mizan';

  @override
  String get appTagline => 'Calculadora inteligente de facturas';

  @override
  String get homeSectionServices => 'Calculadoras';

  @override
  String get serviceElectricity => 'Electricidad';

  @override
  String get serviceElectricityDescription =>
      'Estimaciones progresiva y de doble tarifa';

  @override
  String get serviceGas => 'Gas';

  @override
  String get serviceGasDescription => 'Estimaciones en unidades térmicas (th)';

  @override
  String get serviceWater => 'Agua';

  @override
  String get serviceWaterDescription => 'Estimación de la factura de consumo';

  @override
  String get serviceSalary => 'Salario y presupuesto';

  @override
  String get serviceSalaryDescription => 'Planifica tus gastos mensuales';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String get themeLabel => 'Apariencia';

  @override
  String get themeSystem => 'Predeterminado del sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get fontLabel => 'Fuente';

  @override
  String get disclaimerShort => 'Solo estimación — no es una factura oficial.';

  @override
  String versionLabel(String version) {
    return 'Versión $version';
  }

  @override
  String get calculatorTitle => 'Calculadora de factura';

  @override
  String get energyBoth => 'Electricidad + Gas';

  @override
  String get sectionElectricity => 'Electricidad';

  @override
  String get sectionGas => 'Gas';

  @override
  String get tariffLabel => 'Opción tarifaria';

  @override
  String get tariff54M => '54M · Progresiva (hogar)';

  @override
  String get tariff54NM => '54NM · Progresiva (no hogar)';

  @override
  String get tariff51M => '51M · Por franjas: punta / llano / valle (hogar)';

  @override
  String get tariff51NM =>
      '51NM · Por franjas: punta / llano / valle (no hogar)';

  @override
  String get tariff52M => '52M · Por franjas: punta / fuera de punta (hogar)';

  @override
  String get tariff52NM =>
      '52NM · Por franjas: punta / fuera de punta (no hogar)';

  @override
  String get tariff53M => '53M · Por franjas: día / noche (hogar)';

  @override
  String get tariff53NM => '53NM · Por franjas: día / noche (no hogar)';

  @override
  String get tariff23M => '23M · Progresiva (hogar)';

  @override
  String get tariff23NM => '23NM · Progresiva (no hogar)';

  @override
  String get consumptionKwhLabel => 'Consumo (kWh)';

  @override
  String get consumptionHelper => 'Total del trimestre (3 meses)';

  @override
  String get pmdLabel => 'Potencia contratada (PMD)';

  @override
  String get pmdHelper => 'En kilovatios (kW), según la factura o el contador';

  @override
  String get slotTranche1 => 'Tramo 1';

  @override
  String get slotTranche2 => 'Tramo 2';

  @override
  String get slotTranche3 => 'Tramo 3';

  @override
  String get slotTranche4 => 'Tramo 4';

  @override
  String get slotPointe => 'Punta';

  @override
  String get slotPleine => 'Llano';

  @override
  String get slotCreux => 'Valle';

  @override
  String get slotHorsPointe => 'Fuera de punta';

  @override
  String get slotJour => 'Día';

  @override
  String get slotNuit => 'Noche';

  @override
  String get gasInputModeVolume => 'Volumen (m³)';

  @override
  String get gasInputModeThermies => 'Energía (th)';

  @override
  String get gasInputModeMeter => 'Lectura del contador';

  @override
  String get gasVolumeLabel => 'Volumen de gas (m³)';

  @override
  String get gasThermiesLabel => 'Energía (th)';

  @override
  String get gasPreviousIndexLabel => 'Lectura anterior (m³)';

  @override
  String get gasCurrentIndexLabel => 'Lectura actual (m³)';

  @override
  String get gasMeterHelper => 'Consumo = lectura actual − lectura anterior';

  @override
  String get gasPcsLabel => 'PCS (th/m³)';

  @override
  String get gasPcsHelper => 'Por defecto 9,45 — rango permitido de 8 a 12';

  @override
  String get sectionBillSettings => 'Datos de la factura';

  @override
  String get usageLabel => 'Tipo de uso';

  @override
  String get usageHousehold => 'Hogar';

  @override
  String get usageAgriculture => 'Agricultura';

  @override
  String get usageEconomic => 'Profesional';

  @override
  String get locationLabel => 'Wilaya';

  @override
  String get communeTypeLabel => 'Tipo de municipio';

  @override
  String get communeChefLieu => 'Chef-lieu (capital)';

  @override
  String get communeOther => 'Otro municipio';

  @override
  String get communeHelper =>
      'Los municipios chef-lieu pagan el impuesto de vivienda más alto.';

  @override
  String get communeAlwaysChefLieu =>
      'Todos los municipios de esta wilaya aplican la tarifa de chef-lieu.';

  @override
  String get paymentLabel => 'Forma de pago';

  @override
  String get paymentCash => 'Efectivo en agencia';

  @override
  String get paymentOther => 'Cheque / transferencia / en línea';

  @override
  String get zoneSouthNote =>
      'Wilaya del sur: la electricidad recibe apoyo estatal (65 % hogares y agricultura, 25 % profesionales).';

  @override
  String get zoneHighlandsNote =>
      'Wilaya de los Altos Plateaus: la electricidad recibe un 10 % de apoyo estatal.';

  @override
  String get calculateButton => 'Calcular factura';

  @override
  String get errorRequired => 'Obligatorio';

  @override
  String get errorInvalidNumber => 'Introduce un número válido';

  @override
  String get errorNegativeNumber => 'El valor no puede ser negativo';

  @override
  String get errorPcsRange => 'El PCS debe estar entre 8 y 12';

  @override
  String get errorIndexOrder =>
      'La lectura actual debe ser mayor o igual que la anterior';

  @override
  String get errorFixFields => 'Corrige los campos marcados.';

  @override
  String get resultTitle => 'Factura estimada';

  @override
  String get resultTotalDue => 'Total a pagar';

  @override
  String get resultPeriod => 'Estimación trimestral · 3 meses (90 días)';

  @override
  String resultPerMonth(String amount) {
    return 'Aprox. $amount al mes';
  }

  @override
  String get resultConsumption => 'Consumo';

  @override
  String get resultPrimeFixe => 'Cargo fijo (prime fixe)';

  @override
  String get resultConsumptionHt => 'Consumo sin impuestos';

  @override
  String get resultVat9 => 'IVA 9 %';

  @override
  String get resultVat19 => 'IVA 19 %';

  @override
  String get resultTotalHt => 'Total sin impuestos';

  @override
  String get resultTotalVat => 'IVA';

  @override
  String get resultTotalTtc => 'Total con impuestos';

  @override
  String resultSupport(String rate) {
    return 'Apoyo del Estado ($rate %)';
  }

  @override
  String get resultFixedDuty => 'Derecho fijo de radio/TV';

  @override
  String get resultHousingTax => 'Impuesto de vivienda';

  @override
  String get resultNet => 'Importe neto';

  @override
  String get resultStampDuty => 'Tasa de timbre';

  @override
  String get resultAverages => 'Promedios e indicadores';

  @override
  String get resultDailyConsumption => 'Consumo diario medio';

  @override
  String get resultDailyCost => 'Coste energético diario medio';

  @override
  String get resultTransparency =>
      'Contribución de transparencia (no facturada)';

  @override
  String get resultMonthlyEstimate => 'Estimación mensual';

  @override
  String get resultTariff => 'Tarifa';

  @override
  String get resultVolume => 'Volumen';

  @override
  String get resultPcs => 'PCS';

  @override
  String get resultNoConsumption => 'Sin consumo — solo cargos fijos.';

  @override
  String get currencyDa => 'DA';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitTh => 'th';

  @override
  String get unitM3 => 'm³';

  @override
  String get unitKw => 'kW';

  @override
  String perDayKwh(String value) {
    return '$value kWh/día';
  }

  @override
  String perDayTh(String value) {
    return '$value th/día';
  }

  @override
  String get historyTitle => 'Historial';

  @override
  String get historyRecent => 'Últimas estimaciones';

  @override
  String get historyViewAll => 'Ver todo';

  @override
  String get historyEmptyTitle => 'Aún no hay estimaciones guardadas';

  @override
  String get historyEmptyBody =>
      'Cada factura que calcules se guarda aquí en tu dispositivo.';

  @override
  String get historyDelete => 'Eliminar';

  @override
  String get historyClearAll => 'Borrar todo';

  @override
  String get historyClearConfirmTitle => '¿Borrar el historial?';

  @override
  String get historyClearConfirmBody =>
      'Todas las estimaciones guardadas se eliminarán de este dispositivo.';

  @override
  String get historyCancel => 'Cancelar';

  @override
  String get historyClear => 'Borrar';

  @override
  String get historyDeleted => 'Estimación eliminada';

  @override
  String get chartsTitle => 'Gráficos';

  @override
  String get chartsSubtitle => 'Gasto mensual y mezcla de energía';

  @override
  String get chartsMonthlyTitle => 'Gasto mensual estimado';

  @override
  String get chartsMonthlySubtitle => 'Últimos 6 meses, electricidad y gas';

  @override
  String get chartsMonthlyTotal => 'Total de 6 meses';

  @override
  String get chartsMonthlyAverage => 'Promedio mensual';

  @override
  String get chartsEnergyMixTitle => 'Distribución del gasto energético';

  @override
  String get chartsEnergyMixSubtitle => 'Parte del gasto estimado por energía';

  @override
  String get chartsTotal => 'Total';

  @override
  String get chartsNoRecent => 'No hay estimaciones en los últimos 6 meses.';

  @override
  String get chartsEmptyTitle => 'Aún no hay datos para graficar';

  @override
  String get chartsEmptyBody =>
      'Calcula una factura y tus tendencias de gasto aparecerán aquí.';

  @override
  String get privacyOptions => 'Opciones de privacidad';

  @override
  String get advertisement => 'Publicidad';

  @override
  String get privacyPolicyTitle => 'Política de privacidad';

  @override
  String privacyEffectiveDate(String date) {
    return 'Fecha de entrada en vigor: $date';
  }

  @override
  String get privacyIntro =>
      'Mizan es una aplicación gratuita e independiente para estimar facturas de servicios. Esta política explica qué información se guarda en tu dispositivo y cómo funciona la publicidad en la app. No gestionamos cuentas ni servidores.';

  @override
  String get privacyIndependentBody =>
      'Mizan es una herramienta de estimación independiente. No es una factura oficial ni está afiliada, respaldada o conectada a ningún organismo público o proveedor de servicios.';

  @override
  String get privacyLocalTitle => 'Datos guardados en tu dispositivo';

  @override
  String get privacyLocalBody =>
      'Tus datos introducidos, estimaciones guardadas (hasta 50) y preferencias de idioma, tema y fuente se almacenan solo en tu dispositivo y nunca se nos envían. Puedes borrar estimaciones o todo el historial desde la app; desinstalarla elimina los datos locales restantes.';

  @override
  String get privacyAdsTitle => 'Publicidad y consentimiento';

  @override
  String get privacyAdsBody =>
      'La app es gratuita gracias a Google AdMob. El Google Mobile Ads SDK puede recopilar y compartir automáticamente la dirección IP (para estimar la ubicación general), interacciones con la app (inicios, toques y visualizaciones), información de diagnóstico (registros de fallos, tiempo de inicio, bloqueos y consumo de energía) e identificadores de dispositivo o cuenta (ID de publicidad de Android y app set ID). Estos datos se usan para publicidad, análisis y prevención de fraudes, y se cifran en tránsito con TLS. Cuando la ley lo exige, la app pide consentimiento mediante Google User Messaging Platform antes de solicitar anuncios; en la pantalla de inicio aparece un botón Opciones de privacidad para cambiar tu elección. No se solicitan anuncios si se deniega el consentimiento o falta la información necesaria.';

  @override
  String get privacyGoogleBody =>
      'Google trata los datos recopilados por el Mobile Ads SDK según su propia política de privacidad: https://policies.google.com/privacy. Puedes restablecer o eliminar tu ID de publicidad en los ajustes de Android de tu dispositivo.';

  @override
  String get privacyNoCollectTitle => 'Datos que no recopilamos';

  @override
  String get privacyNoCollectBody =>
      'Mizan no tiene cuentas ni inicio de sesión y no solicita tu nombre, correo, teléfono, contactos, fotos, archivos ni ubicación precisa. No vendemos datos personales ni incluimos herramientas de terceros de análisis o informes de fallos más allá del Google Mobile Ads SDK.';

  @override
  String get privacyChildrenTitle => 'Privacidad de los niños';

  @override
  String get privacyChildrenBody =>
      'Mizan está dirigida al público general y no a niños menores de 13 años. No recopilamos a sabiendas información personal de niños. Si crees que un niño ha proporcionado información, contáctanos para ayudarte a eliminarla.';

  @override
  String get privacyRetentionTitle => 'Conservación y eliminación';

  @override
  String get privacyRetentionBody =>
      'El historial local permanece en tu dispositivo hasta que lo borres o desinstales la app. Google conserva los datos que recopila según sus políticas. Puedes usar el botón Opciones de privacidad cuando esté disponible, restablecer tu ID de publicidad o abrir una incidencia para consultarnos sobre esta política.';

  @override
  String get privacyChangesTitle => 'Cambios en esta política';

  @override
  String get privacyChangesBody =>
      'Podemos actualizar esta política cuando cambien la app o los requisitos legales. La versión revisada mostrará una nueva fecha de entrada en vigor en la app y en la página de la política en línea.';

  @override
  String get privacyContactTitle => 'Contacto';

  @override
  String get privacyContactBody =>
      '¿Preguntas, solicitudes o inquietudes sobre privacidad? Abre una incidencia en https://github.com/billelaggab/mizan/issues.';
}
