import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/event_model.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/events_provider.dart';
import 'widgets/event_cards.dart';
import 'widgets/featured_carousel.dart';
import 'widgets/home_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({
    super.key,
    required this.onOpenDiscoverTab,
  });

  final VoidCallback onOpenDiscoverTab;

  void _showCountryPicker(BuildContext context, WidgetRef ref) {
    const countries = ['Sri Lanka', 'India', 'United Kingdom', 'Singapore'];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Select Region',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            ...countries.map(
              (country) => ListTile(
                title: Text(country),
                trailing: ref.read(selectedCountryProvider) == country
                    ? const Icon(Icons.check_rounded,
                        color: AppColors.primaryDark)
                    : null,
                onTap: () {
                  ref.read(selectedCountryProvider.notifier).state = country;
                  Navigator.of(sheetContext).pop();
                },
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showProfileSheet(BuildContext context, WidgetRef ref) {
    final favoriteCount = ref.read(favoriteEventIdsProvider).length;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.primaryDark,
                    child: Icon(Icons.person, color: AppColors.textOnDark),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Guest User',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Static preview profile',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      context.go('/login');
                    },
                    child: const Text('Sign in'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.favorite_outline_rounded),
                title: const Text('Saved Events'),
                trailing: Text(
                  '$favoriteCount',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showShareFeedback(BuildContext context, EventItem event) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Share link copied for ${event.title}'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _handleFilterTap(
    BuildContext context,
    WidgetRef ref,
    EventDateFilter filter,
  ) async {
    ref.read(selectedDateFilterProvider.notifier).state = filter;
    if (filter == EventDateFilter.pickDate) {
      await showDatePicker(
        context: context,
        initialDate: DateTime(2026, 10, 24),
        firstDate: DateTime(2026, 1, 1),
        lastDate: DateTime(2028, 12, 31),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCountry = ref.watch(selectedCountryProvider);
    final selectedFilter = ref.watch(selectedDateFilterProvider);
    final favoriteIds = ref.watch(favoriteEventIdsProvider);

    final featuredAsync = ref.watch(featuredEventsProvider);
    final nearYouAsync = ref.watch(eventsNearYouProvider);
    final announcementsAsync = ref.watch(newAnnouncementsProvider);
    final lastTicketsAsync = ref.watch(lastTicketsLeftProvider);

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(
              selectedCountry: selectedCountry,
              onCountryTap: () => _showCountryPicker(context, ref),
              onProfileTap: () => _showProfileSheet(context, ref),
              onSearchTap: onOpenDiscoverTab,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: () => _handleFilterTap(
                  context,
                  ref,
                  EventDateFilter.today,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Events ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Today',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: AppColors.warmAccent,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: AppColors.warmAccent,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            featuredAsync.when(
              data: (events) => FeaturedCarousel(
                events: events,
                favoriteIds: favoriteIds,
                onEventTap: (event) => context.push('/events/${event.id}'),
                onFavoriteToggle: (event) => ref
                    .read(favoriteEventIdsProvider.notifier)
                    .toggle(event.id),
                onShareTap: (event) => _showShareFeedback(context, event),
              ),
              loading: () => const SizedBox(
                height: 440,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (_, __) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 28),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Events',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 32,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: EventDateFilter.values.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = EventDateFilter.values[index];
                  final isSelected = filter == selectedFilter;
                  return GestureDetector(
                    onTap: () => _handleFilterTap(context, ref, filter),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.textPrimary
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.textPrimary
                              : AppColors.borderSubtle,
                        ),
                      ),
                      child: Text(
                        filter.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: isSelected
                              ? AppColors.textOnDark
                              : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            _SectionHeader(
              title: 'Events Near You',
              onSeeAllTap: onOpenDiscoverTab,
            ),
            const SizedBox(height: 12),
            nearYouAsync.when(
              data: (events) => SizedBox(
                height: 344,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: events.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    final event = events[index];
                    return NearYouEventCard(
                      event: event,
                      isFavorite: favoriteIds.contains(event.id),
                      onTap: () => context.push('/events/${event.id}'),
                      onFavoriteToggle: () => ref
                          .read(favoriteEventIdsProvider.notifier)
                          .toggle(event.id),
                      onShareTap: () => _showShareFeedback(context, event),
                    );
                  },
                ),
              ),
              loading: () => const SizedBox(height: 200),
              error: (_, __) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 24),
            _SectionHeader(
              title: 'New Announcements',
              onSeeAllTap: onOpenDiscoverTab,
            ),
            const SizedBox(height: 12),
            announcementsAsync.when(
              data: (events) => SizedBox(
                height: 228,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: events.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final event = events[index];
                    return AnnouncementEventCard(
                      event: event,
                      onTap: () => context.push('/events/${event.id}'),
                    );
                  },
                ),
              ),
              loading: () => const SizedBox(height: 180),
              error: (_, __) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Last Tickets Left',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            lastTicketsAsync.when(
              data: (events) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: events
                      .map(
                        (event) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: LastTicketsEventTile(
                            event: event,
                            isFavorite: favoriteIds.contains(event.id),
                            onTap: () => context.push('/events/${event.id}'),
                            onGetTicketTap: () =>
                                context.push('/events/${event.id}'),
                            onFavoriteToggle: () => ref
                                .read(favoriteEventIdsProvider.notifier)
                                .toggle(event.id),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              loading: () => const SizedBox(height: 140),
              error: (_, __) => const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.onSeeAllTap,
  });

  final String title;
  final VoidCallback onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          GestureDetector(
            onTap: onSeeAllTap,
            child: const Text(
              'See all',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
