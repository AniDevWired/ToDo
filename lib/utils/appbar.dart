import 'package:material_ui/material_ui.dart';
import 'package:todo/utils/colors.dart';

class MyCustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const MyCustomAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          fontSize: 32,
          color: secondary,
          fontFamily: "Geist_Pixel",
          letterSpacing: 3,
        ),
      ),
      centerTitle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      backgroundColor: tertiary,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
