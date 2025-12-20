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
