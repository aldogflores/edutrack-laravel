<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Institucion;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    // Muestra el formulario de login
    public function showLogin()
    {
        return view('auth.login');
    }

    // Procesa el login
    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => ['required', 'email'],
            'contrasena' => ['required'],
        ]);

        $usuario = User::where('email', $credentials['email'])->first();

        if (! $usuario || ! Hash::check($credentials['contrasena'], $usuario->contrasena)) {
            throw ValidationException::withMessages([
                'email' => 'Las credenciales no coinciden con nuestros registros.',
            ]);
        }

        // Un administrador nuevo debe ser aprobado antes de entrar
        if (! $usuario->aprobado) {
            throw ValidationException::withMessages([
                'email' => 'Tu cuenta está pendiente de aprobación.',
            ]);
        }

        Auth::login($usuario);
        $request->session()->regenerate();

        return redirect()->route('dashboard');
    }

    // Muestra el formulario de registro
    public function showRegister()
    {
        $instituciones = Institucion::all();
        return view('auth.register', compact('instituciones'));
    }

    // Procesa el registro
    public function register(Request $request)
    {
        $data = $request->validate([
            'nombre' => ['required', 'string', 'max:100'],
            'apellido' => ['required', 'string', 'max:100'],
            'contrasena' => ['required', 'string', 'min:4'],
            'rol' => ['required', 'in:estudiante,docente,administrador'],
            'departamento' => ['required', 'string', 'max:50'],
            'institucion' => ['required', 'string', 'max:100'],
        ]);

        $institucion = Institucion::firstOrCreate([
            'nombre' => trim($data['institucion']),
            'departamento' => $data['departamento'],
        ]);

        // Solo un administrador por institución
        if ($data['rol'] === 'administrador' && User::where('id_institucion', $institucion->id_institucion)->where('rol', 'administrador')->exists()) {
            throw ValidationException::withMessages([
                'rol' => 'Esta institución ya tiene un administrador.',
            ]);
        }

        $base = strtolower($data['nombre'] . '.' . $data['apellido']);
        $base = preg_replace('/[^a-z0-9.]/', '', $base);
        $email = $base . '@edutrack.edu.bo';

        $contador = 1;
        while (User::where('email', $email)->exists()) {
            $email = $base . $contador . '@edutrack.edu.bo';
            $contador++;
        }

        $data['email'] = $email;
        $data['id_institucion'] = $institucion->id_institucion;
        unset($data['institucion'], $data['departamento']);

        $usuario = User::create($data);

        // El administrador queda pendiente y no inicia sesión
        if ($usuario->rol === 'administrador') {
            $usuario->forceFill(['aprobado' => false])->save();

            return redirect()->route('login')->withErrors([
                'email' => 'Registro recibido. Tu correo es ' . $email . ' y está pendiente de aprobación.',
            ]);
        }

        Auth::login($usuario);
        $request->session()->regenerate();

        return redirect()->route('dashboard');
    }

    // Cierra sesión
    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('home');
    }
}