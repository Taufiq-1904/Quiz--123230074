import 'package:flutter/material.dart';
import '../data/food.dart';
import 'food_detail_page.dart';
import 'profile_page.dart';

class FoodListPage extends StatefulWidget {
  final String username;

  const FoodListPage({super.key, required this.username});

  @override
  State<FoodListPage> createState() => _FoodListPageState();
}

class _FoodListPageState extends State<FoodListPage> {
  List<bool> added = List.generate(dummyFoods.length, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Food List"), centerTitle: true),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Welcome, ${widget.username}",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: dummyFoods.length,

              itemBuilder: (context, index) {
                final food = dummyFoods[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 15),

                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FoodDetailPage(
                            food: food,
                            isFavorite: added[index],
                            onFavoriteToggle: () {
                              setState(() {
                                added[index] = !added[index];
                              });
                            },
                          ),
                        ),
                      );
                    },

                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(12),

                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                food.image,
                                width: 90,
                                height: 130,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${food.name} (${food.calories} kcal)",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  Text(
                                    food.category,
                                    style: const TextStyle(color: Colors.grey),
                                  ),

                                  const SizedBox(height: 8),

                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                        size: 18,
                                      ),

                                      const SizedBox(width: 5),

                                      Text(
                                        "Rp ${food.price.toStringAsFixed(0)}",
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 10),

                                  Align(
                                    alignment: Alignment.centerLeft,

                                    child: OutlinedButton(
                                      style: OutlinedButton.styleFrom(
                                        backgroundColor: added[index]
                                            ? Colors.blue
                                            : Colors.white,

                                        side: BorderSide(
                                          color: added[index]
                                              ? Colors.blue
                                              : Colors.grey,
                                        ),

                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),

                                      onPressed: () {
                                        setState(() {
                                          added[index] = !added[index];
                                        });
                                      },

                                      child: Text(
                                        added[index] ? "Added" : "Add to List",

                                        style: TextStyle(
                                          color: added[index]
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProfilePage(
                      username: widget.username,
                      nim: "123230074",
                      hobby: "Reading Books",
                    ),
                  ),
                );
              },
              child: const Text('Go to Profile'),
            ),
          ),
        ],
      ),
    );
  }
}
