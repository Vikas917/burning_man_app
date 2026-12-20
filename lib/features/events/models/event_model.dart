class EventModel {
  const EventModel({
    required this.title,
    required this.description,
    required this.category,
    required this.date,
    required this.rawData,
    this.id,
    this.eventType,
    this.startTime,
    this.contact,
    this.otherLocation,
  });

  final int? id;
  final String title;
  final String description;
  final String category;
  final String date;
  final String? eventType;
  final String? startTime;
  final String? contact;
  final String? otherLocation;
  final Map<String, dynamic> rawData;

  factory EventModel.fromApi(Map<String, dynamic> json) {
    final eventType = json['event_type'];
    final eventTypeLabel = eventType is Map
        ? eventType['label']?.toString()
        : eventType?.toString();
    final occurrences = json['occurrence_set'];
    final firstOccurrence = occurrences is List && occurrences.isNotEmpty
        ? occurrences.first
        : null;
    final startTime = firstOccurrence is Map
        ? firstOccurrence['start_time']?.toString()
        : null;

    return EventModel(
      id: _asInt(json['id']),
      title: json['title']?.toString() ?? 'No Title',
      description: json['description']?.toString() ?? 'No Description',
      category: json['category']?.toString() ?? eventTypeLabel ?? 'Event',
      date: json['date']?.toString() ?? startTime ?? 'Date unavailable',
      eventType: eventTypeLabel,
      startTime: startTime,
      contact: json['contact']?.toString(),
      otherLocation: json['other_location']?.toString(),
      rawData: Map<String, dynamic>.from(json),
    );
  }

  factory EventModel.fromMap(Map<String, dynamic> map) => EventModel.fromApi(map);

  Map<String, dynamic> toMap() => {
        ...rawData,
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'date': date,
        if (eventType != null) 'event_type': eventType,
        if (startTime != null) 'start_time': startTime,
        if (contact != null) 'contact': contact,
        if (otherLocation != null) 'other_location': otherLocation,
      };

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '');
  }
}

