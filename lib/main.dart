import 'package:cv_generator_app/home_screen.dart';
import 'package:material_ui/material_ui.dart';

void main(){
  runApp(const CvGeneratorApp());
}
class CvGeneratorApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}