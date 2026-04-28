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

//////////////////////////////////////////////////
// TEACHER METHODS
//////////////////////////////////////////////////

extension TeacherMethods on Teacher {
  // overload checker
  bool get isOverloaded => units > 21;

  // full load
  bool get fullLoad => units >= 18;

  // available monday
  bool get availableMonday => availability.contains('M');

  // available tuesday
  bool get availableTuesday => availability.contains('T');

  // available wednesday
  bool get availableWednesday => availability.contains('W');

  // expertise check
  bool canHandleSubject(String subjectRequirement) {
    return expertise.toLowerCase() == subjectRequirement.toLowerCase();
  }

  // can still take units
  bool canTakeMoreUnits(int additionalUnits) {
    return (units + additionalUnits) <= 24;
  }
}

//////////////////////////////////////////////////
// SAMPLE TEACHER DATA
//////////////////////////////////////////////////

List<Teacher> sampleTeachers = [
  Teacher(
    name: 'Prof Santos',
    expertise: 'Lab',
    availability: 'MWF',
    units: 21,
  ),

  Teacher(
    name: 'Prof Cruz',
    expertise: 'Lecture',
    availability: 'TTH',
    units: 18,
  ),

  Teacher(
    name: 'Prof Reyes',
    expertise: 'Math',
    availability: 'MWF',
    units: 15,
  ),

  Teacher(
    name: 'Prof Garcia',
    expertise: 'Programming',
    availability: 'TTH',
    units: 12,
  ),
];

//////////////////////////////////////////////////
// FILTER AVAILABLE TEACHERS
//////////////////////////////////////////////////

List<Teacher> getAvailableTeachers(List<Teacher> teachers) {
  return teachers.where((t) => !t.isOverloaded).toList();
}

//////////////////////////////////////////////////
// FILTER OVERLOADED TEACHERS
//////////////////////////////////////////////////

List<Teacher> getOverloadedTeachers(List<Teacher> teachers) {
  return teachers.where((t) => t.isOverloaded).toList();
}

//////////////////////////////////////////////////
// TOTAL FACULTY LOAD
//////////////////////////////////////////////////

int getTotalTeachingUnits(List<Teacher> teachers) {
  int total = 0;

  for (var teacher in teachers) {
    total += teacher.units;
  }

  return total;
}

//////////////////////////////////////////////////
// FIND TEACHER BY EXPERTISE
//////////////////////////////////////////////////

Teacher? findTeacherByExpertise(String requirement, List<Teacher> teachers) {
  for (var teacher in teachers) {
    if (teacher.canHandleSubject(requirement)) {
      return teacher;
    }
  }

  return null;
}

//////////////////////////////////////////////////
// BEST TEACHER MATCH
//////////////////////////////////////////////////

Teacher? findBestTeacher(
  String requirement,
  int subjectUnits,
  List<Teacher> teachers,
) {
  for (var teacher in teachers) {
    if (teacher.canHandleSubject(requirement) &&
        teacher.canTakeMoreUnits(subjectUnits)) {
      return teacher;
    }
  }

  return null;
}

//////////////////////////////////////////////////
// BALANCE FACULTY LOAD
//////////////////////////////////////////////////

Teacher? leastLoadedTeacher(List<Teacher> teachers) {
  teachers.sort((a, b) => a.units.compareTo(b.units));

  return teachers.first;
}

//////////////////////////////////////////////////
// TEACHER LOAD REPORT
//////////////////////////////////////////////////

Map<String, dynamic> teacherLoadReport(Teacher teacher) {
  return {
    'name': teacher.name,
    'units': teacher.units,
    'fullLoad': teacher.fullLoad,
    'overloaded': teacher.isOverloaded,
  };
}

//////////////////////////////////////////////////
// CONFLICT CHECK
//////////////////////////////////////////////////

bool teacherConflict(Teacher teacher, String requestedDay) {
  if (teacher.availability.contains(requestedDay)) {
    return false;
  }

  return true;
}

//////////////////////////////////////////////////
// AUTO ASSIGN SUBJECT
//////////////////////////////////////////////////

Teacher? autoAssignTeacher(String subjectRequirement, int subjectUnits) {
  return findBestTeacher(subjectRequirement, subjectUnits, sampleTeachers);
}
