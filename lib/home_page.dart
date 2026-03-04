import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_animated_button/flutter_animated_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> categories = [
    "Most Popular",
    "Historical",
    "Beaches",
    "Nature & Safari",
    "Religious Landmarks",
  ];

  final List<Map<String, dynamic>> destination = [
    {
      "title": "Giza Pyramids",
      "location": "Giza, Egypt",
      "price": "10",
      "image": "assets/images/All_Gizah_Pyramids_image.jpg",
      "netWork": false,
    },
    {
      "title": "Blue Hole",
      "location": "Dahab, Sinai",
      "price": "50",
      "image":
          "https://upload.wikimedia.org/wikipedia/commons/thumb/6/61/Great_Blue_Hole.jpg/500px-Great_Blue_Hole.jpg",
      "netWork": true,
    },
    {
      "title": "Siwa Oasis",

      "location": "Matrouh, Egypt",

      "price": "60",

      "image": "assets/images/Oasis_egypt_image.jpg",

      "netWork": false,
    },

    {
      "title": "Luxor Temple",

      "location": "Giza, Egypt",

      "price": "45",

      "image":
          "https://www.pyramidsdaytour.com/wp-content/uploads/2025/07/Egypt-Luxor-Temple1-SH.jpg",

      "netWork": true,
    },

    {
      "title": "Nubian Village",

      "location": "Aswan, Egypt",

      "price": "100",

      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKD-vwe3jjMBXOuiuIoIOVNy8jBsxg5wcJ_g&s",

      "netWork": true,
    },
  ];

  int selectIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 80,
        title: Text.rich(
          TextSpan(
            text: 'Hi, Abdelrhman👋\n',
            style: const TextStyle(color: Colors.grey, fontSize: 15),
            children: [
              TextSpan(
                text: 'Explore Egypt',
                style: TextStyle(
                  fontWeight: .bold,
                  color: Colors.black,
                  fontSize: 23,
                ),
              ),
            ],
          ),
        ),
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          const Padding(
            padding: .only(right: 15),
            child: CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage("assets/images/profile_image.png"),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const .all(16.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(
                height: 45,
                child: ListView.builder(
                  scrollDirection: .horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    bool isSelected = index == selectIndex;
                    return GestureDetector(
                      onTap: () => setState(() {
                        selectIndex = index;
                        log(categories[index]);
                      }),
                      child: Container(
                        margin: const .only(right: 10),
                        padding: const .symmetric(horizontal: 20),
                        alignment: .center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xff009688)
                              : Colors.white,
                          borderRadius: .circular(20),
                          border: .all(color: const Color(0xff009688)),
                        ),
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xff009688),
                            fontWeight: .bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                "Popular Destinations",
                style: TextStyle(fontWeight: .bold, fontSize: 22),
              ),
              const SizedBox(height: 15),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: destination.length,
                itemBuilder: (context, index) {
                  final item = destination[index];
                  return Container(
                    margin: const .only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: .circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: .circular(20),
                          ),
                          child: item['netWork']
                              ? Image.network(
                                  item['image'],
                                  height: 200,
                                  width: .infinity,
                                  fit: .cover,
                                )
                              : Image.asset(
                                  item['image'],
                                  height: 200,
                                  width: .infinity,
                                  fit: .cover,
                                ),
                        ),
                        Padding(
                          padding: const .all(15.0),
                          child: Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    item['title'],
                                    style: const TextStyle(
                                      fontWeight: .bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.location_on,
                                        size: 16,
                                        color: Colors.grey,
                                      ),
                                      Text(
                                        item['location'],
                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              AnimatedButton(
                                height: 50,
                                width: 140,
                                text: "Book \$${item['price']}",
                                selectedText: "Done ✅",
                                isReverse: true,
                                selectedTextColor: const Color(0xff3F51B5),
                                transitionType:
                                    TransitionType.BOTTOM_CENTER_ROUNDER,
                                backgroundColor: const Color(0xff009688),
                                borderColor: Colors.white,
                                borderRadius: 12,
                                borderWidth: 2,
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: .bold,
                                ),
                                onPress: () {
                                  log("Selected Destination: ${item['title']}");
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
