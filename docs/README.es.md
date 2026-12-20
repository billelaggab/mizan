# Mizan · ميزان

Aplicación Android gratuita (con anuncios) para estimar las facturas de electricidad, gas y agua **antes de recibir la factura oficial**, con gráficos y seguimiento de gastos mensuales. Desarrollada con Flutter.

**Traducciones:** [English](../README.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

---

## Identidad

| | |
|---|---|
| **Nombre árabe** | ميزان |
| **Nombre inglés** | Mizan |
| **Nombre del paquete** | `com.dzair.mizan` |
| **Versión actual** | 1.0.0+1 |
| **Idiomas** | العربية (principal, RTL) · English · Français · Español · Deutsch |
| **Licencia** | Propietaria — todos los derechos reservados |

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
- [ ] **Paso 3:** Sistema de diseño (Modern UI · Material 3 · Modo oscuro)
- [ ] **Paso 4:** Motor de cálculo (electricidad · gas) con pruebas unitarias
- [ ] **Paso 5:** Pantallas de entrada y resultados
- [ ] **Paso 6:** Historial y almacenamiento local
- [ ] **Paso 7:** Gráficos
- [ ] **Paso 8:** Anuncios (AdMob) + consentimiento (UMP)
- [ ] **Paso 9:** Cumplimiento de Google Play (privacidad · permisos · ficha de la tienda)
- [ ] **Paso 10:** Compilación final (AAB) y QA

## Desarrollo

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

Requiere Flutter 3.50+ (Dart 3.14+).

## Estructura del proyecto

```
lib/
├── main.dart              # Punto de entrada
├── app/                   # Inicialización (MizanApp)
└── features/              # Funcionalidades (una carpeta por función)
    └── home/              # Pantalla de inicio
```
