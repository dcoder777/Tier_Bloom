import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/event_model.dart';
import '../data/events_repository.dart';

final eventsRepositoryProvider = Provider<EventsRepository>((ref) {
  return const MockEventsRepository();
});

final featuredEventsProvider = FutureProvider<List<EventItem>>((ref) {
  return ref.watch(eventsRepositoryProvider).getFeaturedEvents();
});

final eventsNearYouProvider = FutureProvider<List<EventItem>>((ref) {
  return ref.watch(eventsRepositoryProvider).getEventsNearYou();
});

final newAnnouncementsProvider = FutureProvider<List<EventItem>>((ref) {
  return ref.watch(eventsRepositoryProvider).getNewAnnouncements();
});

final lastTicketsLeftProvider = FutureProvider<List<EventItem>>((ref) {
  return ref.watch(eventsRepositoryProvider).getLastTicketsLeft();
});

final eventByIdProvider =
    FutureProvider.family<EventItem?, String>((ref, id) {
  return ref.watch(eventsRepositoryProvider).getEventById(id);
});

final selectedCountryProvider = StateProvider<String>((ref) => 'Sri Lanka');

final selectedDateFilterProvider =
    StateProvider<EventDateFilter>((ref) => EventDateFilter.all);

final favoriteEventIdsProvider =
    StateNotifierProvider<FavoriteEventsNotifier, Set<String>>(
  (ref) => FavoriteEventsNotifier(),
);

class FavoriteEventsNotifier extends StateNotifier<Set<String>> {
  FavoriteEventsNotifier() : super(<String>{});

  void toggle(String eventId) {
    if (state.contains(eventId)) {
      state = {...state}..remove(eventId);
    } else {
      state = {...state, eventId};
    }
  }
}
