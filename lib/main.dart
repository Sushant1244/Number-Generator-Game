import 'package:material_ui/material_ui.dart';
import 'package:number_generator_game/pages/number_generator_game_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberGeneratorGamePage(),
    );
  }
}