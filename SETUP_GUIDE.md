# Guía de Configuración - Payroll App Flutter

## 📱 Proyecto Flutter - Sistema de Nómina

Este proyecto Flutter es una aplicación móvil para gestionar nóminas, basado en el backend Laravel del repositorio https://github.com/Emcas152/Payroll

## 🎯 Características Implementadas

### ✅ Módulo de Autenticación
- Login con email y contraseña
- Almacenamiento seguro de tokens
- Validación de sesión automática
- Logout

### ✅ Módulo de Planillas (Payroll)
- Lista de planillas del usuario
- Detalle de planilla con:
  - Ingresos (salario base, bonificaciones)
  - Deducciones
  - Total neto a recibir
  - Estado de pago
- Formato de moneda guatemalteca (Q)
- Indicadores visuales de estado

### ✅ Módulo de Perfil
- Información del usuario
- Datos de la empresa
- Rol del usuario
- Opciones de configuración
- Cierre de sesión

### ✅ Arquitectura
- **State Management**: Provider
- **API Integration**: HTTP con interceptores
- **Almacenamiento Seguro**: Flutter Secure Storage
- **UI/UX**: Material Design 3
- **Temas**: Personalizado con colores corporativos

## 🚀 Configuración del Proyecto

### 1. Requisitos Previos
```bash
# Verificar instalación de Flutter
flutter doctor

# Versión mínima requerida
Flutter SDK: >= 3.0.0
Dart SDK: >= 3.0.0
```

### 2. Instalación
```bash
# Clonar y navegar al proyecto
cd payroll_app

# Instalar dependencias
flutter pub get
```

### 3. Configuración del Backend

#### Opción A: Backend Local
Editar el archivo `.env`:
```env
API_BASE_URL=http://10.0.2.2:8000/api
APP_NAME=Payroll App
```
*Nota: `10.0.2.2` es el localhost para emuladores Android*

#### Opción B: Backend Remoto
```env
API_BASE_URL=https://tu-dominio.com/api
APP_NAME=Payroll App
```

### 4. Configurar el Backend Laravel

En el repositorio Laravel (Payroll), asegúrate de:

1. **Agregar rutas API** en `routes/api.php`:
```php
Route::post('login', 'AuthController@login');
Route::middleware('auth:sanctum')->group(function () {
    Route::get('user', 'AuthController@user');
    Route::post('logout', 'AuthController@logout');
    
    // Rutas de planillas
    Route::get('payrolls/user', 'PayrollController@userPayrolls');
    Route::get('payrolls/{id}', 'PayrollController@show');
    
    // Rutas de empleados
    Route::get('employees', 'EmployeeController@index');
    Route::get('employees/{id}', 'EmployeeController@show');
});
```

2. **Configurar CORS** en `config/cors.php`:
```php
'paths' => ['api/*'],
'allowed_origins' => ['*'],
'allowed_methods' => ['*'],
'allowed_headers' => ['*'],
```

3. **Instalar Laravel Sanctum** (si no está instalado):
```bash
composer require laravel/sanctum
php artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider"
php artisan migrate
```

## 📁 Estructura del Proyecto

```
payroll_app/
├── lib/
│   ├── main.dart                 # Punto de entrada
│   ├── models/                   # Modelos de datos
│   │   ├── user_model.dart
│   │   ├── payroll_model.dart
│   │   └── employee_model.dart
│   ├── providers/                # Gestión de estado
│   │   ├── auth_provider.dart
│   │   ├── payroll_provider.dart
│   │   └── employee_provider.dart
│   ├── screens/                  # Pantallas
│   │   ├── auth/
│   │   │   └── login_screen.dart
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── payroll/
│   │   │   ├── payroll_list_screen.dart
│   │   │   └── payroll_detail_screen.dart
│   │   ├── profile/
│   │   │   └── profile_screen.dart
│   │   └── splash_screen.dart
│   ├── services/                 # Servicios
│   │   └── api_service.dart
│   └── utils/                    # Utilidades
│       └── app_theme.dart
├── assets/
│   ├── images/
│   └── icons/
├── .env
├── pubspec.yaml
└── README.md
```

## 🛠️ Comandos Útiles

### Desarrollo
```bash
# Ejecutar en modo debug
flutter run

# Ejecutar en dispositivo específico
flutter run -d <device_id>

# Listar dispositivos disponibles
flutter devices

# Hot reload (durante ejecución)
r

# Hot restart (durante ejecución)
R
```

### Build
```bash
# Build APK (Android)
flutter build apk --release

# Build App Bundle (Android - Google Play)
flutter build appbundle --release

# Build iOS
flutter build ios --release
```

### Testing
```bash
# Ejecutar tests
flutter test

# Análisis de código
flutter analyze
```

## 🔧 Configuración Adicional

### Android

Editar `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<application
    android:usesCleartextTraffic="true">
```

### iOS

Editar `ios/Runner/Info.plist`:
```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>
```

## 📊 Modelos de Datos

### UserModel
- id, name, email
- roleId, roleName
- companyId, companyName
- isEmployee, avatar

### PayrollModel
- id, headPayrollId, userId, agreementId
- salaryMonth, legalBonus, agreementBonus
- revenue, totalDeduction, total
- workingDays, pay, createdAt

### EmployeeModel
- id, userId, companyId
- uniqueCode, dpi, nit, igss
- address, birthDate, gender
- phone, emergencyContact

## 🎨 Personalización de Tema

Los colores se pueden modificar en `lib/utils/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF2196F3);  // Azul
static const Color secondaryColor = Color(0xFF4CAF50); // Verde
static const Color accentColor = Color(0xFFFF9800);   // Naranja
```

## 🔐 Seguridad

- Tokens almacenados de forma segura con `flutter_secure_storage`
- Comunicación HTTPS en producción
- Validación de sesión automática
- Manejo de errores de autenticación

## 📝 Próximas Características

- [ ] Descarga de PDF de planillas
- [ ] Notificaciones push
- [ ] Gestión de ausencias
- [ ] Solicitud de vacaciones
- [ ] Gráficos y estadísticas
- [ ] Modo offline
- [ ] Biometría para login
- [ ] Multi-idioma

## 🐛 Solución de Problemas

### Error: "Unable to connect to API"
- Verificar que el backend esté ejecutándose
- Verificar la URL en el archivo `.env`
- En Android Emulator, usar `10.0.2.2` en lugar de `localhost`

### Error: "Token expired"
- El token ha expirado, hacer logout y login nuevamente
- Verificar configuración de Sanctum en Laravel

### Error: "CORS policy"
- Configurar CORS en el backend Laravel
- Verificar que `config/cors.php` esté correctamente configurado

## 📞 Soporte

Para soporte adicional, consultar:
- Documentación de Flutter: https://flutter.dev/docs
- Repositorio backend: https://github.com/Emcas152/Payroll

## 📄 Licencia

MIT License

---

**Desarrollado con Flutter & Laravel** 🚀
