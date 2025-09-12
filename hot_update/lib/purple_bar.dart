import 'package:eval_annotation/eval_annotation.dart';
import 'package:flutter/material.dart';

@RuntimeOverride('#myapp_main_scaffold_1')
Widget scaffoldUpdate(
    BuildContext context, int counter, void Function() incrementCounter) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Discover"),
      backgroundColor: Colors.deepPurple,
      actions: const [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: CircleAvatar(child: Icon(Icons.person_outline)),
        )
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Explore new places',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'Find destinations, experiences, and inspiration for your next adventure.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            hintText: 'Search destinations',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.grey.withOpacity(0.1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
          onTap: () {},
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 38,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              _CategoryChip(label: 'Trending', icon: Icons.local_fire_department),
              SizedBox(width: 8),
              _CategoryChip(label: 'Nature', icon: Icons.park_outlined),
              SizedBox(width: 8),
              _CategoryChip(label: 'Cities', icon: Icons.location_city),
              SizedBox(width: 8),
              _CategoryChip(label: 'Beaches', icon: Icons.beach_access),
              SizedBox(width: 8),
              _CategoryChip(label: 'Culture', icon: Icons.museum_outlined),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 3 / 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            _PlaceCard(
              title: 'Santorini',
              subtitle: 'Greece',
              imageUrl:
                  'https://images.unsplash.com/photo-1505764706515-aa95265c5abc?w=800',
            ),
            _PlaceCard(
              title: 'Kyoto',
              subtitle: 'Japan',
              imageUrl:
                  'https://images.unsplash.com/photo-1549692520-acc6669e2f0c?w=800',
            ),
            _PlaceCard(
              title: 'Banff',
              subtitle: 'Canada',
              imageUrl:
                  'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
            ),
            _PlaceCard(
              title: 'Marrakesh',
              subtitle: 'Morocco',
              imageUrl:
                  'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=800',
            ),
          ],
        ),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: 0,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Explore'),
        NavigationDestination(icon: Icon(Icons.favorite_outline), label: 'Saved'),
        NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
      ],
      onDestinationSelected: (index) {},
    ),
  );
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.icon});
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}

class _PlaceCard extends StatelessWidget {
  const _PlaceCard({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  final String title;
  final String subtitle;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        child: InkWell(
          onTap: () {},
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Ink.image(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Theme.of(context).hintColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
