import 'package:flutter/material.dart';

/// A data model for a custom card, providing all necessary information
/// to display a card in the UI.
class CustomCardData {
  final String title;
  final String subtitle;
  final String? imageUrl;
  final Widget? leadingWidget;

  /// Creates a [CustomCardData] instance.
  ///
  /// [title] and [subtitle] are required. [imageUrl] and [leadingWidget]
  /// are optional. If [leadingWidget] is provided, it takes precedence
  /// over [imageUrl].
  const CustomCardData({
    required this.title,
    required this.subtitle,
    this.imageUrl,
    this.leadingWidget,
  });
}

/// A custom card widget designed to display a title, subtitle, and an image
/// or a leading widget.
///
/// This widget handles image loading from a network, providing a placeholder
/// if no specific image URL is given.
class CustomCardWidget extends StatelessWidget {
  final CustomCardData cardData;

  /// Creates a [CustomCardWidget].
  ///
  /// The [cardData] argument must not be null.
  const CustomCardWidget({Key? key, required this.cardData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine the image URL. Use the provided imageUrl from cardData
    // or a standard placeholder if not available.
    final String effectiveImageUrl =
        cardData.imageUrl ??
        'https://raw.githubusercontent.com/LuisABC08/imagenes/main/planes.png';

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.surface, // Use theme surface color for card background
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45, // Adjusted shadow for dark background
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Section for Image/Logo (Left)
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              bottomLeft: Radius.circular(8),
            ),
            child:
                cardData.leadingWidget ??
                SizedBox(
                  width: 110,
                  height: 110,
                  child: Image.network(effectiveImageUrl, fit: BoxFit.cover),
                ),
          ),
          // Text Section (Right)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 20.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    cardData.title,
                    style: TextStyle(
                      fontSize: 22,
                      color: Theme.of(context)
                          .colorScheme
                          .secondary, // Set title color to secondary (lime green)
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    cardData.subtitle,
                    style: TextStyle(
                      fontSize: 24,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface, // White text
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Displays a list of diet-related categories using custom cards.
class DietCategoryList extends StatelessWidget {
  /// The list of [CustomCardData] to display.
  final List<CustomCardData> cardItems;

  /// Creates a [DietCategoryList].
  ///
  /// [cardItems] must not be null.
  const DietCategoryList({Key? key, required this.cardItems}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Scaffold background color is set by the ThemeData.scaffoldBackgroundColor
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nutrición Personalizada"),
        // Colors handled by AppBarTheme in ThemeData
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: cardItems.map<Widget>((CustomCardData cardData) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: CustomCardWidget(cardData: cardData),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(const NutritionApp());
}

/// The main application widget for the Nutrition App.
class NutritionApp extends StatelessWidget {
  const NutritionApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initial data model for the custom cards.
    final List<CustomCardData> initialCardData = <CustomCardData>[
      CustomCardData(
        title: "Dr. Roberto Nutri",
        subtitle: "Plan Personalizado",
        imageUrl:
            'https://img.freepik.com/foto-gratis/medico-escribiendo-portapapeles_23-2147796266.jpg?w=740&t=st=1700689542~exp=1700690142~hmac=b916a2a90b674b0f3059f8a377858c8993a4059051d2c102a55ea818ab70a8d1',
      ),
      CustomCardData(
        title: "Recetas Veganas",
        subtitle: "Saludable y Verde",
        imageUrl:
            'https://img.freepik.com/foto-gratis/ensalada-griega-tomate-fresco-pepino-cebolla-roja-albahaca-queso-feta-aceitunas-negras-hierbas-italianas-botella-aceite-oliva-comida-vegetariana-saludable-menu-dieta-desintoxicacion_2829-19917.jpg?w=740&t=st=1700689606~exp=1700690206~hmac=a47b51b3f63901b52586619036512684814d026330c6a2e413e61741584346ad',
      ),
      CustomCardData(
        title: "Rutinas de Ejercicio",
        subtitle: "Actividad Física Diaria",
        imageUrl:
            'https://img.freepik.com/foto-gratis/mujer-joven-corriendo-cinta-gimnasio_1303-12821.jpg?w=740&t=st=1700689635~exp=1700690235~hmac=8984920252875b4528f11463a516556b9c9748b598d120a232f2f815f992a792',
      ),
      CustomCardData(
        title: "Seguimiento de Progreso",
        subtitle: "Tu Viaje de Salud",
        imageUrl:
            'https://img.freepik.com/vector-gratis/analistas-negocios-calculando-analizando-datos-informes-financieros-graficos-tablas-ilustracion-vectorial-plana-grafico-circular_74855-8380.jpg?w=740&t=st=1700689664~exp=1700690264~hmac=7353f2c5d57b2829b31d5754406159c43d943482729a63318f7762c9740a3203',
      ),
      CustomCardData(
        title: "Consulta tu Nutricionista",
        subtitle: "Agenda una Cita",
        imageUrl:
            'https://img.freepik.com/vector-gratis/grupo-personal-medico-que-lleva-iconos-relacionados-salud_53876-43071.jpg?w=740&t=st=1700689693~exp=1700690293~hmac=152b123861298c464c8c8f00a58a983b63290638515089e5a1099684128f6d6f',
      ),
    ];

    return MaterialApp(
      title: 'Nutri App',
      theme: ThemeData(
        brightness: Brightness.dark, // Overall dark theme
        primaryColor: Colors.teal[700], // Dark teal primary color
        scaffoldBackgroundColor:
            Colors.grey[900], // Dark page background (gris oscuro)
        cardColor: Colors
            .grey[800], // Darker card background (used by card widget directly if not overridden)
        appBarTheme: AppBarTheme(
          backgroundColor:
              Colors.grey[850], // Slightly lighter than scaffold for AppBar
          foregroundColor: Colors.white, // White icons/text on AppBar
          titleTextStyle: TextStyle(
            color:
                Colors.limeAccent[400], // Set app bar title color to lime green
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        textTheme:
            TextTheme(
              // Define default text styles for the dark theme
              bodyLarge: const TextStyle(color: Colors.white),
              bodyMedium: const TextStyle(color: Colors.white),
              titleLarge: const TextStyle(color: Colors.white),
              titleMedium: const TextStyle(color: Colors.white),
              // All other text styles will inherit from these or defaults for dark theme
            ).apply(
              bodyColor: Colors.white, // Default text color for body
              displayColor:
                  Colors.white, // Default text color for display elements
            ),
        colorScheme: ColorScheme.dark(
          primary: Colors.teal[700]!,
          onPrimary: Colors.white,
          secondary: Colors.limeAccent[400]!, // Verde lima
          onSecondary:
              Colors.black, // Text on lime accent should be dark for contrast
          surface: Colors
              .grey[800]!, // Gris mas claro for card background, as requested
          onSurface: Colors.white, // Text on cards
          background: Colors.grey[900]!, // Dark grey for general background
          onBackground: Colors.white, // Text on background
          error: Colors.red[700]!,
          onError: Colors.white,
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: DietCategoryList(cardItems: initialCardData),
      debugShowCheckedModeBanner: false,
    );
  }
}
