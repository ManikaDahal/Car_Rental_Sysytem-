import 'package:car_rental_flutter/core/utils/color_utils.dart';
import 'package:car_rental_flutter/core/utils/string_utils.dart';
import 'package:car_rental_flutter/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Example top brand cars list
  List<TopBrandCars> topBrandsCarsList = [
    TopBrandCars(
        "https://thumbs.dreamstime.com/b/logo-bmw-formato-ai-aviable-di-vettore-colore-dell-automobile-239595216.jpg",
        "BMW"),
    TopBrandCars(
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2WazG9ogzCX-edCo-gI8grlP6RMHwR7otmg&s",
        "Audi"),
    TopBrandCars(
        "https://i.pinimg.com/736x/92/cb/cb/92cbcbe29a015a8452a731a284fa9e29.jpg",
        "Lexus"),
    TopBrandCars(
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQC7XzIu18WCc5zaiQUIwR_SLzdiUzRhdhuQ&s",
        "Tesla"),
    TopBrandCars(
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQC-gXdqyv0g-IYu2AhbDJLMGnauaBnKlwOIA&s",
        "Mercedes"),
    TopBrandCars(
        "https://global.toyota/pages/global_toyota/mobility/toyota-brand/emblem_001.jpg",
        "Toyota"),
  ];
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      
      
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Top Row: Location + Notification
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Location", style: TextStyle(color: Colors.grey)),
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined,
                              size: 20, color:primaryColor),
                          SizedBox(width: 4),
                          Text(
                            "New York, USA",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          )
                        ],
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.notifications_none_outlined,
                        color: Colors.grey),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// Search + Filter Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search car...",
                          border: InputBorder.none,
                          icon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.filter_list, color: Colors.white),
                  )
                ],
              ),

              const SizedBox(height: 20),

              /// Top Brands
              /// Top Brands title
                CustomText(
                  data: topBrandsStr,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),

                const SizedBox(height: 10),

                /// Horizontal list of top brands
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.13,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: topBrandsCarsList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 35,
                              backgroundColor:
                                  const Color.fromARGB(97, 223, 176, 176),
                              backgroundImage:
                                  NetworkImage(topBrandsCarsList[index].image),
                            ),
                            const SizedBox(height: 2),
                            CustomText(
                              data: topBrandsCarsList[index].name,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

              const SizedBox(height: 20),

              /// Popular Cars
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(popularCarStr,
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(seeAllStr,
                      style: TextStyle(color: primaryColor, fontSize: 16)),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 240,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CarCard(
                      name: "Audi Q7 50 Quattro",
                      price: "\$88",
                      image:
                          "https://cdn.pixabay.com/photo/2017/03/27/14/56/audi-2179220_1280.jpg",
                    ),
                    CarCard(
                      name: "Toyota Fortuner",
                      price: "\$120",
                      image:
                          "https://upload.wikimedia.org/wikipedia/commons/6/66/2015_Toyota_Fortuner_%28New_Zealand%29.jpg",
                    ),
                    CarCard(
                      name: "Audi Q7 50 Quattro",
                      price: "\$88",
                      image:
                          "https://cdn.pixabay.com/photo/2017/03/27/14/56/audi-2179220_1280.jpg",
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

/// Brand Logo with Label
class BrandIcon extends StatelessWidget {
  final String name;
  final String image;
  const BrandIcon({required this.name, required this.image, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(image),
            radius: 20,
            backgroundColor: Colors.white,
          ),
          const SizedBox(height: 4),
          Text(name, style: const TextStyle(fontSize: 12))
        ],
      ),
    );
  }
}

/// Car Card
class CarCard extends StatelessWidget {
  final String name;
  final String price;
  final String image;
  const CarCard(
      {required this.name, required this.price, required this.image, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              image,
              height: 120,
              width: 200,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Icon(Icons.local_gas_station, size: 16),
                    SizedBox(width: 6),
                    Text("90L"),
                    SizedBox(width: 12),
                    Icon(Icons.settings, size: 16),
                    SizedBox(width: 6),
                    Text("Manual"),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("$price/day",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: primaryColor)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "Rental Now",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class TopBrandCars {
  String image;
  String name;
  TopBrandCars(this.image, this.name);
}
