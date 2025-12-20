import 'package:flutter/material.dart';

import 'package:masar_app/login_screen.dart';
import 'package:masar_app/signin.dart';

class Intro extends StatefulWidget {
  const Intro({super.key});

  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.width * 0.8,
            width: MediaQuery.of(context).size.width * 1,

            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/image.png'),
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(height: 1),

          Container(
            width: MediaQuery.of(context).size.width * 1,
            height: MediaQuery.of(context).size.width * 0.6,

            decoration: BoxDecoration(
              color: Color(0xff1380A5),
              borderRadius: BorderRadius.circular(20),
            ),

            // rich text starts
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                // rich text start here
                RichText(
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,

                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "أهلا بك في مؤسسة المسار\n ",
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),

                      TextSpan(
                        text: "للفئات الخاصه\n",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10),

                Column(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: Text(" تسجيل الدخول "),
                    ),

                    SizedBox(height: 15),

                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Signin(),
                          ),
                        );
                      },
                      child: Text("انشاء حساب"),
                    ),

                    SizedBox(height: 10),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),

      // bottomNavigationBar: Icon(Icons.accessible),
    );
  }
}
