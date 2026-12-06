import { test, expect } from '@playwright/test';
import { execFileSync } from 'child_process';

// Los casos se ejecutan en orden y crean sus propios datos
test.describe.configure({ mode: 'serial' });

const id = Date.now().toString(36);
const clave = '1234';
const institucion = `Instituto QA ${id}`;
const correo = (nombre) => `${nombre.toLowerCase()}.${id}@edutrack.edu.bo`;
const admin = correo('Admin');
const docente = correo('Docente');
const alumno = correo('Alumno');
const materia = `Calidad ${id}`;
const materiaAjena = `Redes ${id}`;

const artisan = (...args) => execFileSync('php', ['artisan', ...args]);

async function iniciarSesion(page, email, contrasena = clave) {
  await page.context().clearCookies();
  await page.goto('/login');
  await page.fill('input[name="email"]', email);
  await page.fill('input[name="contrasena"]', contrasena);
  await page.click('button[type="submit"]');
  await page.waitForLoadState('load');
}

async function entrar(page, email) {
  await iniciarSesion(page, email);
  await expect(page).toHaveURL(/dashboard/);
}

async function registrar(page, nombre, rol) {
  await page.context().clearCookies();
  await page.goto('/registro');
  await page.fill('#nombre', nombre);
  await page.fill('#apellido', id);
  await page.fill('#contrasena', clave);
  await page.selectOption('#rol', rol);
  await page.selectOption('#departamento', 'Santa Cruz');
  await page.fill('#institucion', institucion);
  await page.click('button[type="submit"]');
}

async function crearUsuario(page, nombre, rol) {
  await page.goto('/usuarios/create');
  await page.fill('input[name="nombre"]', nombre);
  await page.fill('input[name="apellido"]', id);
  await page.fill('input[name="contrasena"]', clave);
  await page.selectOption('select[name="rol"]', rol);
  await page.locator('input[name="contrasena"]').press('Enter');
  await expect(page.getByText('Usuario creado')).toBeVisible();
}

async function crearMateria(page, nombre, profesor, dia, aula) {
  await page.goto('/materias');
  await page.fill('input[name="nombre"]', nombre);
  await page.selectOption('select[name="id_docente"]', { label: `${profesor} ${id}` });
  await page.selectOption('select[name="dia"]', dia);
  await page.fill('input[name="hora_inicio"]', '08:00');
  await page.fill('input[name="hora_fin"]', '10:00');
  await page.fill('input[name="aula"]', aula);
  await page.getByRole('button', { name: 'Crear', exact: true }).click();
}

async function publicarTarea(page, titulo, fecha, hora) {
  await page.goto('/tareas/create');
  await page.fill('input[name="titulo"]', titulo);
  await page.selectOption('select[name="id_materia"]', { label: materia });
  await page.selectOption('select[name="parcial"]', '1');
  await page.fill('input[name="fecha_limite"]', fecha);
  await page.fill('input[name="hora_cierre"]', hora);
  await page.getByRole('button', { name: 'Publicar tarea' }).click();
  await expect(page.getByText('Tarea publicada')).toBeVisible();
}

async function ponerCalificacion(page, estudiante, parcial, nota) {
  await page.goto('/calificaciones/create');
  await page.fill('input[name="nombre_estudiante"]', `${estudiante} ${id}`);
  await page.selectOption('select[name="id_materia"]', { label: materia });
  await page.selectOption('select[name="parcial"]', parcial);
  await page.fill('input[name="nota"]', nota);
  await page.fill('input[name="fecha"]', '2026-12-01');
  await page.getByRole('button', { name: 'Guardar calificación' }).click();
}

const fila = (page, texto) => page.locator('tbody tr').filter({ hasText: texto });

async function cerrarParcial(page) {
  await entrar(page, admin);
  await page.goto('/materias');
  page.once('dialog', (d) => d.accept());
  await fila(page, materia).getByRole('button', { name: 'Cerrar P1' }).click();
  await expect(fila(page, materia).getByText('Cerrado hasta P1')).toBeVisible();
}

