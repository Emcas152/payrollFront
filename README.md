# 📱 Payroll App - Flutter

Aplicación móvil de gestión de nómina construida con Flutter, integrada con el backend Laravel del sistema Payroll.

## 🚀 Basado en

Este proyecto Flutter está diseñado para trabajar con el backend Laravel del repositorio:
**https://github.com/Emcas152/Payroll**

## ✨ Características

- 🔐 **Autenticación segura** - Login con JWT y almacenamiento seguro
- 📊 **Gestión de Planillas** - Visualización de planillas con ingresos y deducciones
- 👤 **Perfil de Usuario** - Información personal y configuración
- 💰 **Formato de Moneda** - Soporte para Quetzales (Q)
- 🎨 **Material Design 3** - UI moderna y responsive
- 📱 **Multi-plataforma** - Android e iOS

## 📋 Requisitos

- Flutter SDK >= 3.0.0
- Dart >= 3.0.0
- Android Studio / VS Code
- Backend Laravel (Payroll) ejecutándose

## 🛠️ Instalación Rápida

```bash
# 1. Clonar o navegar al proyecto
cd payroll_app

# 2. Instalar dependencias
flutter pub get

# 3. Configurar variables de entorno
# Editar el archivo .env con la URL de tu API

# 4. Ejecutar la aplicación
flutter run
```

## ⚙️ Configuración

### 1. Variables de Entorno

Edita el archivo `.env`:

```env
# Para Android Emulator
API_BASE_URL=http://10.0.2.2:8000/api

# Para dispositivo físico (reemplaza con tu IP)
# API_BASE_URL=http://192.168.1.XXX:8000/api

APP_NAME=Payroll App
```

### 2. Backend Laravel

Asegúrate de que el backend tenga los endpoints configurados. Ver **API_DOCUMENTATION.md** para detalles completos.

## 📱 Pantallas

| Pantalla | Descripción |
|----------|-------------|
| **Splash** | Pantalla de carga y validación de sesión |
| **Login** | Autenticación de usuarios |
| **Dashboard** | Inicio con accesos rápidos |
| **Planillas** | Lista de todas las planillas |
| **Detalle** | Información completa de cada planilla |
| **Perfil** | Información del usuario y configuración |

## 🏗️ Arquitectura

```
lib/
├── main.dart                    # Punto de entrada
├── models/                      # Modelos de datos
│   ├── user_model.dart
│   ├── payroll_model.dart
│   └── employee_model.dart
├── providers/                   # State Management (Provider)
│   ├── auth_provider.dart
│   ├── payroll_provider.dart
│   └── employee_provider.dart
├── screens/                     # Pantallas de la app
│   ├── auth/login_screen.dart
│   ├── home/home_screen.dart
│   ├── payroll/
│   └── profile/profile_screen.dart
├── services/                    # Servicios
│   └── api_service.dart
└── utils/                       # Utilidades
    └── app_theme.dart
```

## 📦 Dependencias Principales

- **provider** - State Management
- **http** - Peticiones HTTP
- **flutter_secure_storage** - Almacenamiento seguro de tokens
- **google_fonts** - Fuentes personalizadas
- **intl** - Formato de fechas y números
- **fl_chart** - Gráficos y estadísticas

Ver `pubspec.yaml` para la lista completa.

## 🚀 Comandos Útiles

```bash
# Ver dispositivos disponibles
flutter devices

# Ejecutar en modo debug
flutter run

# Ejecutar en dispositivo específico
flutter run -d <device_id>

# Build APK para Android
flutter build apk --release

# Build App Bundle para Google Play
flutter build appbundle --release

# Análisis de código
flutter analyze

# Tests
flutter test
```

## 📚 Documentación

| Archivo | Descripción |
|---------|-------------|
| **QUICK_START.md** | Guía de inicio rápido |
| **SETUP_GUIDE.md** | Guía detallada de configuración |
| **API_DOCUMENTATION.md** | Documentación de endpoints API |
| **PROJECT_SUMMARY.md** | Resumen completo del proyecto |

## 🔐 Seguridad

- Tokens JWT almacenados con `flutter_secure_storage`
- Comunicación HTTPS en producción
- Validación automática de sesión
- Manejo seguro de credenciales

## 🎨 Tema y Diseño

- Material Design 3
- Colores personalizados
- Modo claro (dark mode próximamente)
- Animaciones suaves
- Diseño responsive

## 🐛 Solución de Problemas

### No se puede conectar a la API
```bash
# Verifica que el backend esté ejecutándose
# En Android Emulator, usa 10.0.2.2 en lugar de localhost
# Verifica la URL en el archivo .env
```

### Error de CORS
```bash
# Configura CORS en el backend Laravel
# Verifica config/cors.php
```

### Token expirado
```bash
# Cierra sesión y vuelve a iniciar
# Verifica la configuración de Sanctum en Laravel
```

## 🎯 Próximas Funcionalidades

- [ ] Descarga de PDF de planillas
- [ ] Notificaciones push
- [ ] Gestión de ausencias y permisos
- [ ] Solicitud de vacaciones
- [ ] Gráficos de ingresos
- [ ] Modo offline
- [ ] Autenticación biométrica
- [ ] Multi-idioma (ES/EN)
- [ ] Tema oscuro

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Licencia

MIT License

## 📞 Recursos

- [Flutter Documentation](https://flutter.dev/docs)
- [Provider Package](https://pub.dev/packages/provider)
- [Laravel Sanctum](https://laravel.com/docs/sanctum)
- [Backend Repository](https://github.com/Emcas152/Payroll)

## ✨ Desarrollado con

- Flutter 💙
- Dart
- Provider
- Material Design 3

---

**¿Listo para empezar?** Lee **QUICK_START.md** para comenzar en minutos 🚀
