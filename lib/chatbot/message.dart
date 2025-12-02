

class Message {
  final String text;
  final DateTime date;
  final bool isSentByMe;

  const Message({
    required this.text,
    required this.date,
    required this.isSentByMe,
  });

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'date': date.toIso8601String(),   // Convert the DateTime to ISO8601 string
      'isSentByMe': isSentByMe,
    };
  }

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      text: json['text'] as String,
      date: DateTime.parse(json['date'] as String),  // Convert the ISO8601 string back to DateTime
      isSentByMe: json['isSentByMe'] as bool,
    );
  }

}