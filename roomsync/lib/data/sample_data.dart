class Teacher {
  String name;
  String expertise;
  String availability;
  int units;

  Teacher({
    required this.name,
    required this.expertise,
    required this.availability,
    required this.units,
  });
}

List<Teacher> teachers = [
  Teacher(
    name: 'Prof Santos',
    expertise: 'Programming',
    availability: 'MWF 8AM-12PM',
    units: 21,
  ),

  Teacher(
    name: 'Prof Cruz',
    expertise: 'Database',
    availability: 'TTH 1PM-5PM',
    units: 18,
  ),

  Teacher(
    name: 'Prof Reyes',
    expertise: 'Networking',
    availability: 'MWF 1PM-4PM',
    units: 15,
  ),

  Teacher(
    name: 'Prof Garcia',
    expertise: 'Software Engineering',
    availability: 'TTH 8AM-12PM',
    units: 18,
  ),

  Teacher(
    name: 'Prof Mendoza',
    expertise: 'Computer Science',
    availability: 'MWF 10AM-3PM',
    units: 20,
  ),
];
