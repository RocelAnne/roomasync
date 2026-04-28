class Room {
  String name;
  int capacity;
  String type;
  bool available;
  List<String> equipment;

  Room({
    required this.name,
    required this.capacity,
    required this.type,
    required this.available,
    required this.equipment,
  });
}

//////////////////////////////////////////////////
// ADDED CODE (DO NOT REMOVE YOUR ORIGINAL ABOVE)
//////////////////////////////////////////////////

extension RoomMethods on Room {
  bool get isLab =>
      type.toLowerCase() == 'lab' || type.toLowerCase() == 'laboratory';

  bool get isLecture => type.toLowerCase() == 'lecture';

  bool get hasProjector => equipment.contains('Projector');

  bool get hasAC => equipment.contains('AC');

  bool get hasLabEquipment => equipment.contains('Lab');

  bool hasRequiredEquipment(List<String> requiredEquipment) {
    for (var item in requiredEquipment) {
      if (!equipment.contains(item)) {
        return false;
      }
    }

    return true;
  }

  bool fitsStudentCount(int studentCount) {
    return capacity >= studentCount;
  }
}

//////////////////////////////////////////////////
// SAMPLE ROOM DATA
//////////////////////////////////////////////////

List<Room> sampleRooms = [
  Room(
    name: 'Room 101',
    capacity: 40,
    type: 'Lecture',
    available: true,
    equipment: ['Projector', 'AC'],
  ),

  Room(
    name: 'Lab 1',
    capacity: 35,
    type: 'Laboratory',
    available: true,
    equipment: ['Projector', 'Lab', 'AC'],
  ),
];

//////////////////////////////////////////////////
// ROOM FILTERS
//////////////////////////////////////////////////

List<Room> getAvailableRooms(List<Room> rooms) {
  return rooms.where((r) => r.available).toList();
}

List<Room> getLaboratories(List<Room> rooms) {
  return rooms.where((r) => r.isLab).toList();
}

//////////////////////////////////////////////////
// AUTO ROOM MATCHING
//////////////////////////////////////////////////

Room? findBestRoom(List<Room> rooms, int students, List<String> requirements) {
  for (var room in rooms) {
    if (room.available &&
        room.fitsStudentCount(students) &&
        room.hasRequiredEquipment(requirements)) {
      return room;
    }
  }

  return null;
}