test('CP03 - Registro con institución nueva crea la cuenta', async ({ page }) => {
  await registrar(page, 'Admin', 'administrador');
  await expect(page.getByText('pendiente de aprobación')).toBeVisible();
  await iniciarSesion(page, admin);
  await expect(page.getByText('Tu cuenta está pendiente de aprobación')).toBeVisible();
  artisan('admin:aprobar', admin);
  await entrar(page, admin);
});

test('CP01 - Login con datos correctos muestra el panel', async ({ page }) => {
  await entrar(page, admin);
  await expect(page.getByText(`Bienvenido, Admin ${id}`)).toBeVisible();
});

test('CP02 - Login con contraseña incorrecta muestra error', async ({ page }) => {
  await iniciarSesion(page, admin, '9999');
  await expect(page.getByText('Las credenciales no coinciden')).toBeVisible();
});

test('CP04 - Segundo administrador es rechazado', async ({ page }) => {
  await registrar(page, 'Segundo', 'administrador');
  await expect(page.getByText('Esta institución ya tiene un administrador')).toBeVisible();
});

test('CP05 - Buscar usuario por nombre filtra la lista', async ({ page }) => {
  await entrar(page, admin);
  await crearUsuario(page, 'Docente', 'docente');
  await crearUsuario(page, 'Otro', 'docente');
  await crearUsuario(page, 'Alumno', 'estudiante');
  await page.goto('/usuarios');
  await page.fill('#buscador', 'Alumno');
  await expect(fila(page, alumno)).toBeVisible();
  await expect(fila(page, docente)).toBeHidden();
});

test('CP06 - Docente no puede entrar a Usuarios (403)', async ({ page }) => {
  await entrar(page, docente);
  expect((await page.goto('/usuarios')).status()).toBe(403);
});

test('CP07 - Crear materia con datos válidos', async ({ page }) => {
  await entrar(page, admin);
  await crearMateria(page, materia, 'Docente', 'Lunes', `Aula A ${id}`);
  await expect(page.getByText('Materia creada')).toBeVisible();
  await expect(fila(page, materia)).toContainText('08:00 - 10:00');
});

test('CP08 - Cruce de horario del docente se rechaza', async ({ page }) => {
  await entrar(page, admin);
  await crearMateria(page, `Cruce ${id}`, 'Docente', 'Lunes', `Aula B ${id}`);
  await expect(page.getByText('El docente o el aula ya están ocupados')).toBeVisible();
});

test('CP09 - Publicar tarea muestra la hora de cierre', async ({ page }) => {
  await entrar(page, docente);
  await publicarTarea(page, 'Tarea abierta', '2030-12-31', '23:59');
  await expect(fila(page, 'Tarea abierta')).toContainText('Cierra: 23:59');
});

test('CP10 - Entrega antes del cierre queda Entregado', async ({ page }) => {
  await entrar(page, alumno);
  await page.goto('/tareas');
  const tarea = fila(page, 'Tarea abierta');
  await tarea.locator('input[type="file"]').setInputFiles({
    name: 'trabajo.txt', mimeType: 'text/plain', buffer: Buffer.from('mi trabajo'),
  });
  await tarea.getByRole('button', { name: 'Subir' }).click();
  await expect(tarea).toContainText('Entregado');
});

test('CP11 - Tarea cerrada no permite subir', async ({ page }) => {
  await entrar(page, docente);
  await publicarTarea(page, 'Tarea vencida', '2020-01-01', '08:00');
  await entrar(page, alumno);
  await page.goto('/tareas');
  const tarea = fila(page, 'Tarea vencida');
  await expect(tarea).toContainText('Tarea cerrada');
  await expect(tarea.getByRole('button', { name: 'Subir' })).toHaveCount(0);
});

