import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailedScreen extends StatefulWidget {
  @override
  _DetailedScreenState createState() => _DetailedScreenState();
}

class _DetailedScreenState extends State<DetailedScreen> {
  // --- STATIC DATA DEFINITION ---
  final Map<String, dynamic> staticData = {
    'title': 'Complete Flutter Bootcamp 2026',
    'Deatileddescription': 'Master Flutter and Dart by building real-world projects from scratch.',
    'ratings': '4.9',
    'enrolled': '15,430',
    'hours': '54.5',
    'author': 'Angela Yu',
    'language': 'English',
    'date': '03/2026',
    'image': 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97',
    'trailer': 'https://www.sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
    'price': '499',
    'notPrice': '3,500',
    'des': 'This course is designed for beginners and professionals alike. You will learn state management, clean architecture, and how to integrate Firebase seamlessly into your apps.',
    'Requirements': 'No prior programming experience required. A Mac or PC with internet access.',
    'curriculum': '12 Sections • 154 Lectures • 54h 10m total length',
  };

  @override
  Widget build(BuildContext context) {
    // We use staticData instead of Get.arguments
    var course = staticData; // Fallback to staticData if no arguments provided

    course['price'] = Get.arguments['price'] ?? course['price'];
    course['title'] = Get.arguments['title'] ?? course['title'];
    course['author'] = Get.arguments['author'] ?? course['author'];
    course['image'] = Get.arguments['image'] ?? course['image'];
    


    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: Icon(EvaIcons.share, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(EvaIcons.shoppingCartOutline, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Better alignment
            children: [
              Text(course['title'],
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 28.0,
                      fontWeight: FontWeight.bold)),
              Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: Text(course['Deatileddescription'],
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16.0)),
              ),
              
              const SizedBox(height: 20),

              // Info Row 1 (Ratings, Enrolled, Hours)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoChip(Icons.star, course['ratings']),
                  _infoChip(Icons.person, '${course['enrolled']} Enrolled'),
                  _infoChip(Icons.access_time, '${course['hours']}h'),
                ],
              ),

              const SizedBox(height: 10),

              // Author Chip
              Stack(
                children: [
                  _infoChip(Icons.edit, 'Created By ${course['author']}', isFullWidth: true),

                  // const SizedBox(height: 10),

                  // Info Row 2 (Language, Date)
                  Column(
                    children: [
                       const SizedBox(height: 20), //bug here
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _infoChip(Icons.language, course['language']),
                          _infoChip(Icons.update, 'Updated ${course['date']}'),
                        ],
                      ),
                    ],
                  )
                ],
              ),

              // Video Preview Section
              GestureDetector(
                onTap: () {
                  Get.snackbar("Video Player", "Loading trailer...", colorText: Colors.white);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        height: 220.0,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            image: DecorationImage(
                                image: NetworkImage(course['image']),
                                fit: BoxFit.cover,
                                colorFilter: ColorFilter.mode(
                                    Colors.black45, BlendMode.darken))),
                      ),
                      Column(
                        children: [
                          Icon(Icons.play_circle_fill, color: Colors.white, size: 70.0),
                          Text('Preview this course',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.0)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Buy Buttons
              Container(
                width: double.infinity,
                height: 55.0,
                decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(10.0)),
                child: Center(
                  child: Text('Buy Now for \$${course['price']}',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              
              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(child: _actionButton('Add To Cart', Colors.white)),
                  const SizedBox(width: 10),
                  Expanded(child: _actionButton('Add To Wishlist', Colors.white)),
                ],
              ),

              const SizedBox(height: 25),

              // Expansion Tiles
              _buildExpansionTile('Description', course['des']),
              _buildExpansionTile('Requirements', course['Requirements'], icon: Icons.info_outline),
              
              // Curriculum Section
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(10)),
                  child: ListTile(
                    title: Text('Curriculum',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    subtitle: Text(course['curriculum'],
                        style: TextStyle(color: Colors.grey.shade400)),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // --- REUSABLE UI HELPERS ---

  Widget _infoChip(IconData icon, String label, {bool isFullWidth = false}) {
    return Container(
      width: isFullWidth ? double.infinity : null,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: Colors.white24)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          SizedBox(width: 6),
          Text(label, style: TextStyle(color: Colors.white, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _actionButton(String title, Color textColor) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.0),
          color: Colors.grey.shade900),
      child: Center(
        child: Text(title,
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildExpansionTile(String title, String content, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(10)),
        child: ExpansionTile(
          iconColor: Colors.white,
          collapsedIconColor: Colors.white,
          title: Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  if (icon != null) Icon(icon, color: Colors.blueAccent),
                  if (icon != null) SizedBox(width: 10),
                  Expanded(child: Text(content, style: TextStyle(color: Colors.grey.shade400))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}