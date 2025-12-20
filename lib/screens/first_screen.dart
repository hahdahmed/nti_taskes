import 'package:flutter/material.dart';
import 'package:task_profile/screens/profile.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),

      ////////////////////////     appbar
      ///
      appBar: AppBar(
        backgroundColor: Colors.indigo,

        title: _buildSearchBar(),
        centerTitle: true,
      ),

      //////////////////////////    bootom bar
      ///
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: Colors.deepPurple,
        unselectedItemColor: Colors.blueGrey,
        selectedItemColor: Colors.black,

        onTap: (index) {
          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Profile()),
            );
            return;
          }
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "alarm"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "setting"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "profile"),
        ],
      ),

      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: "Featured"),
              Tab(text: "Categories"),
              Tab(text: "Trending"),
            ],
          ),

          ///////////// tab bar conant
          ///
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // tab featured
                      featuredGrid(),

                      // tab Categories
                      Center(
                        child: Text(
                          "Categories contant",
                          style: TextStyle(fontSize: 30),
                        ),
                      ),

                      // tab Trending
                      Center(
                        child: Text(
                          "Trending contant",
                          style: TextStyle(fontSize: 30),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          listviewCatecory(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 40,

      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: const Row(children: [Icon(Icons.search, color: Colors.grey)]),
    );
  }

  // Widget _buildTabBar() {
  //   return Container(
  //     color: Colors.blueGrey,
  //     child: TabBar(
  //       controller: _tabController,
  //       labelColor: Colors.white,
  //       unselectedLabelColor: Colors.white70,
  //       tabs: [
  //         Tab(text: "Featured"),
  //         Tab(text: "Categories"),
  //         Tab(text: "Trending"),
  //       ],
  //     ),
  //   );
  // }
}

class featuredGrid extends StatelessWidget {
  const featuredGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 card in every row
        mainAxisSpacing: 16, // space between cards in column
        crossAxisSpacing: 16, // space between cards in row
        childAspectRatio: .8, // size of card
      ),

      // itemCount: 6, // num of cards
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Image.asset(
                  "assets/images/shahd.png",
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                child: Column(
                  children: [
                    Text(
                      "data",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(height: 2),
                    Text(
                      "sea 1",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(height: 6),

                    Text(
                      "230\$",
                      style: TextStyle(fontSize: 18, color: Colors.amberAccent),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        /////////////////////////////////////
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Image.asset(
                  "assets/images/shahd.png",
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Column(
                  children: [
                    Text(
                      "data",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(height: 2),
                    Text(
                      "sea 1",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(height: 6),

                    Text(
                      "230\$",
                      style: TextStyle(fontSize: 18, color: Colors.amberAccent),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        /////////////////////////////////////
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Image.asset(
                  "assets/images/shahd.png",
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Column(
                  children: [
                    Text(
                      "data",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(height: 2),
                    Text(
                      "sea 1",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(height: 6),

                    Text(
                      "230\$",
                      style: TextStyle(fontSize: 18, color: Colors.amberAccent),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        ////////////////////////////////////
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Image.asset("assets/images/shahd.png", fit: BoxFit.fill),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Column(
                  children: [
                    Text(
                      "data",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(height: 2),
                    Text(
                      "sea 1",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(height: 6),

                    Text(
                      "230\$",
                      style: TextStyle(fontSize: 18, color: Colors.amberAccent),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class listviewCatecory extends StatelessWidget {
  const listviewCatecory({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,

      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Container(
            margin: EdgeInsets.only(right: 20),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(100),
                  ),

                  padding: EdgeInsets.all(10),
                  child: Icon(Icons.laptop, size: 40),
                ),
                Text(
                  "Laptop",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),

          ////////////////////////
          Column(
            children: [
              Container(
                margin: EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(100),
                ),

                padding: EdgeInsets.all(10),
                child: Icon(Icons.electric_bike, size: 40),
              ),
              Text(
                "bike",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),

          //////////////////
          Column(
            children: [
              Container(
                margin: EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(100),
                ),

                padding: EdgeInsets.all(10),
                child: Icon(Icons.car_crash, size: 40),
              ),
              Text(
                "car",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          ///////////////////
          Column(
            children: [
              Container(
                margin: EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(100),
                ),

                padding: EdgeInsets.all(10),
                child: Icon(Icons.phone, size: 40),
              ),
              Text(
                "mobile",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),

          ////////////////////////////
          Column(
            children: [
              Container(
                margin: EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(100),
                ),

                padding: EdgeInsets.all(10),
                child: Icon(Icons.phone, size: 40),
              ),
              Text(
                "mobile",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),

          ////////////////////////////
          ///
          Column(
            children: [
              Container(
                margin: EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(100),
                ),

                padding: EdgeInsets.all(10),
                child: Icon(Icons.phone, size: 40),
              ),
              Text(
                "mobile",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),

          ////////////////////////////
          Column(
            children: [
              Container(
                margin: EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(100),
                ),

                padding: EdgeInsets.all(10),
                child: Icon(Icons.electric_bike, size: 40),
              ),
              Text(
                "bike",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),

          //////////////////
          Column(
            children: [
              Container(
                margin: EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(100),
                ),

                padding: EdgeInsets.all(10),
                child: Icon(Icons.electric_bike, size: 40),
              ),
              Text(
                "bike",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),

          //////////////////
        ],
      ),
    );
  }
}
