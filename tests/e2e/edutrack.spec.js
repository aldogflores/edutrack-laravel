import { test, expect } from '@playwright/test';

async function iniciarSesion(page, correo, clave) {
  await page.goto('/login');
  await page.fill('input[name="email"]', correo);
  await page.fill('input[name="contrasena"]', clave);
  await page.click('button[type="submit"]');
}

test('CP01 - Login correcto como docente', async ({ page }) => {
  await iniciarSesion(page, 'maria@edutrack.edu.bo', '1234');
  await expect(page).toHaveURL(/dashboard/);
});

test('CP02 - Login con contraseña incorrecta', async ({ page }) => {
  await iniciarSesion(page, 'maria@edutrack.edu.bo', '9999');
  await expect(page.getByText('Las credenciales no coinciden')).toBeVisible();
});

test('CP03 - Docente no puede entrar a Usuarios (403)', async ({ page }) => {
  await iniciarSesion(page, 'maria@edutrack.edu.bo', '1234');
  const respuesta = await page.goto('/usuarios');
  expect(respuesta.status()).toBe(403);
});

test('CP04 - Admin puede entrar a Usuarios', async ({ page }) => {
  await iniciarSesion(page, 'roberto@edutrack.edu.bo', '1234');
  const respuesta = await page.goto('/usuarios');
  expect(respuesta.status()).toBe(200);
});