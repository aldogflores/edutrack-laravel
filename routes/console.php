<?php

use App\Models\User;
use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

Artisan::command('admin:aprobar {email}', function (string $email) {
    $usuario = User::where('email', $email)->where('rol', 'administrador')->first();

    if (! $usuario) {
        $this->error('No existe un administrador con ese correo.');
        return 1;
    }

    $usuario->forceFill(['aprobado' => true])->save();
    $this->info('Administrador aprobado: ' . $email);
})->purpose('Aprueba un administrador pendiente');