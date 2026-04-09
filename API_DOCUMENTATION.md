# Integración Backend Laravel - Payroll API

## Endpoints Requeridos

Este documento detalla los endpoints que deben estar disponibles en el backend Laravel para que la aplicación Flutter funcione correctamente.

## 🔐 Autenticación

### POST /api/login
Autentica un usuario y devuelve un token.

**Request:**
```json
{
  "email": "usuario@ejemplo.com",
  "password": "password123"
}
```

**Response (200):**
```json
{
  "token": "1|abcdef123456...",
  "user": {
    "id": 1,
    "name": "Juan Pérez",
    "email": "juan@ejemplo.com",
    "role_id": 6,
    "role_name": "Usuario",
    "selected_company_id": 1,
    "company_name": "Mi Empresa",
    "isEmployee": 1,
    "avatar": null
  }
}
```

### POST /api/logout
Cierra la sesión del usuario.

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200):**
```json
{
  "message": "Sesión cerrada exitosamente"
}
```

### GET /api/user
Obtiene la información del usuario autenticado.

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200):**
```json
{
  "id": 1,
  "name": "Juan Pérez",
  "email": "juan@ejemplo.com",
  "role_id": 6,
  "role_name": "Usuario",
  "selected_company_id": 1,
  "company_name": "Mi Empresa",
  "isEmployee": 1,
  "avatar": null
}
```

## 📊 Planillas (Payroll)

### GET /api/payrolls/user
Obtiene todas las planillas del usuario autenticado.

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "head_payroll_id": 1,
      "user_id": 1,
      "agreement_id": 1,
      "salary_month": 5000.00,
      "legal_bonus": 250.00,
      "agreement_bonus": 500.00,
      "sub_total_revenue": 5750.00,
      "working_days": 15,
      "base_salary": 2500.00,
      "revenue": 5750.00,
      "total_deduction": 450.00,
      "total": 5300.00,
      "pay": 1,
      "created_at": "2024-01-15T10:30:00.000000Z",
      "user_name": "Juan Pérez",
      "employee_code": "EMP001"
    }
  ]
}
```

### GET /api/payrolls/{id}
Obtiene el detalle de una planilla específica.

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200):**
```json
{
  "id": 1,
  "head_payroll_id": 1,
  "user_id": 1,
  "agreement_id": 1,
  "salary_month": 5000.00,
  "legal_bonus": 250.00,
  "agreement_bonus": 500.00,
  "sub_total_revenue": 5750.00,
  "working_days": 15,
  "base_salary": 2500.00,
  "revenue": 5750.00,
  "total_deduction": 450.00,
  "total": 5300.00,
  "pay": 1,
  "created_at": "2024-01-15T10:30:00.000000Z",
  "deductions": [
    {
      "id": 1,
      "name": "IGSS",
      "amount": 250.00
    },
    {
      "id": 2,
      "name": "ISR",
      "amount": 200.00
    }
  ],
  "revenues": [
    {
      "id": 1,
      "name": "Bono productividad",
      "amount": 500.00
    }
  ]
}
```

### GET /api/payrolls/period?month=1&year=2024
Obtiene las planillas de un periodo específico.

**Headers:**
```
Authorization: Bearer {token}
```

**Parameters:**
- month: Número del mes (1-12)
- year: Año (YYYY)

**Response (200):**
```json
{
  "data": [
    // Array de planillas
  ]
}
```

## 👥 Empleados (Employees)

### GET /api/employees
Obtiene la lista de empleados.

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "user_id": 1,
      "company_id": 1,
      "unique_code": "EMP001",
      "dpi": "1234567890101",
      "nit": "12345678",
      "igss": "123456789",
      "address": "Ciudad de Guatemala",
      "birth_date": "1990-01-15",
      "gender": "M",
      "marital_status": "Soltero",
      "phone": "12345678",
      "emergency_contact": "María Pérez",
      "emergency_phone": "87654321",
      "user_name": "Juan Pérez",
      "user_email": "juan@ejemplo.com",
      "company_name": "Mi Empresa",
      "department_name": "TI",
      "job_title": "Desarrollador"
    }
  ]
}
```

### GET /api/employees/{id}
Obtiene el detalle de un empleado específico.

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200):**
```json
{
  "id": 1,
  "user_id": 1,
  "company_id": 1,
  "unique_code": "EMP001",
  "dpi": "1234567890101",
  "nit": "12345678",
  "igss": "123456789",
  "address": "Ciudad de Guatemala",
  "birth_date": "1990-01-15",
  "gender": "M",
  "marital_status": "Soltero",
  "phone": "12345678",
  "emergency_contact": "María Pérez",
  "emergency_phone": "87654321",
  "user_name": "Juan Pérez",
  "user_email": "juan@ejemplo.com",
  "company_name": "Mi Empresa",
  "department_name": "TI",
  "job_title": "Desarrollador"
}
```

