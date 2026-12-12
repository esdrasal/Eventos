# Versiones

Cómo publicamos:

1. Cada cambio se prueba primero en el simulador local.
2. Se sube a **beta**: https://esdrasal.github.io/Eventos/beta/. Usa los **datos reales**, así que se prueba con cuidado.
3. Cuando Esdras lo aprueba, se pasa a la versión principal (`/Eventos/`), que es la que abre la app de Play, con `./publicar.sh 1.5.4 "resumen"`. El script copia beta, sube la caché, mueve estas notas de Beta a la versión nueva, guarda la rama de respaldo (`release/v1.5.4`) y hace push.
4. Si algo sale mal, se vuelve a la rama `release/` anterior.

Si un cambio necesita reglas nuevas de Firestore, deben ser compatibles con la versión principal y con beta a la vez. Se publican solas en Firebase cuando llegan a `main` (`.github/workflows/reglas.yml`).

## Beta (sin publicar)
_Nada por ahora._

## v1.8.0 (12 dic 2026)
- Quien no asiste: en Detalles › Equipo, los coordinadores marcan a una persona como "No asiste". Arriba de Servir y del Equipo sale "Hay que reemplazar" con lo que tenía (actividades como encargado o participante, coordinador de piso, sonido, foto y video, tareas pendientes). Se reemplaza cada cosa ahí mismo o se pasa todo a una sola persona.

## v1.7.1 (12 dic 2026)
- Arreglo: el botón Transporte en Servir no abría la lista.

## v1.7.0 (12 dic 2026)
- Transporte (en Servir, junto a Necesidades): lista de todo lo que se lleva al evento, agrupada por actividad, más sonido y foto y video. Cada cosa tiene "Se llevó" y "Regresó"; arriba dice cuánto falta por regresar para no dejar nada. Lo marcan los coordinadores, el coordinador de piso y el encargado de cada cosa.
- Foto y video (en Detalles › Lugar): igual que sonido, con encargado y lista de equipo. Aparece en Necesidades, en Lo mío del encargado y en el programa por WhatsApp.
- Reglas: actividades aceptan `taken` y `back`; el evento acepta `venue.av*` y el transporte de sonido (`soundTaken`, `soundBack`).

## v1.6.0 (11 dic 2026)
- Gastos (en Detalles): los coordinadores anotan cada gasto con monto, fecha, quién lo pagó (o "Caja del evento") y si ya se le reembolsó. Se puede ligar a una actividad o tarea. Muestra lo gastado contra lo planificado y cuánto se le debe a cada persona. El equipo lo ve; los lectores no.
- La actividad y la tarea muestran cuánto se ha gastado en ellas frente a su costo planificado.
- En la Bitácora, el costo real sale de los gastos cuando hay alguno. Si no hay, sigue el campo "Costo real" de siempre.
- Reglas: subcolección `expenses` (la lee el equipo, la escriben los coordinadores). Se publican solas al llegar a main.

## v1.5.6 (7 dic 2026)
- Programa: botón "Enviar programa por WhatsApp" en el Guion. Arma una sola imagen con la hora, la actividad, el encargado y los participantes de cada una (más coordinador de piso y sonido). Se comparte directo, se descarga o se envía como texto.
- Al crear o agregar una actividad hay un botón Cancelar. Si ya estaba en el programa, la quita (y quita la plantilla si se acababa de crear). Antes había que terminar el asistente.

## v1.5.5 (2 dic 2026)
- Actividades: los administradores pueden eliminar una categoría. Si tiene actividades, eligen a qué categoría pasan; las que ya están en el programa de un evento no cambian.

## v1.5.4 (2 dic 2026)
- El coordinador de piso ve las pestañas en el mismo orden que los coordinadores (Sembrar, Servir, Agradecer, Detalles). Sigue abriendo en Servir.
- El lector ya no ve la pestaña Bitácora (Agradecer): solo Programa y Lugar.
- El debrief (qué salió bien, qué mejorar, para la próxima vez) ahora es privado del equipo. En eventos anteriores se mueve solo la primera vez que un coordinador abre el evento.

