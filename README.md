# Planificador de actividades: versión con Google

Todos entran con su cuenta de Gmail y cada quien ve la vista de su rol:

- **Coordinador** (máximo 2, incluido el creador): ve y edita todo. Empieza en el Programa.
- **Coordinador de piso** (se elige en Lugar): empieza en Necesidades, la lista de materiales de cada actividad. Puede marcar materiales y actividades como listos.
- **Encargado** (quien tiene una actividad asignada): empieza en "Lo mío". Edita los detalles de sus actividades y ve los costos.
- **Lector** (cualquier otra persona con el enlace): ve el programa, el lugar y la bitácora, pero ningún monto. No edita nada.

Los permisos los aplica Firebase en el servidor (`firestore.rules`), no solo la pantalla. Los costos se guardan aparte (`events/{id}/costs` y `events/{id}/private`), así que a un lector ni siquiera le llegan esos datos.

## Puesta en marcha (unos 15 minutos)

1. **Crear el proyecto.** Entra a <https://console.firebase.google.com>, toca *Agregar proyecto* y ponle un nombre, por ejemplo `actividades-ninos`. Analytics no hace falta.
2. **Activar Google.** Ve a *Build → Authentication → Comenzar → Sign-in method → Google → Habilitar*. Elige tu correo de soporte y guarda.
3. **Crear la base de datos.** Ve a *Build → Firestore Database → Crear base de datos*. Usa el modo **producción** y una región cercana, por ejemplo `us-central1`.
4. **Registrar la app web.** En *Configuración del proyecto (⚙️) → Tus apps*, toca el ícono `</>`, ponle un nombre y **no** marques Hosting en ese paso. Copia los valores de `firebaseConfig`.
5. **Pegar la configuración.** En `public/index.html`, reemplaza el bloque que dice `PEGAR_AQUI` con esos valores. Basta con `apiKey`, `authDomain`, `projectId` y `appId`.
6. **Publicar.** En tu computadora, dentro de esta carpeta, ejecuta:
   ```bash
   npm install -g firebase-tools
   firebase login
   firebase use --add        # elige tu proyecto
   firebase deploy           # sube la página y las reglas de seguridad
   ```
   Al terminar te da la dirección, del tipo `https://actividades-ninos.web.app`.

## Uso

1. Entra con tu Gmail y crea el evento.
2. En **Equipo**, das o quitas el rol de coordinador (máximo 2). Los encargados se agregan solos cuando les asignas una actividad. El coordinador de piso se elige en **Lugar**. A los lectores no hay que agregarlos.
3. Copia el enlace del evento y mándalo por WhatsApp. Quien entre sin estar en el equipo lo ve como lector. Sus actividades aparecen en verde con la etiqueta "Tú", y el filtro "Lo mío" muestra solo esas.
4. Al asignar el encargado de una actividad, puedes elegir a alguien del equipo o agregar un correo nuevo ahí mismo.
5. Si eliges a alguien como coordinador general, queda como coordinador y puede editar todo.

## Notas

- La persona tiene que entrar con **el mismo correo** con que la agregaste.
- El plan gratuito de Firebase (Spark) alcanza de sobra para este uso.
- Para usar un dominio propio (por ejemplo, el de la iglesia), agrégalo en *Hosting → Agregar dominio personalizado* y también en *Authentication → Settings → Dominios autorizados*.
