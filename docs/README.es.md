<div align="center">

# Mizan · ميزان

Aplicación Android gratuita (con anuncios) para estimar las facturas de electricidad, gas y agua **antes de recibir la factura oficial**, con gráficos y seguimiento de gastos mensuales. Desarrollada con Flutter.

**Traducciones:** [English](../README.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

![Mizan — calculadora inteligente de facturas](play/store-listing/assets/feature_graphic_1024x500.png)

</div>

---

## Identidad

| | |
|---|---|
| **Nombre árabe** | ميزان |
| **Nombre inglés** | Mizan |
| **Nombre del paquete** | `com.dzair.mizan` |
| **Versión actual** | 1.0.0+1 |
| **Idiomas** | العربية (principal, RTL) · English · Français · Español · Deutsch |
| **Licencia** | [Licencia Apache 2.0](../LICENSE) |

## Funciones previstas

- Estimación de facturas de electricidad y gas (tarifa progresiva por tramos, tarifas doble y triple horaria).
- Estimación de la factura de agua (próximamente).
- Calculadora de salario y presupuesto mensual (próximamente).
- Gráficos de líneas y barras para la evolución del consumo.
- Almacenamiento 100 % local, funciona sin conexión.
- Alertas inteligentes al superar los umbrales de consumo.
- Interfaz moderna Material 3 con modo oscuro.

> ⚠️ **Aviso:** Mizan es una herramienta de estimación independiente. No es una factura oficial ni representa a ninguna entidad pública o proveedor de servicios.

## Estado

- [x] **Paso 1:** Esqueleto del proyecto + paquete `com.dzair.mizan` + nombre `Mizan` + sincronización con GitHub
- [x] **Paso 2:** Localización (ar · en · fr · es · de), RTL y selector de idioma
- [x] **Paso 3:** Sistema de diseño (Modern UI · Material 3 · Modo oscuro · fuentes árabe/latina)
- [x] **Paso 4:** Motor de cálculo (electricidad · gas) con pruebas unitarias
- [x] **Paso 5:** Pantallas de entrada y resultados
- [x] **Paso 6:** Historial y almacenamiento local
- [x] **Paso 7:** Gráficos
- [x] **Paso 8:** Anuncios (AdMob) + consentimiento (UMP)
- [x] **Paso 9:** Cumplimiento de Google Play (privacidad · permisos · ficha de la tienda)
- [x] **Paso 10:** Compilación final (AAB) y QA

## Desarrollo

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

Requiere Flutter 3.50+ (Dart 3.14+).

## Sistema de diseño

- Tema Material 3 (`lib/core/theme/app_theme.dart`) con paletas clara y oscura generadas a partir del color de marca esmeralda `#0E7A5A`. La apariencia sigue al sistema o puede forzarse a claro/oscuro; la elección se guarda en `SharedPreferences` (clave `app.themeMode`).
- Fuentes árabe + latina integradas (licencia SIL Open Font License, ver `assets/fonts/licenses/`): **Cairo** (predeterminada), **Tajawal** y **Alyamama**. El usuario elige la fuente; la elección se guarda en `SharedPreferences` (clave `app.font`).
- Los tokens de espaciado, radios, colores y tipografía están en `lib/core/theme/`.
- Pantalla de inicio: banner degradado, tarjetas de calculadoras (electricidad, gas, agua, salario/presupuesto) y aviso legal.

## Motor de cálculo

El motor de facturación está escrito en Dart puro en `lib/features/calculator/domain/`, sin dependencias de Flutter, y está totalmente cubierto por pruebas unitarias (`test/calculator_test.dart`, 66 casos).

Alcance: electricidad de baja tensión (`54M`, `54NM` progresivas; `51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM` por tramos horarios), gas natural a baja presión (`23M`, `23NM`) y facturas combinadas de electricidad + gas. Todos los importes son trimestrales (3 meses / 90 días) en dinares argelinos, sin impuestos (HT) salvo indicación contraria. Las reglas siguen el simulador oficial de facturas de la CREG (`mouhakat.creg.dz`) y las tarifas de la decisión CREG n.º D/22-15/CD (vigentes desde el 1 de enero de 2016).

- **Electricidad – progresiva (DA/kWh HT):** `54M` 0–125: 1,7787 · 125–250: 4,1789 · 250–1000: 4,8120 · >1000: 5,4796. `54NM` empieza en 4,1789 para 0–250, luego 4,8120 y 5,4796. El IVA es del 9 % en los dos primeros tramos y del 19 % por encima.
- **Electricidad – tramos horarios (DA/kWh HT):** `51` Punta 8,1147, Llano 2,1645, Valle 1,2050; `52` Punta 8,1147, Fuera de punta 1,7807; `53` Día 4,8698, Noche 1,2050. El IVA reducido del 9 % cubre los primeros 250 kWh de forma proporcional entre los tramos; el resto tributa al 19 %.
- **Cargo fijo de electricidad:** `(redevance + PMD × MAD) × 3` con IVA del 9 %. `54M`/`54NM`: 4,37 DA/kW/mes; `51`: 286,44 DA/mes + 29,85 DA/kW/mes; `52`: 66,40 + 29,85; `53`: 66,40 + 14,81. Opciones de PMD: 4, 6, 12, 20, 40, 60, 80 kW.
- **Gas (DA/termia HT, 1 termia = m³ × PCS):** `23M` 0–1125: 0,1682 (9 %) · 1125–2500: 0,3245 (9 %) · 2500–7500: 0,4025 (19 %) · >7500: 0,4599 (19 %). `23NM` 0–2500: 0,3245 (9 %) · 2500–7500: 0,4025 (19 %) · >7500: 0,4599 (19 %). PCS por defecto: 9,45 termia/m³ (rango aceptado 8–12); cargo fijo: 28,50 DA/mes (85,50 DA/trimestre, IVA 9 %).
- **Derechos e impuestos:** el derecho fijo de radio/TV solo se aplica al uso doméstico en tarifas eléctricas `M`: 0 hasta 70 kWh, 25 hasta 190 kWh, 100 hasta 390 kWh, 200 por encima (sobre el total de kWh eléctricos de la factura). Impuesto de vivienda trimestral: 150 DA (chef-lieu) o 75 DA (otros) para tarifa doméstica, 600 / 300 DA para no doméstica; en facturas combinadas decide la tarifa eléctrica. Timbre para pago en efectivo: `max(5 DA, ceil(1 % × neto))`; otros medios de pago no pagan.
- **Apoyo del Estado (solo electricidad, descontado después del IVA):** las wilayas del sur (01, 03, 07, 08, 11, 30, 33, 37, 39, 47 y 49–58) otorgan el 65 % de (energía eléctrica HT + cargo fijo HT) a hogares y agricultores, y el 25 % a otras actividades económicas. Las wilayas de los Altos Plateaus (17, 32, 45) otorgan el 10 % del importe del consumo eléctrico HT. El gas nunca se subvenciona. Los límites anuales (12 000 / 200 000 kWh) no se prorratean ni se aplican en una estimación trimestral, igual que el simulador oficial; en Altos Plateaus el motor aplica la regla documentada del 10 % sobre un consumo correctamente tramitado (el simulador web tiene un fallo de tarificación en `54M`).
- **Redondeo y extras:** el HT de cada tramo se redondea al céntimo (mitad hacia arriba) antes de calcular el IVA; los totales suman las líneas redondeadas. Los promedios diarios dividen entre 90 días. La contribución de transparencia (0,70 DA/kWh y 0,0007 DA/termia) es solo informativa y nunca se añade al total.
- **Diferencias menores:** el simulador muestra una diferencia de 0,01 DA en raras igualdades de redondeo y en el redondeo de facturas combinadas; el motor mantiene un redondeo determinista de mitad hacia arriba. La lista de wilayas del sur sigue la geografía real (50 Bordj Badji Mokhtar incluida, 34 Bordj Bou Arreridj excluida), mientras que la configuración del simulador tiene una errata.

## Pantallas de entrada y resultados

`lib/features/calculator/presentation/` ofrece el formulario Material 3 y el desglose del resultado; las tarjetas de electricidad y gas de la pantalla de inicio abren directamente el modo correspondiente (agua y salario siguen marcadas como *próximamente*).

- **Modo de energía:** electricidad, gas o electricidad + gas en una factura trimestral combinada.
- **Electricidad:** elección entre las 8 tarifas (`54M`, `54NM`, `51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM`), un total trimestral de kWh para tarifas progresivas o un campo por franja horaria, y selección de la potencia contratada PMD (4 a 80 kW).
- **Gas:** elección de `23M` o `23NM` e introducción del consumo como volumen (m³), directamente en termias (th) o a partir de dos lecturas del contador (actual − anterior). El PCS es 9,45 th/m³ por defecto y admite de 8 a 12.
- **Ajustes:** tipo de uso (hogar, agricultura, profesional), wilaya (las 58, con aviso de zona para el sur y los Altos Plateaus), tipo de municipio (chef-lieu u otro; forzado en Argel, Annaba, Constantina y Orán) y forma de pago (efectivo u otra).
- **Validación:** los campos numéricos aceptan dígitos latinos o árabe-índicos y `.`, `,` o `٫` como separador decimal; los errores (vacío, no numérico, negativo, PCS fuera de rango, contador invertido) se muestran en línea y localizados.
- **Resultados:** total a pagar con equivalente mensual, una tarjeta de desglose por energía (cada línea con cantidad × precio unitario y TTC, luego consumo HT, cargo fijo, IVA 9 %/19 % y TTC), una tarjeta de impuestos y derechos (IVA, apoyo del Estado, derecho radio/TV, impuesto de vivienda, neto, timbre, total final), una tarjeta de promedios (diario kWh o th, coste energético diario, estimación mensual, contribución de transparencia solo informativa) y el aviso legal.

Las pruebas de widgets, formato y análisis de números están en `test/calculator_ui_test.dart`, `test/calculator_data_test.dart` y `test/number_input_test.dart`.

## Historial y almacenamiento local

Cada cálculo correcto se guarda automáticamente en un historial sin conexión almacenado en `SharedPreferences` (clave `calculator.history`, del más reciente al más antiguo, máximo 50 entradas). La pantalla de inicio muestra las tres últimas estimaciones con un botón *Ver todo* que abre la pantalla de historial; al tocar una tarjeta se vuelve a abrir el desglose completo del resultado.

- Las entradas guardan todos los datos de la factura (modo, tarifas, kWh/franjas/PMD, volumen/th/PCS del gas, uso, wilaya, tipo de municipio, forma de pago) y una marca de tiempo UTC; el resultado se recalcula con el mismo motor determinista al abrirse, por lo que las estimaciones guardadas y las nuevas siempre coinciden.
- La pantalla de historial permite eliminar una entrada y borrar todas tras un diálogo de confirmación; las entradas corruptas o antiguas se omiten sin perder el resto del historial.
- Las etiquetas, fechas y diálogos están localizados en los cinco idiomas; las marcas de tiempo usan los nombres de mes de la configuración regional con dígitos latinos.
- Pruebas: `test/history_test.dart` (serialización, controlador, persistencia, límite, corrupción) y `test/history_ui_test.dart` (guardar, reabrir, eliminar, borrar, persistencia tras reinicio, árabe RTL).

## Gráficos

`lib/features/calculator/presentation/charts_page.dart` convierte el historial guardado en visualizaciones, accesible desde la tarjeta *Gráficos* de la pantalla de inicio o el icono de gráfico de la barra del historial.

- **Gasto mensual estimado:** gráfico de barras agrupadas de los últimos 6 meses naturales, separando electricidad y gas (energía TTC) por mes, con el total de 6 meses y el promedio mensual. Los meses se etiquetan en la configuración regional actual con dígitos latinos y el diseño se adapta a RTL.
- **Distribución del gasto energético:** gráfico de anillo con la parte e importe de electricidad frente a gas en todas las estimaciones guardadas, con un total compacto en el centro y etiquetas semánticas accesibles.
- La agregación en Dart puro está en `lib/features/calculator/domain/history_stats.dart` (`HistoryStats.monthlySpend`, `HistoryStats.energyMix`); un historial vacío muestra un mensaje localizado en lugar de gráficos.
- Pruebas: `test/history_stats_test.dart` (agrupación mensual, cambio de año, entradas fuera de la ventana, repartos) y `test/charts_ui_test.dart` (estado vacío, gráficos desde facturas guardadas, acceso desde el historial, árabe RTL y diseño estrecho).

## Anuncios y consentimiento

La app es gratuita gracias a los banners de Google AdMob, condicionados al flujo de consentimiento de Google User Messaging Platform (UMP) incluido en `google_mobile_ads` 9.3.0.

- **Flujo de consentimiento al inicio** (`lib/core/ads/`): en cada arranque la app solicita una actualización de la información de consentimiento, muestra el formulario UMP si es necesario, actualiza `canRequestAds()` y el requisito de opciones de privacidad, y después inicializa el Mobile Ads SDK. Cualquier fallo de red, consentimiento o SDK se captura y deja los anuncios desactivados sin afectar a las calculadoras.
- **Control por consentimiento:** solo se solicitan banners cuando UMP lo permite. `AdBanner` se colapsa a nada mientras el consentimiento está pendiente, denegado o el anuncio falla al cargar, sin mover el resto del diseño.
- **Ubicación:** un banner adaptativo anclado al final de la pantalla de inicio y otro al final del desglose del resultado. Cada espacio se etiqueta como *Publicidad* (traducido a los cinco idiomas, con etiqueta semántica) y nunca tapa botones ni contenido.
- **Opciones de privacidad:** cuando UMP lo exige, aparece en la pantalla de inicio (sobre el banner) un botón localizado *Opciones de privacidad* que reabre el formulario de opciones de privacidad.
- **Configuración:** por defecto se usan los IDs de prueba oficiales de Google (banner `ca-app-pub-3940256099942544/9214589741`, ID de app `ca-app-pub-3940256099942544~3347511713`). Para una versión de producción define el banner con `--dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...` y añade `admobAppId=ca-app-pub-...~...` en `android/gradle.properties`; el manifiesto lee `${admobAppId}`. Para pruebas de consentimiento: `--dart-define=ADMOB_CONSENT_DEBUG_GEOGRAPHY=eea|us|other` y `--dart-define=ADMOB_CONSENT_TEST_DEVICE_IDS=<hashed-id,...>`.
- Pruebas: `test/ads_test.dart` (IDs de prueba, control por consentimiento, manejo de errores, actualización del formulario de privacidad, seguridad al liberar) y `test/ads_ui_test.dart` (inicialización al arranque, visibilidad/acción de opciones de privacidad, árabe RTL, consentimiento denegado, fallo de banner en inicio y resultados).

## Compilación de lanzamiento y QA

La versión `1.0.0+1` (versionName `1.0.0`, versionCode `1`) está lista para Play Console una vez proporcionados los ID de AdMob de producción y el almacén de claves de carga.

- **Firma:** `android/app/build.gradle.kts` lee `android/key.properties` (`keyAlias`, `keyPassword`, `storeFile`, `storePassword`) cuando existe y firma las builds release con la clave de carga; sin él, las builds release locales usan la firma de depuración solo para QA. `android/key.properties`, `*.jks` y `*.keystore` están ignorados por Git. Activa Play App Signing.
- **Compilación:** añade `admobAppId=ca-app-pub-...~...` a tus propiedades de Gradle de usuario y ejecuta `flutter build appbundle --release --dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...`. Salida: `build/app/outputs/bundle/release/app-release.aab`.
- **Verificación:** `flutter analyze` sin avisos, 167 pruebas superadas (`flutter test`), y un AAB release firmado compilado y verificado localmente (paquete `com.dzair.mizan`, versionName `1.0.0`, versionCode `1`, minSdk 24, targetSdk 36, etiqueta `Mizan`, solo permisos normales). Los pasos de QA manual en dispositivo están en `docs/play/release-checklist.md`.

## Cumplimiento de Google Play y privacidad

El material de envío a Google Play está en `docs/play/`; la política alojada es `docs/privacy-policy.html` (cinco idiomas, árabe RTL, compatible con modo claro/oscuro; publícala con GitHub Pages desde `/docs`).

- **Política de privacidad en la app:** un botón *Política de privacidad* al pie de la pantalla de inicio abre una página sin conexión traducida a los cinco idiomas (fecha de entrada en vigor `2026-12-21`): almacenamiento solo local, datos de Google Mobile Ads, consentimiento UMP, privacidad de los niños, conservación y contacto mediante el gestor de incidencias.
- **Permisos:** solo permisos normales (`INTERNET` y los del SDK de anuncios: `AD_ID`, `ACCESS_NETWORK_STATE`, Privacy Sandbox); sin ubicación, cámara, micrófono, contactos, almacenamiento ni permisos en tiempo de ejecución. Consulta `docs/play/permissions.md`.
- **Respuestas de Play Console:** `docs/play/data-safety.md` (tipos de datos de Google Mobile Ads, finalidades, cifrado), `docs/play/app-content.md` (anuncios, acceso, clasificación, público 13+, ID de publicidad, independencia) y `docs/play/store-listing/` (títulos, descripciones corta/larga y notas de versión en `en`, `ar`, `fr`, `es`, `de`, dentro de los límites de Play y con el aviso de solo estimación).
- **Lista de verificación de lanzamiento:** `docs/play/release-checklist.md` cubre el alojamiento de la política, la sustitución de los ID de prueba de AdMob por los de producción (`admobAppId` en Gradle + `--dart-define=ADMOB_ANDROID_BANNER_ID=...`), la firma con la clave de carga, la compilación y verificación del AAB, las pruebas de calidad y el despliegue.
- **Pruebas de control:** `test/privacy_policy_ui_test.dart` (política sin conexión, árabe RTL, pantalla estrecha en todos los idiomas) y `test/play_compliance_test.dart` (la política alojada coincide con las cadenas ARB, límites de longitud de la ficha, declaraciones obligatorias, permisos del manifiesto, escaneo de marcas prohibidas).

## Licencia

El proyecto se distribuye bajo la [Licencia Apache 2.0](../LICENSE).
Copyright 2026 Billel Aggab. Consulta [NOTICE](../NOTICE) para las atribuciones y avisos de terceros.
Las fuentes integradas siguen bajo SIL Open Font License 1.1 (ver `assets/fonts/licenses/`).

## Estructura del proyecto

```
lib/
├── main.dart              # Punto de entrada (carga las preferencias)
├── app/                   # Inicialización (MizanApp)
├── core/                  # Infraestructura compartida
│   ├── ads/               # Banner AdMob, controlador y ámbito de consentimiento UMP
│   ├── legal/             # Página de política de privacidad sin conexión
│   ├── l10n/              # Archivos ARB + AppLocalizations generadas
│   ├── localization/      # Controlador de idioma, ámbito y delegados
│   ├── theme/             # Colores, tipografía, espaciado y temas
│   ├── widgets/           # Widgets compartidos (logo, menú de elección…)
│   └── app_info.dart      # Metadatos de la aplicación
└── features/              # Funcionalidades (una carpeta por función)
    ├── calculator/        # Motor de facturación (domain/), historial local (data/) + interfaz de entrada/resultados/gráficos (presentation/)
    └── home/              # Pantalla de inicio + widgets
assets/
└── fonts/                 # Cairo, Tajawal, Alyamama + licencias OFL
```
