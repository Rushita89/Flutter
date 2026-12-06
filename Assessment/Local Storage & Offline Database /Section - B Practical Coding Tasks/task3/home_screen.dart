import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Selected tab index
  int selectedIndex = 0;

  // Restaurant List
  List<Map<String, String>> restaurants = [
    {
      'name': 'Pizza Palace',
      'cuisine': 'Italian',
    },
    {
      'name': 'Burger House',
      'cuisine': 'Fast Food',
    },
    {
      'name': 'Spice Garden',
      'cuisine': 'Indian',
    },
    {
      'name': 'Chinese Corner',
      'cuisine': 'Chinese',
    },
    {
      'name': 'Sweet Treats',
      'cuisine': 'Desserts',
    },
  ];

  // Favourite List
  List<Map<String, String>> favourites = [];

  // Add to favourites
  void addFavourite(Map<String, String> restaurant) {
    setState(() {
      if (!favourites.contains(restaurant)) {
        favourites.add(restaurant);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${restaurant['name']} added to Favourites',
        ),
      ),
    );
  }

  // Restaurant List Widget
  Widget restaurantList(List<Map<String, String>> list) {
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
            elevation: 4,

            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.orange,
                child: Icon(
                  Icons.restaurant,
                  color: Colors.white,
                ),
              ),

              title: Text(
                restaurant['name']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Text(
                restaurant['cuisine']!,
              ),

              trailing: const Icon(
                Icons.favorite_border,
                color: Colors.red,
              ),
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
          selectedIndex == 0
              ? 'Restaurants'
              : 'Favourites',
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

        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,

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