test('CP12 - Docente califica una entrega', async ({ page }) => {
  await entrar(page, docente);
  await page.goto('/tareas');
  const tarea = fila(page, 'Tarea abierta');
  await tarea.locator('input[name="nota"]').fill('100');
  await tarea.getByRole('button', { name: 'Guardar' }).click();
  await expect(page.getByText('Nota guardada')).toBeVisible();
});

test('CP13 - Estudiante ve su nota', async ({ page }) => {
  await entrar(page, alumno);
  await page.goto('/tareas');
  await expect(fila(page, 'Tarea abierta')).toContainText('Nota: 100');
});

test('CP14 - Calificación repetida se rechaza', async ({ page }) => {
  await entrar(page, docente);
  await ponerCalificacion(page, 'Alumno', '1', '87');
  await expect(page.getByText('Calificación registrada')).toBeVisible();
  await ponerCalificacion(page, 'Alumno', '1', '60');
  await expect(page.getByText('Esa nota ya existe')).toBeVisible();
});

test('CP15 - Nota final calculada: P1 = 92,2 y final 32', async ({ page }) => {
  await entrar(page, alumno);
  await page.goto('/calificaciones');
  const resumen = page.locator('table').first().locator('tbody tr').filter({ hasText: materia });
  await expect(resumen.locator('td').nth(1)).toHaveText('92.2');
  await expect(resumen.locator('td').nth(4)).toContainText('32');
});

test('CP16 - Docente ve solo sus materias', async ({ page }) => {
  await entrar(page, admin);
  await crearMateria(page, materiaAjena, 'Otro', 'Martes', `Aula C ${id}`);
  await expect(page.getByText('Materia creada')).toBeVisible();
  await entrar(page, docente);
  for (const ruta of ['/tareas', '/calificaciones', '/horario']) {
    await page.goto(ruta);
    await expect(page.locator('body')).toContainText(materia);
    await expect(page.locator('body')).not.toContainText(materiaAjena);
  }
});

test('CP17 - Parcial cerrado bloquea la edición de notas', async ({ page }) => {
  await cerrarParcial(page);
  await entrar(page, docente);
  await page.goto('/calificaciones');
  await fila(page, materia).getByRole('link', { name: 'Editar' }).click();
  await page.fill('input[name="nota"]', '50');
  await page.getByRole('button', { name: 'Actualizar calificación' }).click();
  await expect(page.getByText('ya está cerrado')).toBeVisible();
});

test('CP19 - Parcial cerrado dentro del plazo se puede reabrir', async ({ page }) => {
  await entrar(page, admin);
  await page.goto('/materias');
  page.once('dialog', (d) => d.accept());
  await fila(page, materia).getByRole('button', { name: 'Reabrir P1' }).click();
  await expect(page.getByText(/reabierto/i)).toBeVisible();
});

test('CP18 - Pasados 7 días no se puede reabrir', async ({ page }) => {
  await cerrarParcial(page);
  // Simula que el parcial se cerró hace 8 días
  artisan('tinker', `--execute=App\\Models\\Materia::where('nombre', '${materia}')->update(['cerrado_p1_en' => now()->subDays(8)]);`);
  await page.reload();
  await expect(fila(page, materia)).toContainText('Plazo para reabrir vencido');
  await expect(fila(page, materia).getByRole('button', { name: 'Reabrir P1' })).toHaveCount(0);
});

test('CP20 - Alumno con promedio menor a 51 aparece en riesgo', async ({ page }) => {
  await entrar(page, admin);
  await crearUsuario(page, 'Riesgo', 'estudiante');
  await entrar(page, docente);
  await ponerCalificacion(page, 'Riesgo', '2', '30');
  await expect(page.getByText('Casos en riesgo (promedio de exámenes menor a 51): 1')).toBeVisible();
  await expect(page.getByText(`Riesgo ${id} · ${materia}: 30`)).toBeVisible();
});
