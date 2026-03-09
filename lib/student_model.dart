class StudentModel {
  final String name;
  final int grade;
  final int age;

  StudentModel({required this.name, required this.grade, required this.age});

  factory StudentModel.fromMap(Map<String, dynamic> mapStudent){
    return StudentModel(
      name: mapStudent['name'],
      grade: mapStudent['grade'],
      age: mapStudent['age'],
    );
  }
}