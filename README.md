# NovaShop

Aplicación móvil de comercio electrónico desarrollada en Flutter para Programación IV, Universidad Ecotec.

**Estudiante:** Jonathan Magallanes (@jmagallanes-sketch) · **Docente:** Gregorio Cruz

**Prototipo de estudio asistido por IA.** La consigna prohíbe entregar una aplicación generada íntegramente por IA. El estudiante debe desarrollar su propia implementación y documentar la asistencia recibida.

## Estado del proyecto

El catálogo consulta https://fakestoreapi.com/products y muestra imágenes y precios en USD. Las fichas en español de los 20 productos se mantienen por identificador en `lib/services/catalog_es.dart`. Los precios, las fotos y las valoraciones provienen de la API. Si falla, pulsa Reintentar. Al tocar una tarjeta, Navigator abre el detalle con el objeto Product ya cargado. La flecha de regreso conserva la posición del catálogo. La lupa abre el formulario de búsqueda por nombre o categoría. Se requieren tres caracteres después de quitar espacios externos. Prueba con «joyeria» para encontrar «Joyería». Desde el detalle se puede guardar un favorito con el corazón y agregar unidades al carrito. El catálogo permite consultar ambas listas. El carrito calcula subtotales y total en centavos, admite hasta 99 unidades por artículo y pide confirmación para vaciarse. No procesa pagos.

## Datos y pruebas

Provider comparte el estado entre las cinco pantallas. SharedPreferencesAsync guarda identificadores y cantidades en el dispositivo. Cada inicio requiere conexión para recuperar el catálogo y precios actuales. Cambiar de navegador, dominio o dispositivo no transfiere los datos.

1. Abre la camiseta de USD 22,30, toca el corazón y agrégala al carrito dos veces.
2. Vuelve al catálogo, entra en Carrito y comprueba USD 44,60 si el precio no ha cambiado.
3. Cierra y abre la aplicación en el mismo origen. Comprueba Favoritos y Carrito.
4. Vacía el carrito y comprueba que el favorito se mantiene.
5. Prueba la búsqueda vacía, con dos letras y con «joyeria». Para documentar el error, desconecta la red desde el navegador antes de recargar y vuelve a conectarla antes de pulsar Reintentar.

Las pruebas automatizadas simulan el almacenamiento. La comprobación tras el cierre requiere una prueba real. Las capturas deben incluir usuario y fecha.

## Abrir en el navegador

1. [Abrir Codespaces](https://github.com/codespaces/new?repo=1495679000) en la rama main. Si ya tienes uno anterior, guarda los cambios, actualiza la rama y ejecuta “Codespaces: Rebuild Container”.
2. Espera a que termine la configuración. El script scripts/setup.sh descarga Flutter estable y usa flutter create en una carpeta temporal para añadir las plataformas web y Android sin reemplazar el código Dart.
3. En Terminal → New Terminal ejecuta:

```bash
flutter run -d web-server --web-hostname=0.0.0.0 --web-port=8080
```

4. En Ports abre el puerto 8080 con el icono de navegador. Mantén el puerto privado. Al terminar, detén el servidor con Ctrl+C y detén el Codespace.

## Ejecución desde un clon

Con Git y las dependencias de Flutter para Linux instaladas:

```bash
git clone https://github.com/jmagallanes-sketch/novashop.git
cd novashop
bash scripts/setup.sh
```

El script ejecuta flutter analyze y flutter test. En Codespaces, conserva las carpetas generadas android y web y pubspec.lock para revisarlas e incluirlas en el próximo commit.

## Práctica con el modelo

Lee lib/models/product.dart y test/product_test.dart. Explica por qué un precio puede llegar como entero o decimal. Añade un caso de prueba con un precio decimal y comprueba qué ocurre si falta el título.

## Android

[GitHub Actions](https://github.com/jmagallanes-sketch/novashop/actions/workflows/android.yml) genera NovaShop-debug cuando la verificación termina correctamente. Es una compilación de desarrollo. Queda pendiente la publicación en Releases o el video de demostración.

## Capturas de desarrollo

Estas capturas corresponden a la primera versión, antes de traducir las fichas.

![Catálogo de productos](docs/catalogo.png)
![Detalle de la camiseta](docs/detalle.png)

## Gestión de estado con Provider

El catálogo y el detalle necesitan reflejar la misma selección de favoritos. En lugar de copiar la lista entre rutas, NovaShop mantiene una instancia de Shop sobre MaterialApp. Las dependencias provider y shared_preferences se instalan con `flutter pub get`.

```dart
final liked = context.select<Shop, bool>((shop) => shop.liked(id));
```

En el botón de favoritos, select observa si el identificador está guardado. Al pulsar, context.read obtiene Shop sin crear otra suscripción. toggle cambia la selección y _commit avisa a la interfaz con notifyListeners. La persistencia es otra operación. Para evitar que una escritura lenta reemplace cambios posteriores, _writes encadena los guardados. Si un guardado falla, la interfaz avisa al usuario.

Fuentes técnicas para revisar
- [Flutter: gestión del estado](https://docs.flutter.dev/data-and-backend/state-mgmt/simple)
- [Provider en pub.dev](https://pub.dev/packages/provider)
- [ChangeNotifier](https://api.flutter.dev/flutter/foundation/ChangeNotifier-class.html)

## Colaboración y entrega

Trabajo individual hasta la fecha. No se documentaron colaboradores ni PR cruzados. [Historial](https://github.com/jmagallanes-sketch/novashop/commits/main/) · [Versiones de Android](https://github.com/jmagallanes-sketch/novashop/releases).

Para publicar una APK de prueba, en Actions selecciona Verificar NovaShop y ejecuta Run workflow en main con la opción de publicar activada. La publicación requiere permisos de escritura y pruebas correctas. Comprueba el archivo descargable antes de entregar.

## Evidencias pendientes

- Explicar personalmente la implementación, pruebas y dificultades observadas.
- Añadir capturas reales, enlaces de entrega y PR recibidos con sus autores cuando existan.

## Uso de IA

ChatGPT preparó la configuración de Codespaces y Actions, la pantalla inicial, el catálogo, las tarjetas, los textos en español, la navegación al detalle, el formulario de búsqueda, los módulos de favoritos y carrito, la integración de Provider y almacenamiento, el servicio HTTP, el modelo Product, las pruebas, la síntesis técnica y esta guía. El estudiante debe revisar, adaptar y explicar estos aportes y registrar los cambios en su declaración final.
