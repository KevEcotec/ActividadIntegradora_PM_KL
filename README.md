# ActividadIntegradora_PM_KL
Desarrollo de los entregables para la actividad integradora 1, de la materia de Programación Movil, del Bimestre 6 de 2026.

## Descripción de la aplicación

**Explorador de personajes de Rick and Morty** es una aplicación desarrollada con Flutter y Dart para la actividad integradora de Programación para Dispositivos Móviles de la Universidad Ecotec. Permite consultar un catálogo de personajes de la serie a partir de los datos de la [Rick and Morty API](https://rickandmortyapi.com/documentation).

Al abrir la aplicación, se carga la primera página del catálogo. Los personajes aparecen en tarjetas con su imagen, nombre y especie. El usuario puede buscar por nombre entre los personajes cargados, limpiar la búsqueda o actualizar el catálogo. Al tocar una tarjeta, se abre una ficha con una imagen más grande, el nombre, la especie y el estado del personaje en español.

La aplicación muestra un indicador mientras espera la respuesta de la API. Si la consulta falla, presenta un mensaje y permite reintentar desde la misma pantalla. También cuenta con una pantalla de **Configuración**, donde el usuario puede elegir entre el tema claro y el oscuro. La preferencia se guarda con `shared_preferences` y se recupera al volver a abrir la aplicación.

El proyecto aplica los conceptos trabajados en clase: consumo de una API REST con `http` y `async/await`, transformación de JSON mediante el modelo `Personaje`, navegación entre pantallas con `Navigator` y validación de un formulario de búsqueda.

Detalles técnicos:

## Datos del autor y del equipo

| Campo | Información |
|---|---|
| Autor | Kevin Lara Gudiño |
| Usuario de GitHub | [@KevEcotec](https://github.com/KevEcotec) |
| Institución | Universidad Ecotec |
| Asignatura | Programación para Dispositivos Móviles (Programación IV) |
| Docente | Gregorio Cruz |
| Colaboradores invitados | [@eduargomez1289-ui](https://github.com/eduargomez1289-ui) y [@Estalin34](https://github.com/Estalin34) |

## Tecnologías y paquetes

| Tecnología o paquete | Uso en la aplicación |
|---|---|
| Flutter y Dart | Desarrollo de las pantallas, la navegación y el modelo de datos `Personaje`. |
| `material_ui` | Componentes de interfaz como tarjetas, formularios, botones y barra de navegación. |
| `http` | Consultas asíncronas a la [Rick and Morty API](https://rickandmortyapi.com/documentation). |
| `shared_preferences` | Guardado y recuperación de la preferencia entre modo claro y oscuro mediante `SharedPreferencesAsync`. |
| `flutter_test` | Pruebas del modelo y del catálogo, incluidas la validación de la búsqueda y la recuperación tras un error. |

## Cómo ejecutar el proyecto

Se necesita Git, Flutter y conexión a internet para consultar la API. Para la prueba web se puede usar Chrome. Para ejecutar la aplicación en Android, se necesita un emulador o un dispositivo configurado.

```bash
git clone https://github.com/KevEcotec/ActividadIntegradora_PM_KL.git
cd ActividadIntegradora_PM_KL/explorador_personajes
flutter pub get
flutter run -d chrome
```

Para ejecutar en Android, inicia el emulador o conecta el dispositivo y usa `flutter devices` para identificarlo. Luego ejecuta `flutter run -d ID_DEL_DISPOSITIVO`.

Para revisar el código y ejecutar las pruebas:

```bash
flutter analyze
flutter test
```

## Investigación aplicada · Modo claro y oscuro persistente

Implementé esta funcionalidad para que el usuario pueda elegir el tema desde **Configuración** y conservar su elección al volver a abrir la app.

La pantalla de Configuración envía el valor del interruptor a `MyApp`. Allí, `setState` actualiza `themeMode` y `SharedPreferencesAsync` guarda el valor con la clave `modo_oscuro`. Al iniciar la aplicación, `main()` lee esa clave antes de mostrar la primera pantalla. Si todavía no hay una preferencia guardada, la app inicia con el tema claro.

```dart
// Al iniciar la aplicación.
final modoOscuro = await preferencias.getBool(claveTema) ?? false;

// Al cambiar el interruptor en Configuración.
setState(() {
  _modoOscuro = activo;
});
await _preferencias.setBool(claveTema, activo);
```

Una dificultad durante la integración fue que el catálogo intentaba abrir `ConfiguracionScreen` cuando el archivo todavía no contenía la clase. Lo resolví completando la pantalla y conectando el interruptor con `MyApp`. Para comprobar la persistencia, se activa el modo oscuro, se cierra la aplicación y se vuelve a abrir para revisar que el tema se conserve.

### Fuentes consultadas

1. [Flutter API — `MaterialApp.themeMode`](https://api.flutter.dev/flutter/material/MaterialApp/themeMode.html). Explica cómo se selecciona el tema claro u oscuro.
2. [Flutter Cookbook — Uso de temas para compartir colores y estilos](https://docs.flutter.dev/cookbook/design/themes). Sirvió para configurar la apariencia general con `ThemeData`.
3. [pub.dev — `shared_preferences`](https://pub.dev/packages/shared_preferences). Documenta cómo guardar y recuperar valores booleanos con `SharedPreferencesAsync`.

## Aportes en GitHub

Revisé los siguientes proyectos y publiqué una sugerencia concreta en cada repositorio:

| Proyecto | Sugerencia | Evidencia |
|---|---|---|
| Recetario de Jaime Valencia | Mostrar los ingredientes y la preparación originales si falla la traducción, conservando el botón **Reintentar**. | [Issue #1](https://github.com/jaime-valencia20/Integradora_Recetario/issues/1) |
| Mi Tienda de Estalin | Cambiar el texto del botón y el mensaje de confirmación según se agregue o se quite un producto de favoritos. | [Issue #6](https://github.com/Estalin34/IntegrativeActivityd1/issues/6) |

[Pull Requests del repositorio del proyecto](https://github.com/KevEcotec/ActividadIntegradora_PM_KL/pulls).

## Uso de inteligencia artificial

Utilicé ChatGPT como apoyo para analizar la consigna, planificar la aplicación, entender conceptos de Flutter y Dart, preparar fragmentos de código y diagnosticar errores de ejecución y de Git. También me ayudó a organizar la documentación y a revisar la redacción del README. Apliqué cambios manualmente en Visual Studio Code y registré los avances en GitHub. El detalle de los usos y las partes asistidas se incluye en la declaración firmada del informe de evidencias.

## APK y versiones

- [Página de Releases del proyecto](https://github.com/KevEcotec/ActividadIntegradora_PM_KL/releases).
- [Archivo ZIP de instalación en el repositorio](https://github.com/KevEcotec/ActividadIntegradora_PM_KL/blob/main/R%26M%20Personajes_KL.zip).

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

