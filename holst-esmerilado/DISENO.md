# Andoni Performance · «Holst esmerilado» (concepto visual)

Boceto para presentar una dirección visual alternativa. **No forma parte de la app ni la modifica.**
Datos ficticios («Alex», 10-12-2026). Los objetivos de kcal y macros son inventados y distintos de los que calcula la app.

## Archivos
- `holst-esmerilado.png`: lámina con Inicio, Diario y Plan en modo claro y noche (3000 × 4900).
- `capturas/`: cada pantalla por separado (1170 × 2532).
- `concepto.html`: fuente. Reutiliza la fuente, los iconos y las fotos de `../andoni-performance-cristal/`.
- `exportar.js`: regenera los PNG con Chrome sin interfaz: `node exportar.js <esta carpeta> <carpeta temporal>` (unos 50 s).

## Sistema
- Paleta Holst: #2F5A55, #4D7A73, #6F9B90, #9EC2B3, #CFD8C4, #E8DDCF, #FAF6F0.
- Tres cristales: esmerilado (tarjetas), transparente (sobre fotos) y desenfoque (barra).
- Navegación flotante: Inicio, Progreso, Nutrición y Perfil; «Registrar» pasa al botón +.

## Diferencias con la app actual (a valorar)
- La barra flota sobre el contenido (hoy queda anclada debajo).
- En Inicio, el botón + sustituye a «Añadir comida»; Monta tu plato, Ver ideas y Fuera pasan al consejo del día.
- Diario resume las comidas en una línea de tiempo con su estado (registrada, planificada o vacía).
- Agua y Peso no aparecen en la primera pantalla de Inicio (quedarían más abajo).

## Limitaciones
- Solo imagen: sin interacción, sin pruebas en dispositivo, con texto al 200 % ni con movimiento reducido.
- Contraste estimado, no medido. Antes de adoptarlo, medirlo y comprobar el rendimiento del desenfoque en Android e iPhone.
