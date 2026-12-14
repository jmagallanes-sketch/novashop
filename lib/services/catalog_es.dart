// Textos de NovaShop asociados a los identificadores de Fake Store.
const _fichas = <int, (String, String)>{
  1: (
    'Mochila Fjällräven Foldsack n.º 1',
    'Mochila para el uso diario con un compartimento acolchado para una computadora portátil de hasta 15 pulgadas.',
  ),
  2: (
    'Camiseta entallada de manga larga para hombre',
    'Camiseta ligera de cuello redondo con tres botones y mangas en contraste. La tela suave y transpirable y las costuras reforzadas ofrecen comodidad para el uso diario.',
  ),
  3: (
    'Chaqueta de algodón para hombre',
    'Chaqueta de uso diario para entretiempo. Adecuada para caminatas y otras actividades al aire libre.',
  ),
  4: (
    'Camiseta entallada para hombre',
    'Camiseta de corte ajustado. Consulta las medidas de la prenda antes de elegir tu talla.',
  ),
  5: (
    'Pulsera de plata con dragón de John Hardy',
    'Pulsera de la colección Naga con un motivo de dragón inspirado en las leyendas de Bali y detalles en oro.',
  ),
  6: (
    'Anillo de micropavé',
    'Anillo de diseño fino con pequeñas piedras engastadas muy juntas para dar brillo a la banda.',
  ),
  7: (
    'Anillo con circonita de talla princesa',
    'Anillo con baño de platino y una piedra central de circonita cúbica de talla princesa.',
  ),
  8: (
    'Aretes de aro con baño de oro rosa',
    'Par de aros de acero inoxidable con baño de oro rosa y cierre para orejas perforadas.',
  ),
  9: (
    'Disco duro externo WD Elements de 2 TB',
    'Unidad portátil con conexión USB 3.0 y compatibilidad con USB 2.0 para almacenar y transferir archivos.',
  ),
  10: (
    'Unidad de estado sólido SanDisk Plus de 1 TB',
    'Unidad interna SATA III de 2,5 pulgadas para acelerar el inicio del sistema y la apertura de aplicaciones.',
  ),
  11: (
    'Unidad de estado sólido Silicon Power de 256 GB',
    'Unidad interna de 2,5 pulgadas con memoria NAND 3D e interfaz SATA III para computadoras portátiles y de escritorio.',
  ),
  12: (
    'Disco externo WD para PS4 de 4 TB',
    'Unidad portátil para ampliar el espacio de almacenamiento de juegos de PlayStation 4.',
  ),
  13: (
    'Monitor Acer de 21,5 pulgadas',
    'Monitor de pantalla IPS con resolución de 1920 × 1080 píxeles, marco delgado y entradas HDMI y VGA.',
  ),
  14: (
    'Monitor curvo Samsung de 49 pulgadas',
    'Monitor panorámico para videojuegos con panel QLED, relación de aspecto de 32:9 y frecuencia de actualización de 144 Hz.',
  ),
  15: (
    'Chaqueta de invierno 3 en 1 para mujer',
    'Chaqueta para la nieve con capa exterior y forro de tejido polar desmontable. Las capas se pueden usar juntas o por separado.',
  ),
  16: (
    'Chaqueta de cuero sintético con capucha para mujer',
    'Chaqueta de estilo motociclista con capucha desmontable, cierre frontal y bolsillos.',
  ),
  17: (
    'Impermeable ligero para mujer',
    'Chaqueta cortavientos con capucha, cintura ajustable y bolsillos laterales. Se pliega para llevarla de viaje.',
  ),
  18: (
    'Camiseta de cuello amplio para mujer',
    'Camiseta de manga corta con escote redondeado, tejido elástico y costuras reforzadas.',
  ),
  19: (
    'Camiseta deportiva de manga corta para mujer',
    'Camiseta ligera de tejido transpirable que ayuda a evacuar la humedad durante el ejercicio.',
  ),
  20: (
    'Camiseta de algodón con estampado para mujer',
    'Camiseta de manga corta con escote en V, letras estampadas y tela suave ligeramente elástica.',
  ),
};

const _categorias = {
  "men's clothing": 'Ropa de hombre',
  "women's clothing": 'Ropa de mujer',
  'jewelery': 'Joyería',
  'jewelry': 'Joyería',
  'electronics': 'Electrónica',
};

Map<String, dynamic> enEspanol(Map<String, dynamic> datos) {
  final ficha = _fichas[datos['id']];
  return {
    ...datos,
    'title': ficha?.$1 ?? 'Producto n.º ${datos['id']}',
    'description': ficha?.$2 ?? 'Descripción no disponible.',
    'category': _categorias[datos['category']] ?? 'Otros productos',
  };
}
