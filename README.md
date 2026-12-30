# Reparar Windows 11 automático.bat

Script **gratuito y libre** para **reparar Windows 11 automáticamente
con un solo doble clic**, sin escribir comandos: ideal si Windows va
lento, da errores o tiene archivos del sistema dañados.
Ejecuta, uno detrás de otro y sin que tengas que escribir nada, los tres
comandos de reparación que trae el propio Windows:

1. **DISM** (`dism /online /cleanup-image /restorehealth`) — repara la
   imagen del sistema descargando los archivos sanos desde Windows Update.
2. **SFC** (`sfc /scannow`) — comprueba los archivos protegidos de Windows
   y sustituye los que estén dañados.
3. **CHKDSK** (`chkdsk c: /f /r`) — programa la comprobación completa del
   disco C: para el siguiente arranque, corrigiendo errores y buscando
   sectores defectuosos.

Al terminar, el equipo **se reinicia solo a los 10 segundos** para que
CHKDSK haga su trabajo al arrancar.

![Ventana de consola ejecutando los tres pasos](captura.svg)

*Ilustración de la ventana que verás al ejecutarlo.*

## Cómo usarlo

1. Descarga el archivo `Reparar Windows 11 automático.bat` de este repositorio
   (ábrelo y pulsa el botón de descargar, o descarga el repositorio
   entero como ZIP desde el botón verde «Code»).
2. **Guarda todo tu trabajo y cierra los programas**, porque al final el
   equipo se reinicia automáticamente.
3. Haz doble clic en `Reparar Windows 11 automático.bat`. Él solo pide permisos de
   administrador: acepta el aviso de Windows (UAC) y ya no tienes que
   tocar nada más.
4. Espera a que acaben los tres pasos. DISM y SFC pueden tardar un buen
   rato (de 10 a 40 minutos según el equipo) y necesitan conexión a
   internet para descargar archivos de reparación.
5. Cuando termine, se reinicia solo. Al arrancar, CHKDSK comprobará el
   disco C: antes de entrar en Windows; esa parte también puede tardar
   bastante, sobre todo si el disco es grande o tiene errores.

## Avisos importantes

- ⚠️ **Reinicio automático:** al acabar los tres pasos, el equipo se
  reinicia en 10 segundos sin preguntar. Guarda todo antes de lanzarlo.
- ⚠️ **No apagues el equipo durante CHKDSK.** Si lo interrumpes a mitad
  de la comprobación del disco puedes dejar el sistema peor de lo que
  estaba. Si es un portátil, déjalo enchufado a la corriente.
- Necesitas ser administrador del equipo (el script pide los permisos
  él solo) y conexión a internet para el paso de DISM.
- El script solo usa herramientas oficiales de Microsoft que ya vienen
  en Windows; no instala nada, no borra tus archivos y no toca tus
  programas. Aun así, como con cualquier reparación, tener copia de
  seguridad de lo importante nunca está de más.
- Está pensado para Windows 11 con el sistema en la unidad C:.

## Licencia

Software libre bajo licencia [GPL v3](LICENSE): úsalo, compártelo y
modifícalo como quieras, manteniendo la misma licencia.
