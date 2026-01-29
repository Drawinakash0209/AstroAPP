import 'dart:convert';

import 'package:astro_application/models/astronaut.dart';
import 'package:astro_application/models/astros.dart';
import 'package:http/http.dart' as http;

/// Controller class responsible for fetching and filtering astronaut data from the API.
///
/// In the MVC (Model-View-Controller) pattern, the controller handles the business logic and data fetching.
/// This keeps your UI code (the View) clean and focused only on displaying data.
///
/// Example usage:
///
/// final controller = AstronautController();
/// List<Astronaut> astronauts = await controller.fetchAstronauts();
///
class AstronautController {
  /// Fetches the list of all astronauts currently in space from the API.
  ///
  /// Steps:
  /// 1. Makes an HTTP GET request to the API endpoint.
  /// 2. Decodes the JSON response.
  /// 3. Uses the Astros factory constructor to parse the JSON into objects.
  /// 4. Returns the list of Astronaut objects.
  ///
  /// Why not just use the JSON directly?
  /// - Using model classes and factory constructors makes your code type-safe, easier to maintain, and less error-prone.
  ///
  /// Example:
  /// ```dart
  /// var astronauts = await controller.fetchAstronauts();
  /// print(astronauts[0].name);
  /// ```
  Future<List<Astronaut>> fetchAstronauts() async {
    var response = await http.get(
      Uri.parse('http://api.open-notify.org/astros.json'),
    );

    // Use the Astros factory constructor to parse the JSON response
    Astros astros = Astros.fromJson(jsonDecode(response.body));
    return astros.people;
  }

  /// Fetches astronauts filtered by the spacecraft they are on.
  ///
  /// Steps:
  /// 1. Fetches all astronauts using fetchAstronauts().
  /// 2. Filters the list by the given craft name.
  /// 3. Returns only those astronauts on the specified craft.
  ///
  /// Example:
  /// ```dart
  /// var issAstronauts = await controller.fetchAstronautsByCraft('ISS');
  /// print(issAstronauts.length);
  /// ```
  Future<List<Astronaut>> fetchAstronautsByCraft(String craft) async {
    List<Astronaut> allAstronauts = await fetchAstronauts();
    List<Astronaut> filteredAstronauts = [];

    for (Astronaut astronaut in allAstronauts) {
      if (astronaut.craft == craft) {
        filteredAstronauts.add(astronaut);
      }
    }

    return filteredAstronauts;
  }

  /// Fetches the total number of astronauts currently in space.
  ///
  /// Steps:
  /// 1. Fetches all astronauts using fetchAstronauts().
  /// 2. Returns the length of the list.
  ///
  /// Example:
  /// ```dart
  /// int count = await controller.fetchAstronautCount();
  /// print('There are $count astronauts in space.');
  /// ```
  Future<int> fetchAstronautCount() async {
    List<Astronaut> allAstronauts = await fetchAstronauts();
    return allAstronauts.length;
  }
}
