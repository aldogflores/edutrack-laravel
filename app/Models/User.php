<?php

namespace App\Models;

use Database\Factories\UserFactory;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Attributes\Hidden;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

#[Fillable(['nombre', 'apellido', 'email', 'contrasena', 'rol', 'id_institucion'])]
#[Hidden(['contrasena', 'remember_token'])]
class User extends Authenticatable
{
    /** @use HasFactory<UserFactory> */
    use HasFactory, Notifiable;

    // Le decimos a Laravel que use la tabla "usuarios" en vez de "users"
    protected $table = 'usuarios';

    // La clave primaria de tu tabla se llama "id_usuario", no "id"
    protected $primaryKey = 'id_usuario';

    // Tu tabla no tiene las columnas created_at / updated_at
    public $timestamps = false;

    // Laravel busca el campo de contraseña como "password" por defecto,
    // le decimos que en tu tabla se llama "contrasena"
    public function getAuthPassword()
    {
        return $this->contrasena;
    }

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'contrasena' => 'hashed',
        ];
    }
}