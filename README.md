# EcoScan - Pantalla 1: Inicio

## Descripción general

EcoScan es una aplicación móvil desarrollada en Flutter que permite reportar
problemas ambientales de la comunidad (basura, baches, grafitis, fugas de
agua, luminarias dañadas, árboles caídos, etc.) mediante fotografía,
geolocalización y descripción.

Esta entrega corresponde a la **Pantalla 1: Inicio (home_screen)**, la pantalla principal
que ve el usuario al entrar a la app.

## Funcionalidad de la Pantalla de Inicio

- Header superior con degradado verde y borde curvo, con el
  nombre de la app.
- Un botón de **cerrar sesión** en la esquina superior derecha, que borra la
  sesión guardada (`SessionService` / `shared_preferences`) y regresa a la
  pantalla de Login.
- Una tarjeta flotante con **3 estadísticas**: total de reportes, pendientes
  y atendidos (datos de ejemplo, ya que todavía no hay base de datos
  conectada).
- Una sección de **"Acciones rápidas"** con una cuadrícula (`GridView`) de
  4 tarjetas: Ver Reportes, Ver Mapa, Basura y Baches. Cada una tiene su
  propio ícono y color.
- Un botón flotante extendido (**"Nuevo Reporte"**) para crear un reporte
  nuevo.

Por ahora los botones de navegación (Ver Reportes, Ver Mapa, las tarjetas de
categoría y "Nuevo Reporte") están marcados con `// TODO` porque las
pantallas de destino todavía no están desarrolladas; esta entrega cubre
solo la Pantalla 1.


## Equipo

- Axel Roberto Flores Moreno