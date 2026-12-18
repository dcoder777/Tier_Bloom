import '../../../core/models/event_model.dart';

/// Contract for fetching events. Swap [MockEventsRepository] with an
/// API-backed implementation once the Swagger spec is integrated.
abstract interface class EventsRepository {
  Future<List<EventItem>> getFeaturedEvents();
  Future<List<EventItem>> getEventsNearYou();
  Future<List<EventItem>> getNewAnnouncements();
  Future<List<EventItem>> getLastTicketsLeft();
  Future<EventItem?> getEventById(String id);
}

class MockEventsRepository implements EventsRepository {
  const MockEventsRepository();

  static const List<EventPerformer> _defaultPerformers = [
    EventPerformer(
      id: 'p1',
      name: 'B. Fernandes',
      role: 'Captain',
      avatarAsset: 'assets/images/player_avatar.png',
    ),
    EventPerformer(
      id: 'p2',
      name: 'K. Mainoo',
      role: 'Midfielder',
      avatarAsset: 'assets/images/player_avatar.png',
    ),
    EventPerformer(
      id: 'p3',
      name: 'A. Garnacho',
      role: 'Forward',
      avatarAsset: 'assets/images/player_avatar.png',
    ),
    EventPerformer(
      id: 'p4',
      name: 'L. Martinez',
      role: 'Defender',
      avatarAsset: 'assets/images/player_avatar.png',
    ),
    EventPerformer(
      id: 'p5',
      name: 'A. Onana',
      role: 'Goalkeeper',
      avatarAsset: 'assets/images/player_avatar.png',
    ),
  ];

  static const List<EventFaq> _defaultFaqs = [
    EventFaq(
      category: FaqCategory.tickets,
      question: 'When will I receive my event tickets?',
      answer:
          'Your digital QR tickets are delivered instantly to the Tickets tab and your registered email right after checkout.',
    ),
    EventFaq(
      category: FaqCategory.tickets,
      question: 'Is it safe to buy tickets with Tier Bloom?',
      answer:
          'Yes. Every ticket on Tier Bloom is issued directly by verified organizers with encrypted QR validation at the gate.',
    ),
    EventFaq(
      category: FaqCategory.tickets,
      question: 'Are there age restrictions?',
      answer:
          'Guests under 16 must be accompanied by an adult ticket holder. VIP lounge zones are 18+.',
    ),
    EventFaq(
      category: FaqCategory.hospitality,
      question: 'What is included in the Hospitality pass?',
      answer:
          'Priority fast-track entry, access to the shaded lounge deck, complimentary welcome drinks, and dedicated restrooms.',
    ),
    EventFaq(
      category: FaqCategory.venues,
      question: 'Is parking available at the venue?',
      answer:
          'Paid valet and general parking zones open 2 hours before gates open. Ride-share drop-off is located at Gate B.',
    ),
  ];

