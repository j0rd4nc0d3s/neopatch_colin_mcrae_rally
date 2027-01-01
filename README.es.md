# Colin McRae Rally (1998) - parches para PC moderno

**Haz que Colin McRae Rally (PC, 1998) funcione bien en un Windows moderno: panorámico 1920x1080, con un doble clic (la física a 50 Hz está disponible como opción experimental).**

Esta herramienta modifica el `Rally.exe` de **tu propia copia del juego**. No hace nada hasta que lo confirmas y siempre guarda una copia de tu fichero original.

[Read in English](README.md)

---

## Paso 0 - Primero actualiza el juego a la versión 1.5 (europea)

Esta herramienta solo funciona con **Colin McRae Rally actualizado con el parche oficial 1.5 europeo**. Instala el juego desde tu propia copia y, **antes** de usar esta herramienta, instala esa actualización oficial de la editora.

No tienes que adivinar si salió bien: la herramienta comprueba tu `Rally.exe` y, si no es la versión correcta, te lo dice y no cambia nada. La versión americana tiene otro `Rally.exe` y no está soportada.

## Qué necesitas

- Un PC con Windows (7 o superior). No hay que instalar nada.
- **Tu propia copia del juego**, instalada y actualizada a la **1.5 europea** (Paso 0).
- **Un "wrapper" de compatibilidad DirectDraw/Direct3D**, como dgVoodoo2. No está incluido. En PCs modernos este juego antiguo suele necesitarlo para verse bien, sobre todo a 1920x1080.
- Unos cinco minutos.

## Paso a paso (sin conocimientos técnicos)

