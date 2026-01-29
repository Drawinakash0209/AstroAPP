/// Represents an astronaut with a name and the spacecraft they are on.
class Astronaut {
  /// The name of the astronaut.
  final String name;

  /// The name of the spacecraft the astronaut is on.
  final String craft;

  /// Standard constructor for creating an Astronaut instance.
  ///
  /// Example:
  /// ```dart
  /// var astronaut = Astronaut(name: 'John Doe', craft: 'ISS');
  /// ```
  Astronaut({required this.name, required this.craft});

  /// Factory constructor to create an Astronaut from a JSON map.
  ///
  /// Why use a factory constructor?
  /// - Factory constructors are used when you want to control how an instance is created.
  /// - Here, we need to convert a JSON map (from an API or file) into an Astronaut object.
  /// - You can't use a normal constructor directly with a map, because you need to extract and assign values.
  /// - Factory constructors can return new instances, cached instances, or even subclasses.
  ///
  /// What does it do?
  /// - Takes a map (usually from JSON) and extracts the 'name' and 'craft' fields.
  /// - Returns a new Astronaut object with those values.
  ///
  /// Example usage:
  /// ```dart
  /// Map<String, dynamic> json = {'name': 'John Doe', 'craft': 'ISS'};
  /// var astronaut = Astronaut.fromJson(json);
  /// print(astronaut.name); // John Doe
  /// print(astronaut.craft); // ISS
  /// ```
  factory Astronaut.fromJson(Map<String, dynamic> json) {
    // Extracts 'name' and 'craft' from the JSON map and creates an Astronaut
    return Astronaut(name: json['name'], craft: json['craft']);
  }

  /// Converts the Astronaut object back to a JSON map.
  ///
  /// Example usage:
  /// ```dart
  /// var astronaut = Astronaut(name: 'John Doe', craft: 'ISS');
  /// Map<String, dynamic> json = astronaut.toJson();
  /// print(json); // { 'name': 'John Doe', 'craft': 'ISS' }
  /// ```
  Map<String, dynamic> toJson() {
    return {'name': name, 'craft': craft};
  }
}
