class Notemodel {
  final String? title;
  final String? typesomething;
  final String date;
  bool isDone;

  Notemodel({
    required this.title,
    required this.typesomething,
    required this.date,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      "Title": title,
      "Typesomething": typesomething,
      "date": date,
      "isDone": isDone
    };
  }

  factory Notemodel.formjeson(Map<String, dynamic> json) {
    return Notemodel(
      title: json["Title"],
      typesomething: json["Typesomething"],
      date: json["date"] ?? "",
      isDone: json["isDone"] ?? false,
    );
  }
}
