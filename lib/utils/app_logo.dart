import 'package:flutter/widgets.dart';
import 'package:todo/utils/colors.dart';
import 'package:velocity_x/velocity_x.dart';

class AppLogo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Image.network("https://img.icons8.com/?size=100&id=86513&format=png&color=000000", width: 100, color: onPrimary,),
        "To-Do App".text.xl2.italic.make(),
        "Make A List of your tast".text.light.color(onPrimary).wider.lg.make()
      ],
    );
  }
}