import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ////////// appbar
      appBar: AppBar(
        centerTitle: true,
        title: Text("Profile"),
        backgroundColor: Colors.indigo,

        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.edit))],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 240,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/sea.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),

                const CircleAvatar(
                  backgroundImage: AssetImage('assets/images/shahd.png'),
                  radius: 80,
                ),
              ],
            ),

            SizedBox(height: 40),

            ///////////////////////// name
            Text(
              "Shahd Ahmed",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            Text(
              "Software Engineer",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
            ),

            SizedBox(height: 20),

            Text(
              "BSNU",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.email),
                          SizedBox(width: 10),
                          Text("shahdAhmed@gmail.com"),

                          // Divider(
                          //   thickness: 1,
                          //   color: Colors.grey.shade300,
                          //   height: 30,
                          //   indent: 20,
                          //   endIndent:20,
                          // )
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12),

                //////////////////////////////// END OF EMAIL //////////////////////////
              ],
            ),
            SizedBox(
              height: 120,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.settings),
                    title: Text("Account Setting"),
                    trailing: Icon(Icons.arrow_forward_ios, size: 10),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.notifications),
                    title: Text("notification"),
                    trailing: Icon(Icons.arrow_forward_ios, size: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// // import 'package:masar_app/card_view.dart';

// class Home1 extends StatefulWidget {
//   const Home1({super.key});

//   @override
//   State<Home1> createState() => _Home1State();
// }

// class _Home1State extends State<Home1> {
//   ScrollController? get _controller => null;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               // row for image, icon, text  start here
//               customAppbarinfo(),

//               // row for image, icon, text  end here

//               // box of play with frinds starts
//               Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     Container(
//                       width: 500,
//                       height: 160,

//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: Colors.blue,
//                       ),

//                       child: Column(
//                         // crossAxisAlignment: CrossAxisAlignment.baseline,
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           RichText(
//                             textAlign: TextAlign.start,

//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "play with your\n ",
//                                   style: TextStyle(
//                                     fontSize: 24,
//                                     color: Colors.white,
//                                   ),
//                                 ),

//                                 TextSpan(
//                                   text: " frinds  \n",
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           SizedBox(height: 10),
//                           Row(
//                             // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               ElevatedButton(
//                                 onPressed: () {},
//                                 child: Text(" find friends"),
//                               ),

//                               SizedBox(width: 5),

//                               // Text("join quiz"),
//                               ElevatedButton(
//                                 onPressed: () {},
//                                 child: Text("join quiz "),
//                               ),

//                               // SizedBox(height: 10),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               Text("lessons"),
//               SizedBox(height: 5),

//               SizedBox(
//                 height: 100,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: 5,
//                   controller: _controller,

//                   itemBuilder: (context, index) => Container(
//                     decoration: BoxDecoration(),
//                     width: 250,
//                     height: 60,
//                     padding: const EdgeInsets.all(10),

//                     child: Column(
//                       children: [
//                         Image.asset(
//                           height: 35,
//                           width: 50,

//                           "assets/images/image.png",
//                         ),

//                         Row(
//                           children: [Icon(Icons.accessibility), Text("1 hour")],
//                         ),

//                         // Icon(Icons.abc), Text('data')
//                       ],
//                     ),
//                   ),
//                 ),
//               ),

//               SizedBox(height: 5),

//               Text("Top ranked"),

//               SizedBox(height: 5),

//               Container(
//                 width: MediaQuery.of(context).size.width * 1,
//                 height: MediaQuery.of(context).size.height * 0.1,

//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 margin: const EdgeInsets.symmetric(horizontal: 10),
//                 decoration: BoxDecoration(
//                   color: Colors.blue,
//                   borderRadius: BorderRadius.circular(10),
//                 ),

//                 child: Row(
//                   children: [
//                     Icon(Icons.one_k),
//                     SizedBox(width: 5),
//                     CircleAvatar(
//                       backgroundImage: AssetImage("assets/images/image2.png"),
//                       radius: 25,
//                     ),
//                     SizedBox(width: 10),

//                     Text(
//                       "shahd",
//                       style: TextStyle(color: Colors.white, fontSize: 14),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 5),
//               topRanked(),

//               // SizedBox(
//               //   height: 300,
//               //   width: 350,
//               //   child: GridView.count(
//               //     mainAxisSpacing: 5,
//               //     crossAxisCount: 4,
//               //     children: List.generate(
//               //       25,
//               //       // (index) => CardView(
//               //       //   // itemData: ';kokop',
//               //       //   // name: ' mk',
//               //       //   // price: '20',
//               //       //   // url: 'jijol',
//               //       // ),
//               //     ),
//               //   ),
//               // ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class customAppbarinfo extends StatelessWidget {
//   const customAppbarinfo({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // color: Colors.blue,
//       height: 150,
//       decoration: BoxDecoration(color: Colors.blue),

//       child: Row(
//         // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           CircleAvatar(
//             backgroundImage: AssetImage("assets/images/image2.png"),

//             radius: 50,
//           ),
//           SizedBox(width: 10),
//           Text("shahd Helloo"),
//           SizedBox(width: 250),
//           // Spacer(flex: 3),
//           Icon(Icons.notification_important),
//           Icon(Icons.badge),
//         ],
//       ),
//     );
//   }
// }

// Widget topRanked() {
//   return Column(
//     children: [
//       Container(
//         margin: EdgeInsets.all(10),
//         width: 450,
//         height: 80,

//         decoration: BoxDecoration(color: Colors.blue),
//       ),
//     ],
//   );
// }
