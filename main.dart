import 'dart:io';

void main() {
  List<Map<String, dynamic>> students = [];
  print("Student Record Management");

  while (true){
    stdout.write("Enter name or type 'exit' to stop:");
    String? name = stdin.readLineSync();

    if (name== null || name.toLowerCase()== 'exit') {
      break;
    }

    stdout.write("Enter student ID: ");
    String? id = stdin.readLineSync();

    bool idExists = false;
    for (var s in students) {
      if (s['id'] == id) {
        idExists = true;
        break;
      }
    }
    if (idExists) {
      print("This ID already exists. Please try again.\n");
      continue;
    }

    stdout.write("Enter score(0 - 100): ");
    String? input= stdin.readLineSync();
    double? score =double.tryParse(input ?? '');
    if (score ==null || score< 0 || score >100) {
      print("Invalid score. Please try again.\n");
      continue;
    }

    String grade = getGrade(score);

    students.add({
      'name': name,
      'id': id,
      'score': score,
      'grade': grade,
    });

    print("Record added.\n");
  }


  if (students.isEmpty) {
    print("No student data entered.");
    return;
  }

  students.sort((a, b) => b['score'].compareTo(a['score']));

  print("\n Student List : ");
  for (var s in students) {
    print("Name: ${s['name']}, ID: ${s['id']}, Score: ${s['score']}, Grade: ${s['grade']}");
  }

  print("\n Summary ");
  print("Total students: ${students.length}");
  print("Highest score: ${students.first['score']} (${students.first['name']})");
  print("Lowest score: ${students.last['score']} (${students.last['name']})");
}

String getGrade(double score) {
  if (score >= 80) return 'A+';
  else if (score>= 70) return 'A';
  else if (score >=60) return 'B';
  else if (score >= 50) return 'C';
  else if (score>= 33) return 'D';
  else return 'F';
}

