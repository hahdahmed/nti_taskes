import 'package:flutter/material.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.width * 0.4,
            width: MediaQuery.of(context).size.width * 1,

            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/image2.png'),
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(height: 1),

          Container(
            width: MediaQuery.of(context).size.width * 1,
            height: MediaQuery.of(context).size.height * 0.64,

            decoration: BoxDecoration(
              color: Color(0xff1380A5),
              borderRadius: BorderRadius.circular(10),
            ),

            // rich text starts
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                // SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: TextField(
                        decoration: InputDecoration(
                          icon: Icon(Icons.person),
                          hintText: "الاسم بالكامل",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 5),

                // كلمه المرور
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: TextField(
                        decoration: InputDecoration(
                          icon: Icon(Icons.email),
                          hintText: " البريد الالكتروني",

                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 5),

                // كلمه المرور
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: TextField(
                        decoration: InputDecoration(
                          icon: Icon(Icons.phone),
                          hintText: " رقم الموبايل مع رمز الدوله بدون (+) ",

                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 5),

                // كلمه المرور
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: TextField(
                        decoration: InputDecoration(
                          icon: Icon(Icons.password),
                          hintText: "كلمه المرور ",

                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10),
                Row(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Checkbox(
                    //   value: agree,
                    //   activeColor: Colors.white,
                    //   checkColor: Colors.black54,
                    //   onChanged: (value) {
                    //     setState(() {
                    //       agree == value!;
                    //     });
                    //   },
                    // ),
                    Text(
                      "اوافق علي الشروط و الاحكام",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),

                    SizedBox(width: 15),
                  ],
                ),
                SizedBox(height: 10),

                Row(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: Text("انشاء حساب "),
                    ),

                    SizedBox(width: 15),
                  ],
                ),
                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  textDirection: TextDirection.rtl,
                  children: [
                    Text(
                      "  لديك حساب ؟",
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),

                    Text(
                      "تسجيل دخول ",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),

      // navigation bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        // backgroundColor: Colors.teal,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.cottage), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_on),
            label: "noti",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "profile"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "month",
          ),
        ],
      ),
    );
  }
}
