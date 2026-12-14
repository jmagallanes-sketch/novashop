import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/shop.dart';

class FavoriteButton extends StatelessWidget {
  final int id;
  const FavoriteButton(this.id, {super.key});

  @override
  Widget build(BuildContext context) {
    final liked = context.select<Shop, bool>((shop) => shop.liked(id));
    return IconButton(
      tooltip: liked ? 'Quitar de favoritos' : 'Guardar en favoritos',
      onPressed: () => context.read<Shop>().toggle(id),
      icon: Icon( liked ? Icons.favorite : Icons.favorite_border,
          color: liked ? const Color(0xFFBF234B) : null),
    );
  }
}
