# PageViews en Flutter — Onboarding App

Proyecto desarrollado para la materia de **Desarrollo Móvil** como parte de la Nota 3 · Exposición Flutter.

Una aplicación de onboarding funcional construida con **Flutter**, que demuestra el uso del widget `PageView` para crear pantallas navegables con gestos de deslizamiento (swipe).

---

## Tecnologías utilizadas

- **Flutter** — Framework principal
- **Dart** — Lenguaje de programación
- **Widgets clave:**
  - `PageView.builder` — Renderizado eficiente de páginas
  - `PageController` — Control programático de navegación
  - `AnimatedContainer` — Indicadores de puntos animados
  - `onPageChanged` — Detección de cambio de página en tiempo real

---

## Cómo correr el proyecto

```bash
git clone 
cd pageviews_flutter
flutter pub get
flutter run
```

---

## 📁 Estructura del proyecto
lib/

├── main.dart

├── pages/

│   └── onboarding_page.dart

└── widgets/

├── dot_indicator.dart

└── onboarding_content.dart

---

## Funcionalidades

- Navegación entre pantallas con **swipe horizontal**
- **Indicadores animados** que reaccionan al cambio de página
- Botón **Siguiente** que avanza con `PageController`
- Botón **¡Comenzar!** en la última pantalla
- Compatible con Android e iOS

---

## Apps reales que usan PageView

| App | Uso |
|-----|-----|
| **TikTok** | PageView vertical para navegar entre videos |
| **WhatsApp** | PageView horizontal entre Chats, Novedades y Llamadas |
| **Instagram** | PageView horizontal entre Inicio, Reels y Perfil |

---

**Pulido Rincón Javier Gustavo**  
Materia: Desarrollo Móvil · Nota 3