### PUT /api/employees/{id}
Actualiza la información de un empleado.

**Headers:**
```
Authorization: Bearer {token}
```

**Request:**
```json
{
  "phone": "87654321",
  "address": "Nueva dirección",
  "emergency_contact": "María López",
  "emergency_phone": "12345678"
}
```

**Response (200):**
```json
{
  "message": "Empleado actualizado exitosamente",
  "data": {
    // Datos actualizados del empleado
  }
}
```

## 📱 Códigos de Respuesta

| Código | Descripción |
|--------|-------------|
| 200 | OK - Solicitud exitosa |
| 201 | Created - Recurso creado exitosamente |
| 400 | Bad Request - Error en la solicitud |
| 401 | Unauthorized - No autenticado |
| 403 | Forbidden - Sin permisos |
| 404 | Not Found - Recurso no encontrado |
| 422 | Unprocessable Entity - Validación fallida |
| 500 | Internal Server Error - Error del servidor |

## 🔧 Implementación en Laravel

### Ejemplo de Controlador de Autenticación

```php
<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\User;

class AuthController extends Controller
{
    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => 'required|email',
            'password' => 'required',
        ]);

        if (!Auth::attempt($credentials)) {
            return response()->json([
                'message' => 'Credenciales inválidas'
            ], 401);
        }

        $user = Auth::user();
        $token = $user->createToken('mobile-app')->plainTextToken;

        return response()->json([
            'token' => $token,
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
                'role_id' => $user->role_id,
                'role_name' => $user->role->name ?? null,
                'selected_company_id' => $user->selected_company_id,
                'company_name' => $user->selectedCompany->company ?? null,
                'isEmployee' => $user->isEmployee,
                'avatar' => $user->avatar,
            ]
        ]);
    }

    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'message' => 'Sesión cerrada exitosamente'
        ]);
    }

    public function user(Request $request)
    {
        $user = $request->user();

        return response()->json([
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'role_id' => $user->role_id,
            'role_name' => $user->role->name ?? null,
            'selected_company_id' => $user->selected_company_id,
            'company_name' => $user->selectedCompany->company ?? null,
            'isEmployee' => $user->isEmployee,
            'avatar' => $user->avatar,
        ]);
    }
}
```

### Ejemplo de Controlador de Planillas

```php
<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Payroll;
use Illuminate\Http\Request;

class PayrollController extends Controller
{
    public function userPayrolls(Request $request)
    {
        $payrolls = Payroll::where('user_id', $request->user()->id)
            ->with(['headPayroll', 'user', 'agreement'])
            ->orderBy('created_at', 'desc')
            ->get();

        return response()->json([
            'data' => $payrolls
        ]);
    }

    public function show($id)
    {
        $payroll = Payroll::with(['deductions', 'revenues'])
            ->findOrFail($id);

        // Verificar que el usuario tenga acceso a esta planilla
        if ($payroll->user_id !== auth()->id() && !auth()->user()->isAdmin()) {
            return response()->json([
                'message' => 'No autorizado'
            ], 403);
        }

        return response()->json($payroll);
    }
}
```

## 🔒 Middleware de Autenticación

Asegúrate de tener configurado el middleware `auth:sanctum` en `routes/api.php`:

```php
Route::middleware('auth:sanctum')->group(function () {
    // Rutas protegidas aquí
});
```

## 📝 Notas Importantes

1. Todos los endpoints protegidos requieren el header `Authorization: Bearer {token}`
2. Las fechas deben estar en formato ISO 8601 (`Y-m-d\TH:i:s.u\Z`)
3. Los montos deben ser números decimales con 2 decimales
4. Los IDs deben ser enteros positivos
5. Los booleanos se representan como 0 o 1

## 🧪 Testing

Puedes probar los endpoints con herramientas como:
- Postman
- Insomnia
- Thunder Client (VS Code Extension)

Ejemplo de prueba con cURL:
```bash
# Login
curl -X POST http://localhost:8000/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"usuario@ejemplo.com","password":"password123"}'

# Obtener planillas
curl -X GET http://localhost:8000/api/payrolls/user \
  -H "Authorization: Bearer {token}"
```
