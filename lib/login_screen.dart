// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:masar_app/firebase/auth_services.dart';
// import 'package:masar_app/profile.dart';
// import 'package:masar_app/otp.dart';
import 'package:masar_app/profile.dart';

final TextEditingController _usernameController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
            height: MediaQuery.of(context).size.height * 0.6,

            decoration: BoxDecoration(
              color: Color(0xff1380A5),
              borderRadius: BorderRadius.circular(10),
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
                        text: "أهلا بك نحن سعداء بعودتك\n ",
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),

                      TextSpan(
                        text: "من فضلك قم بتسجيل الدخول\n",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10),
                // الميل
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
                        controller: _usernameController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          icon: Icon(Icons.email),
                          hintText: " الايميل",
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
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          icon: Icon(Icons.key),
                          hintText: "كلمه المرور ",

                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10),
                Text(
                  " هل نسيت كلمه المرور ؟",
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),

                SizedBox(height: 10),

                GestureDetector(
                  onTap: () async {
                    final email = _usernameController.text.trim();
                    final password = _passwordController.text.trim();

                    try {
                      final UserCredential =
                          await AuthServicesClass.loginUseingEmailAndPassword(
                            email: email,
                            password: password,
                          );
                      if (UserCredential.user != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Profile(),
                          ),
                        );
                      }
                    } catch (e) {
                      _showErrorDialog(
                        context,
                        e.toString().replaceAll("Exception: ", ""),
                      );
                    }
                  },
                ),
                Row(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Profile(),
                          ),
                        );
                      },
                      child: Text(" تسجيل الدخول "),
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
                      "ليس لديك حساب ؟",
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),

                    Text(
                      "انشاء حساب ",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),

                    // ElevatedButton(
                    //   onPressed: () {},
                    //   child: Text("انشاء حساب "),
                    // ),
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

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("خطأ في تسجيل الدخول"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("data"),
          ),
        ],
      ),
    );
  }
}
