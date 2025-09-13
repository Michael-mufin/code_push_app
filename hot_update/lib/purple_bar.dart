import 'package:eval_annotation/eval_annotation.dart';
import 'package:flutter/material.dart';

@RuntimeOverride('#myapp_main_scaffold_1')
Widget scaffoldUpdate(
    BuildContext context, int counter, void Function() incrementCounter) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Discover"),
      backgroundColor: Colors.green,
      actions: const [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Icon(Icons.person_outline, color: Colors.white),
        )
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Explore new places',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        const Text(
          'Find destinations, experiences, and inspiration for your next adventure.',
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: const [
              Icon(Icons.search),
              SizedBox(width: 8),
              Text('Search destinations'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _CategoryButton(label: 'Trending', icon: Icons.local_fire_department),
              const SizedBox(width: 8),
              _CategoryButton(label: 'Nature', icon: Icons.park),
              const SizedBox(width: 8),
              _CategoryButton(label: 'Cities', icon: Icons.location_city),
              const SizedBox(width: 8),
              _CategoryButton(label: 'Beaches', icon: Icons.beach_access),
              const SizedBox(width: 8),
              _CategoryButton(label: 'Culture', icon: Icons.museum),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image(
                image: NetworkImage('https://images.unsplash.com/photo-1505764706515-aa95265c5abc?w=200'),
                width: 56,
                height: 56,
              ),
            ),
            title: const Text('Santorini'),
            subtitle: const Text('Greece'),
            onTap: () {},
          ),
        ),
        Card(
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image(
                image: NetworkImage('https://images.unsplash.com/photo-1549692520-acc6669e2f0c?w=200'),
                width: 56,
                height: 56,
              ),
            ),
            title: const Text('Kyoto'),
            subtitle: const Text('Japan'),
            onTap: () {},
          ),
        ),
        Card(
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image(
                image: NetworkImage('https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=200'),
                width: 56,
                height: 56,
              ),
            ),
            title: const Text('Banff'),
            subtitle: const Text('Canada'),
            onTap: () {},
          ),
        ),
        Card(
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image(
                image: NetworkImage('https://images.unsplash.com/photo-1519681393784-d120267933ba?w=200'),
                width: 56,
                height: 56,
              ),
            ),
            title: const Text('Marrakesh'),
            subtitle: const Text('Morocco'),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(icon: const Icon(Icons.explore), onPressed: () {}),
            IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
            IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
          ],
        ),
      ],
    ),
  );
}

class _CategoryButton extends StatelessWidget {
  const _CategoryButton({required this.label, required this.icon});
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
   
    return TextButton(onPressed: () {}, child: Text(label));
  }
}
