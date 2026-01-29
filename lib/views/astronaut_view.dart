import 'package:astro_application/models/astronaut.dart';
import 'package:flutter/material.dart';

import '../controllers/astronaut_controller.dart';

/// **AstronautView** - The View layer in the MVC pattern.
///
/// This widget shows a list of astronauts currently in space.
/// It talks to the controller to get data and displays it nicely.
///
/// **How it works:**
/// 1. Creates a controller to fetch astronaut data.
/// 2. Uses FutureBuilder to wait for data from the API.
/// 3. Shows a loading spinner while waiting.
/// 4. Shows an error message if something goes wrong.
/// 5. Shows the list of astronauts when data is ready.
///
/// **Example:**
/// ```dart
/// // Use this widget as your home screen:
/// MaterialApp(home: AstronautView())
/// ```
class AstronautView extends StatelessWidget {
  // Create controller instance to fetch astronaut data
  final AstronautController controller = AstronautController();

  AstronautView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Astronauts in Space - MVC"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Astronaut>>(
        // Ask the controller to fetch astronauts on the "Iss" craft
        future: controller.fetchAstronautsByCraft(
          "ISS",
        ), // Controller handles API call and filtering
        builder: (context, snapshot) {
          // Loading state: show a spinner while waiting for data
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          // ERROR: Something went wrong (e.g., no internet)
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          // Success state: display the list of astronauts
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              Astronaut astronaut = snapshot.data![index];
              return ListTile(
                leading: const Icon(Icons.person, color: Colors.indigo),
                title: Text(astronaut.name),
                subtitle: Text('Spacecraft: ${astronaut.craft}'),
              );
            },
          );
        },
      ),
    );
  }
}
