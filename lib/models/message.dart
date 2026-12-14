class Message {
  final String? id;
  final String text;
  final String sender;
  final DateTime createdAt;

  Message({
    this.id,
    required this.text,
    required this.sender,
    required this.createdAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['_id'] as String?,
      text: json['text'] as String? ?? '',
      sender: json['sender'] as String? ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'sender': sender,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}