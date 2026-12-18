import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/floating_bottom_nav.dart';
import '../../events/presentation/home_screen.dart';
import '../../events/presentation/widgets/event_cards.dart';
import '../../events/providers/events_provider.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: [
              HomeScreen(
                onOpenDiscoverTab: () => setState(() => _currentIndex = 3),
              ),
              const _UpcomingScheduleTab(),
              const _MyTicketsTab(),
              const _DiscoverSearchTab(),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: FloatingBottomNav(
                currentIndex: _currentIndex,
                onTap: (index) => setState(() => _currentIndex = index),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingScheduleTab extends ConsumerWidget {
  const _UpcomingScheduleTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsAsync = ref.watch(lastTicketsLeftProvider);
    final favoriteIds = ref.watch(favoriteEventIdsProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upcoming Events',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: eventsAsync.when(
                data: (events) => ListView.separated(
                  itemCount: events.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final event = events[index];
                    return LastTicketsEventTile(
                      event: event,
                      isFavorite: favoriteIds.contains(event.id),
                      onTap: () => context.push('/events/${event.id}'),
                      onGetTicketTap: () => context.push('/events/${event.id}'),
                      onFavoriteToggle: () => ref
                          .read(favoriteEventIdsProvider.notifier)
                          .toggle(event.id),
                    );
                  },
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, __) => const SizedBox.shrink(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MyTicketsTab extends StatelessWidget {
  const _MyTicketsTab();

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.confirmation_number_outlined,
                size: 56,
                color: AppColors.textSecondary,
              ),
              SizedBox(height: 12),
              Text(
                'No Tickets Yet',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 6),
              Text(
                'Your booked QR tickets will appear here once you complete a booking.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DiscoverSearchTab extends ConsumerStatefulWidget {
  const _DiscoverSearchTab();

  @override
  ConsumerState<_DiscoverSearchTab> createState() => _DiscoverSearchTabState();
}

class _DiscoverSearchTabState extends ConsumerState<_DiscoverSearchTab> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final eventsAsync = ref.watch(featuredEventsProvider);
    final favoriteIds = ref.watch(favoriteEventIdsProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Discover',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            TextField(
              onChanged: (value) => setState(() => _query = value.trim()),
              decoration: InputDecoration(
                hintText: 'Search events, artists, or venues',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: AppColors.borderSubtle),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: AppColors.borderSubtle),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: eventsAsync.when(
                data: (events) {
                  final filtered = events.where((e) {
                    if (_query.isEmpty) return true;
                    final q = _query.toLowerCase();
                    return e.title.toLowerCase().contains(q) ||
                        e.venue.toLowerCase().contains(q) ||
                        e.category.toLowerCase().contains(q);
                  }).toList();

                  return ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final event = filtered[index];
                      return LastTicketsEventTile(
                        event: event,
                        isFavorite: favoriteIds.contains(event.id),
                        onTap: () => context.push('/events/${event.id}'),
                        onGetTicketTap: () =>
                            context.push('/events/${event.id}'),
                        onFavoriteToggle: () => ref
                            .read(favoriteEventIdsProvider.notifier)
                            .toggle(event.id),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, __) => const SizedBox.shrink(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
