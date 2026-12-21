import 'package:material_ui/material_ui.dart';

class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key});

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _isFavorit = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isFavorit ? Icons.favorite : Icons.favorite_border,
        color: _isFavorit ? Colors.red : null,
      ),
      onPressed: () {
        setState(() {
          _isFavorit = !_isFavorit;
        });
      },
    );
  }
}