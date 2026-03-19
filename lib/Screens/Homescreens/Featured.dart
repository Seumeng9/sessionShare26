// import 'package:demo_sharing_session26/Screens/DetailSection/DetailedScreen.dart';
// import 'package:demo_sharing_session26/Screens/MyList.dart';
// import 'package:demo_sharing_session26/Services/DataController.dart';
// import 'package:eva_icons_flutter/eva_icons_flutter.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:get/get.dart';

// class Featured extends StatefulWidget {
//   @override
//   _FeaturedState createState() => _FeaturedState();
// }

// class _FeaturedState extends State<Featured> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         actions: [
//           IconButton(
//             icon: Icon(EvaIcons.shoppingCartOutline),
//             onPressed: () => Get.to(MyList()),
//           )
//         ],
//         backgroundColor: Colors.black,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Sale Banner
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Container(
//                 height: 150.0,
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10.0),
//                     image: DecorationImage(
//                         fit: BoxFit.contain,
//                         image: AssetImage('images/sale1.png'))),
//               ),
//             ),

//             // Countdown Timer UI
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Container(
//                   height: 80.0,
//                   width: double.infinity,
//                   color: Colors.blueAccent,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text('Courses now on sale', style: TextStyle(color: Colors.white, fontSize: 20.0)),
//                       Text('1 Day Left', style: TextStyle(color: Colors.white, fontSize: 22.0, fontWeight: FontWeight.bold))
//                     ],
//                   )),
//             ),

//             _buildSectionTitle('Featured'),
//             _buildCourseList('featured'),

//             _buildSectionTitle('Top Courses in development'),
//             _buildCourseList('top'),
//           ],
//         ),
//       ),
//     );
//   }

//   // Reusable Section Title
//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 8.0, top: 16.0, bottom: 8.0),
//       child: Text(title, style: TextStyle(color: Colors.white, fontSize: 22.0, fontWeight: FontWeight.bold)),
//     );
//   }

//   // Reusable Course List Widget
//   Widget _buildCourseList(String category) {
//     return SizedBox(
//       height: 320.0,
//       child: 
//                ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: featuredListData.length,
//                 itemBuilder: (context, index) {

                  
//                   final course = featuredListData[index];

//                   print("data item: $course");
//                   return GestureDetector(
//                     onTap: () {
//                       Get.to(DetailedScreen(), arguments: course);
//                     },
//                     child: Container(
//                       width: 220.0,
//                       margin: EdgeInsets.all(8.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Course Image
//                           Container(
//                             height: 120.0,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(5.0),
//                               image: DecorationImage(
//                                 fit: BoxFit.cover,
//                                 image: NetworkImage(course['image']),
//                               ),
//                             ),
//                           ),
//                           // Title
//                           Padding(
//                             padding: const EdgeInsets.only(top: 8.0),
//                             child: Text(
//                               course['title'],
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.bold),
//                             ),
//                           ),
//                           // Author
//                           Text(course['author'], style: TextStyle(color: Colors.grey, fontSize: 12.0)),
//                           // Ratings
//                           Row(
//                             children: [
//                               ...List.generate(5, (index) => Icon(Icons.star, color: Colors.yellow, size: 14)),
//                               SizedBox(width: 4),
//                               Text(course['ratings'], style: TextStyle(color: Colors.grey, fontSize: 12.0)),
//                               Text(' (${course['enrolled']})', style: TextStyle(color: Colors.grey, fontSize: 12.0)),
//                             ],
//                           ),
//                           // Price
//                           Row(
//                             children: [
//                               Icon(FontAwesomeIcons.dollarSign.data, color: Colors.white, size: 16),
//                               Text(course['price'], style: TextStyle(color: Colors.white, fontSize: 20.0, fontWeight: FontWeight.bold)),
//                               if (course.containsKey('notPrice')) ...[
//                                 SizedBox(width: 8),
//                                 Text(
//                                   course['notPrice'],
//                                   style: TextStyle(color: Colors.grey, decoration: TextDecoration.lineThrough, fontSize: 14),
//                                 ),
//                               ]
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               )

//     );
//   }
// }



import 'package:demo_sharing_session26/Screens/DetailSection/DetailedScreen.dart';
import 'package:demo_sharing_session26/Screens/MyList.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class Featured extends StatefulWidget {
  @override
  _FeaturedState createState() => _FeaturedState();
}

