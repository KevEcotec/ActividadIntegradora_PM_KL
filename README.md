# ActividadIntegradora_PM_KL
Desarrollo de los entregables para la actividad integradora 1, de la materia de Programación Movil, del Bimestre 6 de 2026.

## Descripción de la aplicación

**Explorador de personajes de Rick and Morty** es una aplicación desarrollada con Flutter y Dart para la actividad integradora de Programación para Dispositivos Móviles de la Universidad Ecotec. Permite consultar un catálogo de personajes de la serie a partir de los datos de la [Rick and Morty API](https://rickandmortyapi.com/documentation).

Al abrir la aplicación, se carga la primera página del catálogo. Los personajes aparecen en tarjetas con su imagen, nombre y especie. El usuario puede buscar por nombre entre los personajes cargados, limpiar la búsqueda o actualizar el catálogo. Al tocar una tarjeta, se abre una ficha con una imagen más grande, el nombre, la especie y el estado del personaje en español.

La aplicación muestra un indicador mientras espera la respuesta de la API. Si la consulta falla, presenta un mensaje y permite reintentar desde la misma pantalla. También cuenta con una pantalla de **Configuración**, donde el usuario puede elegir entre el tema claro y el oscuro. La preferencia se guarda con `shared_preferences` y se recupera al volver a abrir la aplicación.

El proyecto aplica los conceptos trabajados en clase: consumo de una API REST con `http` y `async/await`, transformación de JSON mediante el modelo `Personaje`, navegación entre pantallas con `Navigator` y validación de un formulario de búsqueda.

Funcionamiento de app, ejecutada desde el navegador:
<img width="1916" height="1015" alt="image" src="https://github.com/user-attachments/assets/ada864f4-5c32-4a60-8ac5-e1dab24341b3" />

Búsqueda de personajes por el nombre:

<img width="1917" height="1011" alt="image" src="https://github.com/user-attachments/assets/803f5300-87f7-47fc-afeb-6698cbf24a28" />

Vista del detalle de los personajes: 
<img width="1917" height="1011" alt="image" src="https://github.com/user-attachments/assets/eb2fe0b3-d3e5-4a1a-b998-dc4481354818" />

Configuración de la app, cambio a modo oscuro:
<img width="1917" height="1010" alt="image" src="https://github.com/user-attachments/assets/ef24efdf-d858-48c7-bb68-fd5466331b2b" />

Modo oscuro activado:
<img width="1917" height="1012" alt="image" src="https://github.com/user-attachments/assets/72945db4-609c-4a29-a895-5b4eb2ecc0c1" />



Capturas de Pantalla, del proceso de instalación de la aplicación a partir de un archivo apk en mi dispositivo móvil.

<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 58 AM (4)" src="https://github.com/user-attachments/assets/c4b54348-b68c-415a-8c2b-d851cd9626a9" />
<img width="1220" height="2712" alt="WhatsApp Image 2026-12-13 at 12 36 58 AM (3)" src="https://github.com/user-attachments/assets/8a40bb33-e399-4bbc-af95-5cb0ce1d4c33" />
<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 58 AM (2)" src="https://github.com/user-attachments/assets/f08feacb-8dcd-4be2-8f4c-9b68720a8a4e" />
<img width="1220" height="2712" alt="WhatsApp Image 2026-12-13 at 12 36 58 AM (1)" src="https://github.com/user-attachments/assets/e3919ac9-9f27-4fa1-a803-38ff62c048bd" />
<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 57 AM" src="https://github.com/user-attachments/assets/476dd85b-d858-4d13-93cd-27aad90abca9" />
<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 57 AM (6)" src="https://github.com/user-attachments/assets/0d9225cc-7ae8-4e78-8e4e-8511d45d8e75" />
<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 57 AM (5)" src="https://github.com/user-attachments/assets/fbe7891b-ea5d-4a3d-be07-200c13fac28b" />
<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 57 AM (4)" src="https://github.com/user-attachments/assets/74656f27-88ad-4024-a787-f8d62307b7ae" />
<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 57 AM (3)" src="https://github.com/user-attachments/assets/35809fc7-06fd-44be-bceb-3eca173b72e8" />
<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 57 AM (2)" src="https://github.com/user-attachments/assets/362a8a47-286a-4c89-a345-6011c12d3387" />
<img width="575" height="1280" alt="WhatsApp Image 2026-12-13 at 12 36 57 AM (1)" src="https://github.com/user-attachments/assets/6b57263b-d7ae-4609-9944-8bd726c59ff5" />
<img width="1220" height="2712" alt="WhatsApp Image 2026-12-13 at 12 36 58 AM" src="https://github.com/user-attachments/assets/e773eb3a-f301-429c-a0fc-7c65de01e9da" />


Errores generados durante el proceso de desarrollo:


| Nombre del error | Por qué ocurrió | Cómo lo solucionamos |
|---|---|---|
| **Dart no encuentra `personaje.dart`** — `Directory or file doesn't exist: lib/models/personaje.dart` | El comando se ejecutó desde `Proyecto Integrador`, un nivel por encima de la app. Además, el archivo todavía no existía. | Creamos `lib/models/personaje.dart` dentro de `explorador_personajes` y ejecutamos `dart analyze lib/models/personaje.dart` desde esa carpeta. El análisis devolvió `No issues found!`. |
| **Flutter no encuentra `pubspec.yaml`** — `No pubspec.yaml file found` | La terminal estaba en la raíz del repositorio Git, pero `pubspec.yaml` está dentro de `explorador_personajes`. El error reapareció cuando VS Code restauró la terminal en la carpeta padre. | Entramos a la carpeta que contiene `pubspec.yaml` y volvimos a ejecutar `flutter run`. Después abrimos directamente esa carpeta en VS Code para que las terminales nuevas arrancaran en el lugar correcto. |
| **Flutter no puede reemplazar sus archivos de compilación** — `Flutter failed to delete a directory ...\build\flutter_assets` | Flutter intentó reemplazar una carpeta generada que aparecía como **solo lectura** dentro de la ruta sincronizada con OneDrive. | Primero renombramos la carpeta generada y Flutter logró arrancar. Cuando el error reapareció, preparamos una copia de trabajo en `C:\workspace`, fuera de OneDrive, conservando el historial de GitHub y los cambios pendientes. Desde esa copia, Flutter generó los archivos y sirvió la app en `http://localhost:8080`. |
| **Git no encuentra la ruta indicada** — `fatal: pathspec 'lib/screens/personajes_screen.dart' did not match any files` | Se ejecutó `git add lib/...` desde la carpeta padre. Desde allí, los archivos estaban bajo `explorador_personajes/lib/...`. | Abrimos la terminal dentro de `explorador_personajes` y ejecutamos `git add` con las rutas relativas correctas. Después se pudo registrar y subir el detalle del personaje. |
| **PowerShell no reconoce `q`** — `CommandNotFoundException` | `q` es una tecla de control de `flutter run`. Se escribió después de que Flutter ya había terminado y la terminal había vuelto a PowerShell. | Identificamos que `q` se debe presionar mientras Flutter está ejecutándose. Si ya aparece `Application finished` y vuelve `PS ...>`, la app ya se detuvo. |
| **Git no incluye los archivos en el commit** — `no changes added to commit` | Se ejecutó `git commit -m` antes de seleccionar los archivos con `git add`. Además, `configuracion_screen.dart` era un archivo nuevo. | Agregamos los seis archivos de la configuración con `git add`, comprobamos la selección con `git diff --cached --name-only` y luego hicimos el commit y el `push`. |
| **Flutter no reconoce `ConfiguracionScreen`** — `The method 'ConfiguracionScreen' isn't defined` | El catálogo importaba `configuracion_screen.dart`, pero el archivo estaba prácticamente vacío y no declaraba la clase. Por eso Dart también marcaba el import como no utilizado. | Escribimos la clase `ConfiguracionScreen` con el interruptor de modo oscuro y la conectamos con `alCambiarTema`. `flutter analyze` devolvió `No issues found!` y la app volvió a compilar. |
| **GitHub rechaza el envío** — `main -> main (fetch first)` | Ocurrió dos veces. Al inicio, GitHub y la PC tenían historiales iniciados por separado. Más adelante, GitHub recibió una actualización del README mientras los cambios del catálogo estaban en la PC. | En el primer caso, descargamos el historial y unimos ambos con `git merge --allow-unrelated-histories origin/main`. En el segundo, usamos `git fetch origin` y `git rebase origin/main` para conservar el README e incorporar los cambios del catálogo. **Verifiqué que `main` está sincronizada y tiene 15 commits.** |

