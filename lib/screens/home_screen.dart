import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/navigation_drawer.dart';
import '../widgets/language_list_view.dart';
import '../widgets/language_card_view.dart';
import '../models/programming_language.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  int _currentScreen = 0; // 0: Lista, 1: CardView
  final List<ProgrammingLanguage> programmingLanguages = ProgrammingLanguage.getLanguages();


  Color _getColorForIndex(int index) {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.red,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
      Colors.cyan,
      Colors.amber,
      Colors.lime,
      Colors.brown,
      Colors.deepOrange,
      Colors.deepPurple,
    ];
    return colors[index % colors.length];
  }


  void _showLanguageDetails(BuildContext context, String language) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Detalles de $language'),
        content: Text('$language es un lenguaje de programación muy popular y ampliamente utilizado en el desarrollo de software.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }


  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Acerca de'),
        content: const Text(
          'Aplicación de ejemplo que muestra diferentes lenguajes de programación '
          'en formato de lista y tarjetas. Desarrollado con Flutter y Dart.'
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      drawer: CustomNavigationDrawer(
        onScreenSelected: (screenIndex) {
          setState(() {
            _currentScreen = screenIndex;
          });
        },
        showAboutDialog: _showAboutDialog,
      ),
      body: _currentScreen == 0
          ? LanguageListView(
              languages: programmingLanguages,
              showLanguageDetails: _showLanguageDetails,
              getColorForIndex: _getColorForIndex,
            )
          : LanguageCardView(
              languages: programmingLanguages,
              showLanguageDetails: _showLanguageDetails,
              getColorForIndex: _getColorForIndex,
            ),
    );
  }
}