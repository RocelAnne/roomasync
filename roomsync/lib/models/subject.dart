class Subject {
  String title;
  String requirement;
  int units;

  Subject({
    required this.title,
    required this.requirement,
    required this.units,
  });
}

//////////////////////////////////////////////////
// SUBJECT METHODS
//////////////////////////////////////////////////

extension SubjectMethods on Subject {
  bool get isLab =>
      requirement.toLowerCase() == 'lab' ||
      requirement.toLowerCase() == 'laboratory';

  bool get isLecture => requirement.toLowerCase() == 'lecture';

  bool get isHeavyLoad => units >= 4;

  bool get needsProjector => requirement.toLowerCase().contains('projector');

  bool get needsLab => isLab;
}

//////////////////////////////////////////////////
// SAMPLE SUBJECT DATA
//////////////////////////////////////////////////

List<Subject> sampleSubjects = [
  Subject(title: 'Database Systems', requirement: 'Lab', units: 3),

  Subject(title: 'Programming', requirement: 'Laboratory', units: 4),

  Subject(title: 'Calculus', requirement: 'Lecture', units: 3),

  Subject(title: 'Physics', requirement: 'Lecture', units: 5),
];

//////////////////////////////////////////////////
// GET LAB SUBJECTS
//////////////////////////////////////////////////

List<Subject> getLabSubjects(List<Subject> subjects) {
  return subjects.where((subject) => subject.isLab).toList();
}

//////////////////////////////////////////////////
// GET LECTURE SUBJECTS
//////////////////////////////////////////////////

List<Subject> getLectureSubjects(List<Subject> subjects) {
  return subjects.where((subject) => subject.isLecture).toList();
}

//////////////////////////////////////////////////
// TOTAL UNITS
//////////////////////////////////////////////////

int totalUnits(List<Subject> subjects) {
  int total = 0;

  for (var subject in subjects) {
    total += subject.units;
  }

  return total;
}

//////////////////////////////////////////////////
// CHECK IF SUBJECT NEEDS LAB
//////////////////////////////////////////////////

bool subjectNeedsLab(Subject subject) {
  return subject.isLab;
}

//////////////////////////////////////////////////
// PRIORITIZE SUBJECTS
//////////////////////////////////////////////////

List<Subject> prioritizeSubjects(List<Subject> subjects) {
  subjects.sort((a, b) => b.units.compareTo(a.units));

  return subjects;
}

//////////////////////////////////////////////////
// FIND SUBJECT BY TITLE
//////////////////////////////////////////////////

Subject? findSubject(String title, List<Subject> subjects) {
  for (var subject in subjects) {
    if (subject.title == title) {
      return subject;
    }
  }

  return null;
}

//////////////////////////////////////////////////
// FILTER HEAVY LOAD SUBJECTS
//////////////////////////////////////////////////

List<Subject> getHeavyLoadSubjects(List<Subject> subjects) {
  return subjects.where((subject) => subject.isHeavyLoad).toList();
}

//////////////////////////////////////////////////
// MATCH SUBJECT REQUIREMENTS
//////////////////////////////////////////////////

bool canAssignToLab(Subject subject) {
  if (subject.isLab) {
    return true;
  }

  return false;
}

//////////////////////////////////////////////////
// AUTO SUBJECT SORT FOR SCHEDULING
//////////////////////////////////////////////////

List<Subject> optimizeSchedulingOrder(List<Subject> subjects) {
  subjects.sort((a, b) {
    if (a.isLab && !b.isLab) {
      return -1;
    }

    if (!a.isLab && b.isLab) {
      return 1;
    }

    return b.units.compareTo(a.units);
  });

  return subjects;
}
