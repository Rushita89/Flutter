import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Map<String, String>> restaurants = [
    {'name': 'Pizza Palace', 'cuisine': 'Italian'},
    {'name': 'Burger House', 'cuisine': 'Fast Food'},
    {'name': 'Spice Garden', 'cuisine': 'Indian'},
    {'name': 'Chinese Corner', 'cuisine': 'Chinese'},
    {'name': 'Sweet Treats', 'cuisine': 'Desserts'},
  ];

  List<Map<String, String>> favourites = [];

  void addFavourite(Map<String, String> restaurant) {
    setState(() {
      if (!favourites.contains(restaurant)) {
        favourites.add(restaurant);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${restaurant['name']} added to favourites'),
      ),
    );
  }

  Widget restaurantList(List<Map<String, String>> list) {
    if (list.isEmpty) {
      return const Center(
        child: Text(
          'No favourites yet',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final restaurant = list[index];

        return GestureDetector(
          onLongPress: () {
            if (selectedIndex == 0) {
              addFavourite(restaurant);
            }
          },
          child: Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(
                Icons.restaurant,
                color: Colors.orange,
                size: 35,
              ),
              title: Text(
                restaurant['name']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(restaurant['cuisine']!),
              trailing: const Icon(Icons.favorite_border),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0 ? 'Restaurants' : 'Favourites',
        ),
        backgroundColor: Colors.orange,
      ),

      body: selectedIndex == 0
          ? restaurantList(restaurants)
          : restaurantList(favourites),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Restaurants',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favourites',
          ),
        ],
      ),
    );
  }
}
