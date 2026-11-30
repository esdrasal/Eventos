# Versiones

Cómo publicamos:

1. Cada cambio se prueba primero en el simulador local.
2. Se sube a **beta**: https://esdrasal.github.io/Eventos/beta/. Usa los **datos reales**, así que se prueba con cuidado.
3. Cuando Esdras lo aprueba, se pasa a la versión principal (`/Eventos/`), que es la que abre la app de Play, y se guarda una rama de respaldo (`release/v1.1.0`, etc.).
4. Si algo sale mal, se vuelve a la rama `release/` anterior.

Si un cambio necesita reglas nuevas de Firestore, deben ser compatibles con la versión principal y con beta a la vez.

## Beta (sin publicar)
- (nada pendiente)

## v1.2.0 (30 nov 2026)
- Ya no hay actividades predefinidas: cada organización ve solo las plantillas que crea su equipo. Las categorías se mantienen.
- Nueva opción "Importar plantillas desde una lista" (Categoría | Nombre | minutos | materiales).
- Participantes por actividad: miembros (nombre y correo) o solo nombre; muestra cuántos faltan.
- Organización: nueva pestaña Actividades para ver, crear, editar, borrar, importar y exportar las plantillas.

## v1.1.0 (30 nov 2026)
- Editar el nombre y el correo de un miembro desde Miembros → Editar. El correo se actualiza en todos los eventos de la organización: equipo, actividades, pendientes, reuniones, coordinador de piso y sonido.
- "Hacer admin" y "Quitar de la organización" se movieron dentro de Editar.

## v1.0.0 (30 nov 2026)
- Primera versión en prueba interna de Google Play (`com.vidaplenadev.eventos`).