  static final List<EventItem> _allEvents = [
    const EventItem(
      id: 'evt-featured-1',
      title: 'Manchester United vs City',
      venue: 'Port Stadium, Colombo',
      city: 'Colombo',
      dateLabel: '14 NOV - 31st Dec 2026 (Today)',
      dayNumber: '25',
      monthYearLabel: 'Jan 2027',
      dayOfWeek: 'Fri',
      timeLabel: '25 Jan 2027 • 9:00 PM',
      priceLabel: 'LKR 4,200',
      imageAsset: 'assets/images/event_hero_football.png',
      category: 'Sports',
      hasVideoPreview: true,
      about:
          'Experience an electrifying exhibition clash under the floodlights at Port Stadium, Colombo featuring top international stars and live halftime entertainment.',
      guidelines: [
        'Gates open 90 minutes prior to kick-off.',
        'Outside food, beverages, and professional cameras are not permitted.',
        'Keep your digital QR ticket brightness at maximum at the scanner.',
      ],
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-featured-2',
      title: 'Colombo Music Fest 2026',
      venue: 'Port City, Colombo',
      city: 'Colombo',
      dateLabel: '12 Jan 2027',
      dayNumber: '12',
      monthYearLabel: 'Jan 2027',
      dayOfWeek: 'Tue',
      timeLabel: '12 Jan 2027 • 6:30 PM',
      priceLabel: 'LKR 4,500',
      imageAsset: 'assets/images/event_music_fest.png',
      category: 'Music',
      hasVideoPreview: true,
      about:
          'A full-evening beachfront music festival bringing acoustic, indie, and electronic headliners to Port City.',
      guidelines: [
        'Wristbands are issued upon QR scan at the main gate.',
        'Re-entry is not permitted after 8:00 PM.',
      ],
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-featured-3',
      title: 'Neon Concert Stage',
      venue: 'Lotus Tower, Colombo',
      city: 'Colombo',
      dateLabel: '24 Oct 2026',
      dayNumber: '24',
      monthYearLabel: 'Oct 2026',
      dayOfWeek: 'Sat',
      timeLabel: '24 Oct 2026 • 8:00 PM',
      priceLabel: 'LKR 5,000',
      imageAsset: 'assets/images/event_concert_neon.png',
      category: 'Live Music',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-featured-4',
      title: 'Whitewater Rafting Open',
      venue: 'Kitulgala Rapids',
      city: 'Kitulgala',
      dateLabel: '24 Oct 2026',
      dayNumber: '24',
      monthYearLabel: 'Oct 2026',
      dayOfWeek: 'Sat',
      timeLabel: '24 Oct 2026 • 7:00 AM',
      priceLabel: 'LKR 3,800',
      imageAsset: 'assets/images/event_rafting.png',
      category: 'Adventure',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-featured-5',
      title: 'After Hours Showcase',
      venue: 'Galle Face Green',
      city: 'Colombo',
      dateLabel: '30 Oct 2026',
      dayNumber: '30',
      monthYearLabel: 'Oct 2026',
      dayOfWeek: 'Fri',
      timeLabel: '30 Oct 2026 • 9:00 PM',
      priceLabel: 'LKR 6,500',
      imageAsset: 'assets/images/event_thumb_5.png',
      category: 'Nightlife',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-near-1',
      title: 'Colombo Music Fest',
      venue: 'Port City, Colombo',
      city: 'Colombo',
      dateLabel: '12 Jan 2027',
      dayNumber: '12',
      monthYearLabel: 'Jan 2027',
      dayOfWeek: 'Tue',
      timeLabel: '6:30 PM',
      priceLabel: 'LKR 4,500',
      imageAsset: 'assets/images/event_music_fest.png',
      category: 'Music',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-near-2',
      title: 'Manchester United vs Fulham',
      venue: 'Port City, Colombo',
      city: 'Colombo',
      dateLabel: '25 Jan 2027',
      dayNumber: '25',
      monthYearLabel: 'Jan 2027',
      dayOfWeek: 'Mon',
      timeLabel: '6:30 PM',
      priceLabel: 'LKR 4,500',
      imageAsset: 'assets/images/event_thumb_2.png',
      category: 'Sports',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-ann-1',
      title: 'Neon Club Night',
      venue: 'Lotus Tower, Colombo',
      city: 'Colombo',
      dateLabel: 'Fri, 24 Oct • 9:00 PM',
      dayNumber: '24',
      monthYearLabel: 'Oct 2026',
      dayOfWeek: 'Fri',
      timeLabel: 'Fri, 24 Oct • 9:00 PM',
      priceLabel: 'LKR 3,500',
      imageAsset: 'assets/images/event_neon_club.png',
      category: 'Nightlife',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-ann-2',
      title: 'Beach Party Colombo',
      venue: 'Beach Ground, Colombo',
      city: 'Colombo',
      dateLabel: 'Fri, 24 Oct • 9:00 AM',
      dayNumber: '24',
      monthYearLabel: 'Oct 2026',
      dayOfWeek: 'Fri',
      timeLabel: 'Fri, 24 Oct • 9:00 AM',
      priceLabel: 'LKR 2,900',
      imageAsset: 'assets/images/event_beach_party.png',
      category: 'Party',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-last-1',
      title: 'Equestrian Show Jumping',
      venue: 'Port Stadium, Colombo',
      city: 'Colombo',
      dateLabel: 'Fri, 24 Oct • 9:00 PM',
      dayNumber: '24',
      monthYearLabel: 'Oct 2026',
      dayOfWeek: 'Fri',
      timeLabel: 'Fri, 24 Oct • 9:00 PM',
      priceLabel: 'LKR 3,200',
      imageAsset: 'assets/images/event_equestrian.png',
      category: 'Sports',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-last-2',
      title: 'Rafting Competition',
      venue: 'Lotus Tower, Colombo',
      city: 'Colombo',
      dateLabel: 'Sat, 24 Oct • 7:00 AM',
      dayNumber: '24',
      monthYearLabel: 'Oct 2026',
      dayOfWeek: 'Sat',
      timeLabel: 'Sat, 24 Oct • 7:00 AM',
      priceLabel: 'LKR 2,500',
      imageAsset: 'assets/images/event_rafting.png',
      category: 'Adventure',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
    const EventItem(
      id: 'evt-last-3',
      title: 'Rock Fest Show Colombo',
      venue: 'Lotus Tower, Colombo',
      city: 'Colombo',
      dateLabel: 'Sun, 24 Oct • 9:00 PM',
      dayNumber: '24',
      monthYearLabel: 'Oct 2026',
      dayOfWeek: 'Sun',
      timeLabel: 'Sun, 24 Oct • 9:00 PM',
      priceLabel: 'LKR 4,000',
      imageAsset: 'assets/images/event_rock_fest.png',
      category: 'Music',
      performers: _defaultPerformers,
      faqs: _defaultFaqs,
    ),
  ];

  @override
  Future<List<EventItem>> getFeaturedEvents() async =>
      _allEvents.take(5).toList();

  @override
  Future<List<EventItem>> getEventsNearYou() async =>
      _allEvents.where((e) => e.id.startsWith('evt-near')).toList();

  @override
  Future<List<EventItem>> getNewAnnouncements() async =>
      _allEvents.where((e) => e.id.startsWith('evt-ann')).toList();

  @override
  Future<List<EventItem>> getLastTicketsLeft() async =>
      _allEvents.where((e) => e.id.startsWith('evt-last')).toList();

  @override
  Future<EventItem?> getEventById(String id) async {
    for (final event in _allEvents) {
      if (event.id == id) return event;
    }
    return _allEvents.first;
  }
}