1. **Descarga el parcheador** desde la [última versión](https://github.com/j0rd4nc0d3s/neopatch_colin_mcrae_rally/releases/latest). En **Assets**, elige `neopatch_colin_mcrae_rally-v1.1.0.zip`.
2. **Descomprímelo.** Clic derecho sobre el `.zip` y **Extraer todo...** (no ejecutes nada desde dentro del zip; no funciona).
3. **Abre la herramienta.** En la carpeta descomprimida, haz doble clic en **`neopatches.bat`**.
   - Si Windows dice *"Windows protegió su PC"*: pulsa **Más información** y luego **Ejecutar de todas formas**. La herramienta son solo ficheros de texto; puedes abrir `neopatches.bat` y `neopatches.ps1` con el Bloc de notas y ver exactamente qué hacen.
4. **Elige el fichero del juego.** Se abre una ventana: selecciona el `Rally.exe` de la carpeta donde está instalado el juego.
   - Forma fácil de encontrarlo: clic derecho en el acceso directo del juego (escritorio o menú Inicio) y **Abrir ubicación del archivo**. Sitios habituales: `C:\Program Files (x86)\Codemasters\Colin McRae Rally` o `C:\Program Files\Codemasters\Colin McRae Rally`.
5. **Elige un perfil** (Enter para `full`) y confirma con `Y` o `S`. La configuración de dgVoodoo2 está activada por defecto. No-CD, la distancia de dibujado doble y las tres opciones de la tabla son independientes y vienen desactivadas.
6. **Listo.** Arranca el juego como siempre.

> Atajo: también puedes **arrastrar `Rally.exe` y soltarlo sobre `neopatches.bat`**.

Si el juego está en `C:\Program Files` o `C:\Program Files (x86)` y sale un error de *acceso denegado*, clic derecho sobre `neopatches.bat` y **Ejecutar como administrador**.

## Novedades de la versión 1.1.0

| Opción del instalador | Qué cambia |
|---|---|
| Xbox D-pad navigation (`xbox-menu`) | Usa la cruceta para navegar por los menús y evita que los gatillos muevan el cursor. Requiere Xidi e instala `Xidi.ini`. |
| Slightly stronger force feedback (`rumble`) | Aumenta la ganancia de vibración un 3,1 % sin superar el máximo de DirectInput. También afecta a volantes. |
| Classic speedometer up to 300 (`hud300`) | Amplía la rueda de velocidad de coches como el Lancia, el RS200 y el Audi. Compone las marcas de 210 a 300 con las cifras y los colores de tu juego. |

Si ya habías aplicado parches, guarda una copia de tu configuración y recupera el `Rally.exe` original de la versión 1.5 europea antes de elegir de nuevo el perfil y las opciones.

## Perfiles

| Perfil | Qué hace | Elígelo si... |
|---|---|---|
| `full` (recomendado) | Arreglo para Windows moderno + panorámico 1920x1080 (física original a 25 Hz) | quieres la mejor experiencia sin cambiar el ritmo del juego |
| `physics` (experimental) | Arreglo para Windows moderno + física a 50 Hz (imagen 4:3 original) | quieres experimentar con una conducción más fluida y aceptas que **el juego puede ir acelerado** |
| `compat` | Solo el arreglo para Windows moderno | el juego no arranca y quieres el cambio mínimo |

### Qué hace cada cambio

- **Arreglo para Windows moderno.** Permite que el juego arranque en Windows 7 y posteriores: sustituye la comprobación de versión de Windows y el acceso directo al hardware VGA para la paleta, que el Windows moderno no permite.
- **Panorámico 1920x1080.** Fuerza un modo de vídeo de 1920x1080, recoloca los menús y el marcador de carrera dentro de un área 4:3 anclada a los bordes de la pantalla, y amplía el campo de visión para que la imagen no salga estirada.
- **Física a 50 Hz (experimental, opcional).** En un jugador el juego simula 50 pasos por segundo en vez de 25, y se siente mucho más fluido. La pantalla partida sigue a 25 Hz.
- **Velocímetro clásico hasta 300** (`hud300`, experimental). En los coches con velocímetro de rueda, el juego genera las cifras del 210 al 300 en pasos de diez. Conserva las unidades y la escala originales. No modifica el HUD digital, el cuentarrevoluciones ni la velocidad del coche.
- **Mayor distancia de dibujado (opcional, desactivada por defecto).** Justo después de cargar cada etapa, el plano lejano del juego, sus dos valores de distancia de objetos y las cinco distancias de visión entre las que el juego elige cuando una etapa cambia su nivel de distancia (de 50 a 250 m en el original) se multiplican por 2, así que la pista y el paisaje se dibujan más lejos. No está probado en todas las configuraciones gráficas y puede hacer que la imagen parpadee a lo lejos; si pasa, responde que no o usa un factor menor (mira el comentario de `patches/draw-distance.patch`).

## Conviene saber

- **La física a 50 Hz es experimental y no forma parte de `full`.** Con el perfil `physics` el juego puede ir **acelerado** (todo se mueve demasiado rápido). Si lo pruebas: **desactiva el suavizado de movimiento** (*Motion Smoothness*) en las opciones del juego y mantén los FPS limitados a **60** en dgVoodoo2 (`FPSLimit = 60`, ya es el valor de la configuración incluida). El resultado varía según el PC; si el juego va demasiado rápido, vuelve a `full`.
- **Repeticiones y fantasmas guardados a 25 Hz** pueden no reproducirse bien con el perfil `physics`. Haz copia de tus partidas guardadas.
- Algunos elementos de pantalla pueden no quedar perfectos en panorámico (por ejemplo los relojes analógicos de algunos coches, la cuenta atrás o la pantalla partida vertical). No se han revisado todos.
- Con resoluciones de más de 2048 píxeles de ancho el juego puede fallar. Si quieres 4K, deja el juego en 1080p y que tu wrapper (por ejemplo dgVoodoo2) lo escale.

## Mi configuración personal (solo como referencia)

Además de los parches, este repositorio incluye la **configuración personal del autor** para las dos herramientas que han sido imprescindibles para jugar a este juego con comodidad:

| Ficheros | Herramienta y versión | Para qué sirve |
|---|---|---|
| [`dgvoodoo/dgVoodoo.conf`](dgvoodoo/dgVoodoo.conf) | dgVoodoo2 **2.87.6** | Hace que el juego se vea bien y renderice hasta 4K |
| [`xidi/Xidi.ini`](xidi/Xidi.ini) | Xidi **v5.0.0** | Jugar con mando de Xbox (Xbox Series X) |

> La configuración de referencia puede variar según el equipo y el mando. La cruceta se ha probado en Colin McRae Rally con un mando Xbox.

dgVoodoo2 y Xidi **no están incluidos**. Descárgalos de sus propias páginas, [dgVoodoo2](https://github.com/dege-diosg/dgVoodoo2) y [Xidi](https://github.com/samuelgr/Xidi); tienen sus propias licencias. Aplícalo **después** de parchear el juego con la herramienta de arriba (el perfil `full` da la imagen a 1920x1080 que dgVoodoo2 escala después).

**Gráficos (dgVoodoo2):** siguiendo las instrucciones del propio dgVoodoo2 para juegos DirectDraw, copia sus `DDraw.dll` y `D3DImm.dll` de 32 bits (x86) junto a `Rally.exe`, y copia también `dgVoodoo.conf` ahí (el parcheador puede hacerlo por ti si respondes que sí a su pregunta de dgVoodoo2; si ya existía uno, se guarda como `dgVoodoo.conf.original`). Esta configuración dibuja con DirectX 12, a pantalla completa y manteniendo la proporción; renderiza a **3840 x 2160** con antialiasing 8x y filtrado 16x, con sincronización vertical activada, con **límite de 60 FPS** (`FPSLimit = 60`; el juego va bien a 60 siempre que el *suavizado de movimiento* esté desactivado en sus opciones) y con la marca de agua de dgVoodoo2 desactivada. En un PC menos potente, baja `Resolution` (por ejemplo `h:1920, v:1080`) y `Antialiasing` (por ejemplo `4x`) en la sección `[DirectX]`.

**Mando de Xbox (Xidi)**

Activa **Xbox D-pad navigation** (`xbox-menu`) al parchear el juego. La opción instala [`Xidi.ini`](xidi/Xidi.ini) y filtra las órdenes verticales del eje Y en los menús, también para otros mandos y volantes. Si solo copias el INI, los gatillos aún pueden mover el cursor.

Si ya tienes Xidi funcionando, conserva tus DLL. Para una instalación nueva con Xidi v5.0.0, copia `winmm.dll`, `dinput.dll` y `Xidi.32.dll` de `Win32` junto a `Rally.exe`. El juego consulta WinMM para los ejes y botones y DirectInput para la vibración. Evita sobrescribir DLL de otras herramientas.

- La cruceta envía las flechas del teclado incluso durante la carrera.
- En las opciones del juego, asigna la dirección al stick izquierdo (eje X), el acelerador a RT y el freno a LT. Los gatillos comparten el eje Y en sentidos opuestos. El movimiento vertical del stick izquierdo se ignora y la vibración usa solo el motor derecho.
La opción independiente `rumble` aumenta la ganancia de los efectos de DirectInput un 3,1 % sin superar el máximo original. También afecta a volantes. No cambia el motor ni la duración de los efectos.

## Deshacer

La herramienta guarda tu fichero original al lado, añadiendo `.original` al final (`Rally.exe.original`). Para volver atrás:

1. Abre la carpeta del juego y activa en el Explorador **Ver -> Mostrar -> Extensiones de nombre de archivo**.
2. Borra (o renombra) el `Rally.exe` parcheado.
3. Renombra `Rally.exe.original` a `Rally.exe`.
4. Si activaste `xbox-menu`, restaura también `Xidi.ini.original` como `Xidi.ini` o retira el INI si antes no existía.

Avanzado: `powershell -File neopatches.ps1 -Restore "C:\ruta\a\Rally.exe"`.

## Problemas frecuentes

| Qué ves | Qué significa / qué hacer |
|---|---|
| *"This file is not one of the versions this tool knows"* | Tu `Rally.exe` no es el europeo 1.5 (otro idioma, sin actualizar, o ya modificado). El mensaje lista las versiones admitidas. Haz el Paso 0 y vuelve a intentarlo. No se ha cambiado nada. |
| *"Access denied"* / *"UnauthorizedAccess"* | Ejecuta `neopatches.bat` como administrador (arriba). |
| La ventana negra se cierra al instante | Abre `neopatches.bat` desde la carpeta descomprimida, no desde dentro del zip. |
| El juego no arranca tras parchear | Restaura el original (ver **Deshacer**) y prueba el perfil `compat`. Comprueba que tu wrapper (dgVoodoo2 o similar) está instalado y funciona. |
| Un antivirus protesta por el juego parcheado | Un `.exe` parcheado puede parecer raro a un antivirus. La herramienta es texto que puedes leer; si dudas, no la uses. |

## Qué hace y qué no hace esta herramienta

- **Solo cambia los bytes indicados** en los ficheros de texto de la carpeta `patches`. No descarga nada ni envía nada a ningún sitio.
- **No contiene ficheros del juego.** Necesitas tu propia copia.
- **No quita protecciones ni comprobaciones de disco, salvo que lo pidas.** La pregunta opcional **No-CD** (por defecto: no) hace que el juego deje de pedir su disco, para PCs sin lector de CD. No instala los archivos del juego: ya deben estar en tu disco duro, de tu propia copia del juego.
- Comprueba el **SHA-256** de tu fichero antes de empezar (no parchea la versión equivocada) y verifica el resultado del perfil cuando no se aplican parches opcionales al ejecutable.

## Probado en

Desarrollado y probado en un PC:

- Placa base: ROG STRIX B650-E-I
- CPU: AMD Ryzen 5 9600X
- RAM: 32 GB DDR5, CL30
- GPU: NVIDIA RTX 5070 Ti

Puede comportarse de otra forma en otro hardware. Se agradecen los informes como issue de GitHub; indica tu versión de Windows, tu tarjeta gráfica y el perfil usado.

## Úsalo bajo tu responsabilidad

Es un proyecto aficionado no oficial, sin relación con la desarrolladora ni la editora del juego. Modificar un programa puede romperlo. La herramienta guarda una copia, pero eres responsable de tus ficheros; haz también copia de tus partidas guardadas. Se ofrece "tal cual", sin garantía de ningún tipo. La licencia MIT de este repositorio cubre solo estos ficheros; no da ningún derecho sobre el juego.

<details>
<summary>Detalles técnicos</summary>

| | |
|---|---|
| `Rally.exe` admitido | Europeo 1.5, 1.114.190 bytes, SHA-256 `0eb6ea9652219b9a35c0a6134bf0cdf316dce21215b724cdfc10ba85eb95982a` |
| También admitido | la misma versión con un parche conocido de compatibilidad con Windows ya aplicado, SHA-256 `c2f1da895e5ef7552db67eb469b73488c8b61e7865bc25d59d83550b244fa042` (lo que hiciera ese parche se queda como estaba) |
| Resultado de `full` desde el primero | SHA-256 `d4966ff651c447cb285147e4b12c041b58bb949b811b18c2dbfb9ecefe554a20` |
| Ficheros de parche | `patches/*.patch` (cada línea: `desplazamiento en hex,bytes nuevos en hex`) |
| Perfiles | `profiles/*.txt` |

Con el cambio experimental de 50 Hz, el paso de tiempo fijo que usa el juego con el suavizado de movimiento es de 20 ms en lugar de 40 ms. `python3 tools/verify-profiles.py stock=<Rally.exe> modern=<otro.exe>` vuelve a comprobar el resultado de cada perfil.

</details>
