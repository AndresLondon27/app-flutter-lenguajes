class ProgrammingLanguage {
  final String name;
  final String image;
  final String description;


  ProgrammingLanguage({
    required this.name,
    required this.image,
    required this.description,
  });


  static List<ProgrammingLanguage> getLanguages() {
    return [
      ProgrammingLanguage(
        name: 'Dart',
        image: 'https://raw.githubusercontent.com/dart-lang/site-shared/main/images/flutter/logo%2Btext/vertical/default.svg',
        description: 'Lenguaje de Google para Flutter',
      ),
      ProgrammingLanguage(
        name: 'JavaScript',
        image: 'https://upload.wikimedia.org/wikipedia/commons/6/6a/JavaScript-logo.png',
        description: 'Lenguaje para desarrollo web',
      ),
      ProgrammingLanguage(
        name: 'Python',
        image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c3/Python-logo-notext.svg/1200px-Python-logo-notext.svg.png',
        description: 'Lenguaje versátil y popular',
      ),
      ProgrammingLanguage(
        name: 'Java',
        image: 'https://1000logos.net/wp-content/uploads/2020/09/Java-Logo.png',
        description: 'Lenguaje orientado a objetos',
      ),
      ProgrammingLanguage(
        name: 'C++',
        image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/ISO_C%2B%2B_Logo.svg/1200px-ISO_C%2B%2B_Logo.svg.png',
        description: 'Lenguaje de alto rendimiento',
      ),
      ProgrammingLanguage(
        name: 'C#',
        image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0d/C_Sharp_wordmark.svg/1200px-C_Sharp_wordmark.svg.png',
        description: 'Lenguaje de Microsoft',
      ),
      ProgrammingLanguage(
        name: 'Swift',
        image: 'https://developer.apple.com/swift/images/swift-og.png',
        description: 'Lenguaje para iOS/macOS',
      ),
      ProgrammingLanguage(
        name: 'Kotlin',
        image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/74/Kotlin_Icon.png/1200px-Kotlin_Icon.png',
        description: 'Lenguaje moderno para Android',
      ),
      ProgrammingLanguage(
        name: 'Go',
        image: 'https://go.dev/blog/go-brand/Go-Logo/PNG/Go-Logo_Blue.png',
        description: 'Lenguaje de Google',
      ),
      ProgrammingLanguage(
        name: 'Rust',
        image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d5/Rust_programming_language_black_logo.svg/1200px-Rust_programming_language_black_logo.svg.png',
        description: 'Lenguaje seguro y rápido',
      ),
      ProgrammingLanguage(
        name: 'TypeScript',
        image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4c/Typescript_logo_2020.svg/1200px-Typescript_logo_2020.svg.png',
        description: 'JavaScript tipado',
      ),
      ProgrammingLanguage(
        name: 'PHP',
        image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/27/PHP-logo.svg/1200px-PHP-logo.svg.png',
        description: 'Lenguaje para web backend',
      ),
      ProgrammingLanguage(
        name: 'Ruby',
        image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/Ruby_logo.svg/1200px-Ruby_logo.svg.png',
        description: 'Lenguaje elegante y productivo',
      ),
    ];
  }
}