## v1.5.3 (2 dic 2026)
- El coordinador de piso puede agregar tareas en Sembrar, Servir y Agradecer (escribiéndolas, desde las típicas o desde una actividad). No puede editarlas ni borrarlas.
- Reglas: el coordinador de piso puede crear tareas. Hay que publicarlas en Firebase.

## v1.5.2 (2 dic 2026)
- El coordinador de piso puede cambiar el orden del guion arrastrando desde ⋮⋮ (no puede agregar ni quitar actividades).
- Reglas: el coordinador de piso puede cambiar `order` del evento.
- El coordinador de piso puede marcar como listas las tareas de Sembrar, Servir y Agradecer (no puede editarlas).
- Reglas: el coordinador de piso puede cambiar `done`, `doneBy` y `doneAt` de una tarea.

## v1.5.1 (2 dic 2026)
- El coordinador de piso puede anotar y corregir los materiales de cualquier actividad.
- Reglas: el coordinador de piso puede cambiar `materials` y `na` de una actividad, y mover el programa en vivo (`live`). Hay que publicarlas en Firebase para que funcione "Empezar el programa".

## v1.5.0 (1 dic 2026)
- En vivo: pantalla para el día del evento con la actividad actual, cuánto tiempo le queda, quién sigue y el resto del programa. Coordinadores y coordinador de piso pasan a la siguiente; todos lo ven al instante. Avisa "Te toca a ti" y "Prepárate, sigues tú". La pantalla no se apaga mientras está abierta.
- Apuntes en vivo: el equipo anota algo en el momento y queda ligado a la actividad (⭐ Destacado, ⚠️ Mejorar o 📝 Nota, opcional). Se puede anotar sobre una actividad anterior tocándola en la lista. En Agradecer se ven agrupados y los coordinadores pasan los ⭐ a shoutouts y los ⚠️ a "¿Qué mejorar?" con un toque. Los lectores no los ven.
- Reglas: el coordinador de piso puede mover el programa en vivo (campo `live`); subcolección `livenotes` para los apuntes.

## v1.4.0 (1 dic 2026)
- Funciona sin señal: los datos se guardan en el teléfono y se sincronizan al volver la conexión. Aviso de "Sin señal" y "Todo sincronizado". La app abre sin internet.
- Crear evento más corto: solo nombre, fecha, hora y lugar. Sonido, coordinador de piso y personas esperadas se llenan en Detalles si hacen falta, y ya no aparecen como "Falta".
- Duplicar evento (en Detalles): copia guion, encargados y participantes, tareas con fechas corridas, lugar y equipo. No copia bitácora, reuniones ni lo marcado.

## v1.3.1 (1 dic 2026)
- "No requiere" en materiales, costo y personas de una actividad: deja de contar como dato pendiente.

## v1.3.0 (30 nov 2026)
- Cada evento tiene tres etapas: Sembrar (reuniones y tareas previas), Servir (guion, necesidades y tareas del día) y Agradecer (tareas de cierre y bitácora).
- El evento abre en la etapa según la fecha: antes → Sembrar, el día → Servir, después → Agradecer. El coordinador de piso abre en Necesidades; el encargado en Lo mío.
- Las tareas existentes quedan en Sembrar. Cada tarea tiene etapa y se puede mover.
- Organización: nueva pestaña Tareas con las tareas típicas por etapa (empieza vacía). En un evento se cargan con un toque, y cualquier tarea se puede guardar como típica.
- Se quitaron las sugerencias de tareas predefinidas.
- Desde una actividad del día: botones "+ Sembrar" y "+ Agradecer" que crean una tarea previa o de cierre ligada a esa actividad, con su encargado y participantes como involucrados.
- Costo en cada tarea (Sembrar, Servir, Agradecer), total por etapa y desglose en la bitácora. El encargado de la tarea puede anotar el costo.
- Lo mío se ordena por etapa (Sembrar, Servir, Agradecer), cada una con su color e ícono; incluye las actividades donde participas.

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
