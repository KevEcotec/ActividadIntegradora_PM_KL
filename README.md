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





