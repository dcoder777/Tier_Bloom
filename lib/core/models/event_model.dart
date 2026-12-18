import 'package:flutter/foundation.dart';

enum EventDateFilter {
  all('All'),
  today('Today'),
  tomorrow('Tomorrow'),
  thisWeek('This week'),
  pickDate('Pick Date');

  const EventDateFilter(this.label);
  final String label;
}

enum FaqCategory {
  tickets('Tickets'),
  hospitality('Hospitality'),
  venues('Venues');

  const FaqCategory(this.label);
  final String label;
}

@immutable
class EventPerformer {
  const EventPerformer({
    required this.id,
    required this.name,
    required this.role,
    required this.avatarAsset,
  });

  final String id;
  final String name;
  final String role;
  final String avatarAsset;

  factory EventPerformer.fromJson(Map<String, dynamic> json) {
    return EventPerformer(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      role: json['role'] as String? ?? '',
      avatarAsset: json['avatarAsset'] as String? ?? '',
    );
  }
}

@immutable
class EventFaq {
  const EventFaq({
    required this.question,
    required this.answer,
    required this.category,
  });

  final String question;
  final String answer;
  final FaqCategory category;

  factory EventFaq.fromJson(Map<String, dynamic> json) {
    final categoryName = json['category'] as String? ?? 'tickets';
    return EventFaq(
      question: json['question'] as String? ?? '',
      answer: json['answer'] as String? ?? '',
      category: FaqCategory.values.firstWhere(
        (c) => c.name == categoryName,
        orElse: () => FaqCategory.tickets,
      ),
    );
  }
}

@immutable
class EventItem {
  const EventItem({
    required this.id,
    required this.title,
    required this.venue,
    required this.city,
    required this.dateLabel,
    required this.dayNumber,
    required this.monthYearLabel,
    required this.dayOfWeek,
    required this.timeLabel,
    required this.priceLabel,
    required this.imageAsset,
    required this.category,
    this.hasVideoPreview = false,
    this.about = '',
    this.guidelines = const [],
    this.performers = const [],
    this.faqs = const [],
  });

  final String id;
  final String title;
  final String venue;
  final String city;
  final String dateLabel;
  final String dayNumber;
  final String monthYearLabel;
  final String dayOfWeek;
  final String timeLabel;
  final String priceLabel;
  final String imageAsset;
  final String category;
  final bool hasVideoPreview;
  final String about;
  final List<String> guidelines;
  final List<EventPerformer> performers;
  final List<EventFaq> faqs;

  factory EventItem.fromJson(Map<String, dynamic> json) {
    return EventItem(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      venue: json['venue'] as String? ?? '',
      city: json['city'] as String? ?? '',
      dateLabel: json['dateLabel'] as String? ?? '',
      dayNumber: json['dayNumber'] as String? ?? '',
      monthYearLabel: json['monthYearLabel'] as String? ?? '',
      dayOfWeek: json['dayOfWeek'] as String? ?? '',
      timeLabel: json['timeLabel'] as String? ?? '',
      priceLabel: json['priceLabel'] as String? ?? '',
      imageAsset: json['imageAsset'] as String? ?? '',
      category: json['category'] as String? ?? 'Event',
      hasVideoPreview: json['hasVideoPreview'] as bool? ?? false,
      about: json['about'] as String? ?? '',
      guidelines: (json['guidelines'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      performers: (json['performers'] as List<dynamic>? ?? [])
          .map((e) => EventPerformer.fromJson(e as Map<String, dynamic>))
          .toList(),
      faqs: (json['faqs'] as List<dynamic>? ?? [])
          .map((e) => EventFaq.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
