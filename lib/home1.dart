import 'package:flutter/material.dart';

class Home1 extends StatefulWidget {
  const Home1({super.key});

  @override
  State<Home1> createState() => _Home1State();
}

class _Home1State extends State<Home1> {
  ScrollController? get _controller => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // row for image, icon, text  start here
            Container(
              // color: Colors.blue,
              height: 150,
              decoration: BoxDecoration(color: Colors.blue),

              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage("assets/images/image2.png"),

                    radius: 50,
                  ),
                  SizedBox(width: 10),
                  Text("shahd halloo"),
                  SizedBox(width: 250),
                  // Spacer(flex: 3),
                  Icon(Icons.notification_important),
                  Icon(Icons.badge),
                ],
              ),
            ),

            // row for image, icon, text  end here

            // box of play with frinds starts
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    width: 500,
                    height: 250,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.blue,
                    ),

                    child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.baseline,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        RichText(
                          textAlign: TextAlign.start,

                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "play with your\n ",
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.white,
                                ),
                              ),

                              TextSpan(
                                text: " frinds  \n",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(
                              onPressed: () {},
                              child: Text(" find friends"),
                            ),

                            SizedBox(width: 15),

                            ElevatedButton(
                              onPressed: () {},
                              child: Text("join quiz "),
                            ),

                            SizedBox(height: 10),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Text("lessons"),
            SizedBox(height: 10),

            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 2,
                controller: _controller,

                itemBuilder: (context, index) => Container(
                  decoration: BoxDecoration(),
                  width: 250,
                  height: 60,
                  padding: const EdgeInsets.all(10),
                  // color: Colors.teal,
                  child: Column(
                    children: [
                      Image.asset(
                        height: 35,
                        width: 50,

                        "assets/images/image.png",
                      ),

                      Row(
                        children: [Icon(Icons.accessibility), Text("1 hour")],
                      ),

                      // Icon(Icons.abc), Text('data')
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
