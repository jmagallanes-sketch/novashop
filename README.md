# NovaShop

Aplicación móvil de comercio electrónico desarrollada en Flutter para Programación IV, Universidad Ecotec.

**Estudiante:** Jonathan Magallanes (@jmagallanes-sketch) · **Docente:** Gregorio Cruz

## Estado del proyecto

El catálogo consulta https://fakestoreapi.com/products y muestra imágenes y precios en USD. Las fichas en español de los 20 productos se mantienen por identificador en `lib/services/catalog_es.dart`. Los precios, las fotos y las valoraciones provienen de la API. Si falla, pulsa Reintentar. Al tocar una tarjeta, Navigator abre el detalle con el objeto Product ya cargado. La flecha de regreso conserva la posición del catálogo. La lupa abre el formulario de búsqueda por nombre o categoría. Se requieren tres caracteres después de quitar espacios externos. Prueba con «joyeria» para encontrar «Joyería». Quedan pendientes los favoritos persistentes.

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

## Investigación y evidencias pendientes

- Provider para compartir favoritos. Documentar la configuración, dificultades, fragmento explicado y tres fuentes consultadas.
- Añadir capturas reales, enlaces de entrega y PR recibidos con sus autores cuando existan.

## Uso de IA

ChatGPT preparó la configuración de Codespaces y Actions, la pantalla inicial, el catálogo, las tarjetas, los textos en español, la navegación al detalle, el formulario de búsqueda, el servicio HTTP, el modelo Product, las pruebas y esta guía. El estudiante debe revisar, adaptar y explicar estos aportes y registrar los cambios en su declaración final.
