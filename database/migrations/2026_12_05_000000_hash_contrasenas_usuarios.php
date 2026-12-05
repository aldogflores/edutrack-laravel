<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

return new class extends Migration
{
    public function up(): void
    {
        // El hash necesita mas espacio que una contraseña normal
        DB::statement('ALTER TABLE usuarios MODIFY contrasena VARCHAR(255) NOT NULL');

        // Cifra las contraseñas que todavia estan en texto plano
        foreach (DB::table('usuarios')->get() as $usuario) {
            if (! str_starts_with($usuario->contrasena, '$2y$')) {
                DB::table('usuarios')
                    ->where('id_usuario', $usuario->id_usuario)
                    ->update(['contrasena' => Hash::make($usuario->contrasena)]);
            }
        }
    }

    public function down(): void
    {
        // No se puede volver a texto plano
    }
};