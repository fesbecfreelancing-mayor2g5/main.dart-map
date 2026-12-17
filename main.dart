void main() {
  // Q1
  print('--- Q1 ---');
  Map<String, dynamic> students = {
    "name": "Festus",
    "age": 37,
    "country": "Ghana",
    "course": "Full stack development",
  };
  print(students["name"]);
  print(students["age"]);
  print(students["country"]);
  print(students["course"]);

  // Q2
  print('--- Q2 ---');
  students["email"] = "mayor2g5@gmail.com";
  students["age"] = 36;
  students.remove("course");
  print(students);

  // Q3
  print('--- Q3 ---');
  print(students.containsKey("email"));
  print(students["phone"] ?? "Not provided");

  // Q4
  print('--- Q4 ---');
  Map<String, int> marks = {
    "English": 80,
    "Maths": 95,
    "Science": 85,
    "History": 72,
    "ICT": 90,
  };
  for (var entry in marks.entries) {
    print('${entry.key}: ${entry.value}');
  }

  print('--- forEach ---');
  marks.forEach((subject, mark) {
    print('$subject: $mark');
  });

  // Q5
  print('--- Q5 ---');
  int total = 0;
  for (var mark in marks.values) {
    total += mark;
  }
  double average = total / marks.length;
  print('Total: $total');
  print('Average: $average');

  // Q6
  print('--- Q6 ---');
  String topSubject = '';
  int topMark = 0;

  for (var entry in marks.entries) {
    if (entry.value > topMark) {
      topMark = entry.value;
      topSubject = entry.key;
    }
  }

  print('Highest: $topSubject with $topMark');
  print('Marks 85 and above:');
  for (var entry in marks.entries) {
    if (entry.value >= 85) {
      print('${entry.key}: ${entry.value}');
    }
  }

  // Q7
  print('--- Q7 ---');
  List<Map<String, dynamic>> products = [
    {"name": "Burger", "price": 25, "available": true},
    {"name": "Pizza", "price": 40, "available": true},
    {"name": "Sandwich", "price": 20, "available": false},
    {"name": "Fries", "price": 15, "available": true},
  ];
  print(products[1]["name"]);
  print(products[1]["price"]);

  products.add({"name": "Chicken", "price": 35, "available": true});
  products.add({"name": "Juice", "price": 10, "available": true});

  print(products);

  // Q8
  print('--- Q8 ---');
  for (var p in products) {
    if (p["name"] == "Burger") {
      p["price"] = 30;
    }
    if (p["name"] == "Sandwich") {
      p["available"] = true;
    }
  }
  products.removeWhere((p) => p["name"] == "Fries");
  print(products);

  // Q9
  print('--- Q9 ---');
  for (var p in products) {
    print('${p["name"]} - GHS ${p["price"]} - Available: ${p["available"]}');
  }
  print('Available and above 30:');
  for (var p in products) {
    if (p["available"] == true && p["price"] > 30) {
      print('${p["name"]} - ${p["price"]}');
    }
  }
  // Q10
  print('--- Q10 ---');
  int availableTotal = 0;
  for (var p in products) {
    if (p["available"] == true) {
      availableTotal += p["price"] as int;
    }
  }
  print('Total: $availableTotal');
  int unavailableCount = 0;
  for (var p in products) {
    if (p["available"] == false) {
      unavailableCount += 1;
    }
  }
  print('Unavailable: $unavailableCount');

  bool found = false;
  for (var p in products) {
    if (p["name"] == "Pizza") {
      print(p);
      found = true;
    }
  }
  if (!found) {
    print('Product not found');
  }
  // Q11
  print('--- Q11 ---');
  Map<String, Map<String, dynamic>> studentRecords = {
    "ST01": {"name": "Alex", "mark": 80},
    "ST02": {"name": "John", "mark": 95},
    "ST03": {"name": "David", "mark": 75},
  };
  print(studentRecords["ST01"]?["name"]);
  print(studentRecords["ST02"]?["mark"]);
  print(studentRecords["ST99"]?["name"] ?? "Student not found");
  // Q12
  print('--- Q12 ---');
  studentRecords["ST04"] = {"name": "Mary", "mark": 88};
  studentRecords["ST01"]!["mark"] = 85;
  studentRecords.remove("ST03");
  print(studentRecords);
  // Q13
  print('--- Q13 ---');
  int markSum = 0;
  String bestId = '';
  String bestName = '';
  int bestMark = 0;

  for (var entry in studentRecords.entries) {
    String id = entry.key;
    String name = entry.value["name"];
    int mark = entry.value["mark"] as int;

    print('$id - $name - $mark');
    markSum += mark;

    if (mark > bestMark) {
      bestMark = mark;
      bestId = id;
      bestName = name;
    }
  }

  double classAverage = markSum / studentRecords.length;
  print('Average mark: $classAverage');
  print('Highest: $bestName ($bestId) with $bestMark');
  // Q14
  print('--- Q14 ---');
  Map<String, dynamic> user = {
    "name": "Festus",
    "address": {"city": "Accra", "country": "Ghana"},
    "skills": ["Dart", "Flutter", "HTML"],
  };

  print(user["address"]["city"]);
  print(user["skills"][1]);

  user["address"]["country"] = "Nigeria";
  user["skills"].add("Firebase");
  print(user);
}
