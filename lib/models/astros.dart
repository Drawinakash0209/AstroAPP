import 'package:astro_application/models/astronaut.dart';

/// Represents the response from the astronauts API, including a message, the number of astronauts, and a list of people.
class Astros {
  /// Status message from the API (e.g., 'success').
  String message;

  /// Number of astronauts in space.
  int number;

  /// List of Astronaut objects.
  List<Astronaut> people;

  /// Standard constructor for creating an Astros instance.
  ///
  /// Example:
  /// ```dart
  /// var astros = Astros(message: 'success', number: 3, people: [
  ///   Astronaut(name: 'John', craft: 'ISS'),
  ///   Astronaut(name: 'Jane', craft: 'ISS'),
  /// ]);
  /// ```
  Astros({required this.message, required this.number, required this.people});

  /// Factory constructor to create an Astros object from a JSON map.
  ///
  /// Why use a factory constructor?
  /// - Needed to convert a complex JSON structure (with nested lists) into an object.
  /// - Allows custom logic for parsing and creating the list of Astronauts.
  /// - A normal constructor can't handle this logic directly.
  ///
  /// What does it do?
  /// - Reads the 'message', 'number', and 'people' fields from the JSON map.
  /// - Iterates over the 'people' list and uses Astronaut.fromJson for each entry.
  /// - Returns a new Astros object with all fields populated.
  ///
  /// Example usage:
  ///
  /// Map<String, dynamic> json = {
  ///   'message': 'success',
  ///   'number': 2,
  ///   'people': [
  ///     {'name': 'John', 'craft': 'ISS'},
  ///     {'name': 'Jane', 'craft': 'ISS'}
  ///   ]
  /// };
  /// var astros = Astros.fromJson(json);
  /// print(astros.number); // 2
  /// print(astros.people[0].name); // John
  ///
  factory Astros.fromJson(Map<String, dynamic> json) {
    // Parse the list of astronauts from the JSON map
    List<Astronaut> people = [];

    if (json['people'] != null && json['people'] is List) {
      for (var astronautJson in json['people']) {
        people.add(Astronaut.fromJson(astronautJson));
      }
    }

    return Astros(
      message: json['message'],
      number: json['number'],
      people: people,
    );
  }

  /// Converts the Astros object back to a JSON map.
  ///
  /// Example usage:
  ///
  /// var astros = Astros(message: 'success', number: 1, people: [
  ///   Astronaut(name: 'John', craft: 'ISS'),
  /// ]);
  /// Map<String, dynamic> json = astros.toJson();
  /// print(json);
  /// // { 'message': 'success', 'number': 1, 'people': [ { 'name': 'John', 'craft': 'ISS' } ] }
  ///
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['number'] = number;
    data['people'] = people.map((astronaut) => astronaut.toJson()).toList();
    return data;
  }
}