class _FeaturedState extends State<Featured> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F), // Deep black-grey
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        title: const Text("Discovery", 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        actions: [
          IconButton(
            icon: const Icon(EvaIcons.shoppingCartOutline, color: Colors.white),
            onPressed: () => Get.to(MyList()),
          ),
          const SizedBox(width: 8),
        ],
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroBanner(),
            _buildSectionTitle('Featured for You'),
            _buildCourseList('featured'),
            const SizedBox(height: 10),
            _buildSectionTitle('Top in Development'),
            _buildCourseList('top'),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)], // Modern Purple-Blue
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            )
          ]
        ),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              bottom: -20,
              child: Icon(EvaIcons.flash, size: 150, color: Colors.white.withOpacity(0.1)),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('FLASH SALE', 
                    style: TextStyle(color: Colors.white70, letterSpacing: 2, fontWeight: FontWeight.bold)),
                  const Text('All Courses 80% Off', 
                    style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                    child: const Text('Ends in 23h : 59m', 
                      style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          TextButton(onPressed: () {}, child: const Text("See All", style: TextStyle(color: Colors.blueAccent))),
        ],
      ),
    );
  }

  Widget _buildCourseList(String category) {
    // Correctly pick the list based on the category passed
    final List<Map<String, dynamic>> currentList = 
        (category == 'featured') ? featuredListData : topCoursesListData;

    return SizedBox(
      height: 280.0,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: currentList.length,
        itemBuilder: (context, index) {
          final course = currentList[index];
          return GestureDetector(
            onTap: () => Get.to(DetailedScreen(), arguments: course),
            child: Container(
              width: 200.0,
              margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image with Badge
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.network(course['image'], height: 110, width: 200, fit: BoxFit.cover),
                      ),
                      if (index % 3 == 0) // Randomly mark some as bestsellers for UI demo
                        Positioned(
                          top: 8, left: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(4)),
                            child: const Text('BESTSELLER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(course['title'], 
                          maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 4),
                        Text(course['author'], style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const SizedBox(width: 4),
                            Text(course['ratings'], style: const TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
                            Text(' (${course['enrolled']})', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Text('\$${course['price']}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            if (course.containsKey('notPrice'))
                              Text('₹${course['notPrice']}', 
                                style: const TextStyle(color: Colors.grey, fontSize: 12, decoration: TextDecoration.lineThrough)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}



List<Map<String, dynamic>> featuredListData = [
  {
    'image': 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97',
    'title': 'Flutter Masterclass 2026',
    'author': 'Alex Bank',
    'ratings': '4.9',
    'enrolled': '12,400',
    'price': '499',
    'notPrice': '3,500',
  },
  {
    'image': 'https://images.unsplash.com/photo-1555066931-4365d14bab8c',
    'title': 'Advanced Python Backend',
    'author': 'Sarah Jenkins',
    'ratings': '4.8',
    'enrolled': '8,200',
    'price': '599',
    'notPrice': '2,999',
  },
  {
    'image': 'https://images.unsplash.com/photo-1587620962725-abab7fe55159',
    'title': 'UI/UX Design with Figma',
    'author': 'Gary Simon',
    'ratings': '4.7',
    'enrolled': '22,150',
    'price': '399',
    'notPrice': '1,500',
  },
  {
    'image': 'https://images.unsplash.com/photo-1498050108023-c5249f4df085',
    'title': 'Fullstack React & Node',
    'author': 'Maximilian M.',
    'ratings': '4.9',
    'enrolled': '45,000',
    'price': '699',
    'notPrice': '4,200',
  },
  {
    'image': 'https://images.unsplash.com/photo-1558494949-ef010cbdcc48',
    'title': 'Cloud Computing with AWS',
    'author': 'Stephane Maarek',
    'ratings': '4.8',
    'enrolled': '30,200',
    'price': '450',
    'notPrice': '2,100',
  },
  {
    'image': 'https://images.unsplash.com/photo-1504639725590-34d0984388bd',
    'title': 'Cyber Security Beginner to Pro',
    'author': 'Nathan House',
    'ratings': '4.6',
    'enrolled': '14,000',
    'price': '550',
    'notPrice': '3,000',
  },
  {
    'image': 'https://images.unsplash.com/photo-1531297484001-80022131f5a1',
    'title': 'Machine Learning A-Z',
    'author': 'Kirill Eremenko',
    'ratings': '4.5',
    'enrolled': '98,000',
    'price': '499',
    'notPrice': '5,000',
  },
  {
    'image': 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5',
    'title': 'Ethical Hacking Course',
    'author': 'Zaid Sabih',
    'ratings': '4.8',
    'enrolled': '56,700',
    'price': '399',
    'notPrice': '2,400',
  },
  {
    'image': 'https://images.unsplash.com/photo-1516116216624-53e697fedbea',
    'title': 'Dart for Beginners',
    'author': 'Priyanka Tyagi',
    'ratings': '4.7',
    'enrolled': '5,400',
    'price': '299',
    'notPrice': '999',
  },
  {
    'image': 'https://images.unsplash.com/photo-1508830524289-0adcbe822b40',
    'title': 'Clean Architecture in Flutter',
    'author': 'Reso Coder',
    'ratings': '4.9',
    'enrolled': '11,200',
    'price': '899',
    'notPrice': '4,500',
  },
  {
    'image': 'https://images.unsplash.com/photo-1461749280684-dccba630e2f6',
    'title': 'Modern PHP 8 Development',
    'author': 'Jeffrey Way',
    'ratings': '4.8',
    'enrolled': '9,800',
    'price': '450',
    'notPrice': '1,800',
  },
  {
    'image': 'https://images.unsplash.com/photo-1551033406-611cf9a28f67',
    'title': 'Unity Game Dev 2D/3D',
    'author': 'Rick Davidson',
    'ratings': '4.7',
    'enrolled': '20,400',
    'price': '499',
    'notPrice': '3,200',
  },
];


List<Map<String, dynamic>> topCoursesListData = [
  {
    'image': 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4',
    'title': 'Deep Learning with PyTorch',
    'author': 'Andrej Karpathy',
    'ratings': '5.0',
    'enrolled': '4,200',
    'price': '899',
  },
  {
    'image': 'https://images.unsplash.com/photo-1527689368864-3a821dbccc34',
    'title': 'Go Lang: The Complete Guide',
    'author': 'Todd McLeod',
    'ratings': '4.8',
    'enrolled': '15,000',
    'price': '399',
  },
  {
    'image': 'https://images.unsplash.com/photo-1542831371-29b0f74f9713',
    'title': 'Docker & Kubernetes Mastery',
    'author': 'Bret Fisher',
    'ratings': '4.9',
    'enrolled': '32,000',
    'price': '650',
  },
  {
    'image': 'https://images.unsplash.com/photo-1507721999472-8ed4421c4af2',
    'title': 'SQL for Data Analytics',
    'author': 'Colt Steele',
    'ratings': '4.7',
    'enrolled': '50,100',
    'price': '299',
  },
  {
    'image': 'https://images.unsplash.com/photo-1519389950473-47ba0277781c',
    'title': 'The Web Developer Bootcamp',
    'author': 'Colt Steele',
    'ratings': '4.9',
    'enrolled': '850,000',
    'price': '499',
  },
  {
    'image': 'https://images.unsplash.com/photo-1484417856213-919a66a3b27c',
    'title': 'Microservices with Java',
    'author': 'John Thompson',
    'ratings': '4.6',
    'enrolled': '12,300',
    'price': '550',
  },
  {
    'image': 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b',
    'title': 'Android Jetpack Compose',
    'author': 'Philipp Lackner',
    'ratings': '4.9',
    'enrolled': '7,800',
    'price': '450',
  },
  {
    'image': 'https://images.unsplash.com/photo-1579403175398-b5a744b7aa33',
    'title': 'Tableau 2026 A-Z',
    'author': 'Dustin Cabral',
    'ratings': '4.7',
    'enrolled': '9,200',
    'price': '350',
  },
  {
    'image': 'https://images.unsplash.com/photo-1552664730-d307ca884978',
    'title': 'Agile & Scrum Certification',
    'author': 'Jeff Sutherland',
    'ratings': '4.5',
    'enrolled': '44,000',
    'price': '199',
  },
  {
    'image': 'https://images.unsplash.com/photo-1520333789090-1afc82db536a',
    'title': 'Flutter Animations Master',
    'author': 'Felix Angelov',
    'ratings': '4.9',
    'enrolled': '6,500',
    'price': '799',
  },
  {
    'image': 'https://images.unsplash.com/photo-1522071820081-009f0129c71c',
    'title': 'Leadership for Managers',
    'author': 'Dale Carnegie',
    'ratings': '4.8',
    'enrolled': '18,200',
    'price': '599',
  },
  {
    'image': 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4',
    'title': 'Financial Trading Strategy',
    'author': 'Mohsen Hassan',
    'ratings': '4.6',
    'enrolled': '25,600',
    'price': '899',
  },
];