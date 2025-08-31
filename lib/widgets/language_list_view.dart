import 'package:flutter/material.dart';
import '../models/programming_language.dart';


class LanguageListView extends StatelessWidget {
  final List<ProgrammingLanguage> languages;
  final Function(BuildContext, String) showLanguageDetails;
  final Color Function(int) getColorForIndex;


  const LanguageListView({
    super.key,
    required this.languages,
    required this.showLanguageDetails,
    required this.getColorForIndex,
  });


  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: languages.length,
      itemBuilder: (context, index) {
        final language = languages[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: getColorForIndex(index),
            backgroundImage: NetworkImage(language.image),
            onBackgroundImageError: (exception, stackTrace) {
              // Si falla la imagen, mostrar la inicial
            },
            child: language.image.isEmpty 
                ? Text(
                    language.name[0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : null,
          ),
          title: Text(
            language.name,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(language.description),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            showLanguageDetails(context, language.name);
          },
        );
      },
    );
  }
}