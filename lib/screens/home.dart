import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: ListView(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "search",
                      prefix: Icon(Icons.search),
                      fillColor: Colors.grey[200],
                      filled: true,
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Icon(Icons.menu, size: 40),
                ),
              ],
            ),

            ///////////////////////////////////////////
            Container(height: 30),
            Text(
              "categories",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),

            ////////////////////////
            listviewCatecory(),

            ////////////////////////
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Best sells",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            ///////////////////////////
            gridViewbestseller(),

            /////////////////////////
            listviewCatecory(),
            //////////////////////////////
          ],
        ),
      ),

      ////////////////////////////////////////
      ///
      ///bottom navigatebar
      ///
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color.fromRGBO(2, 39, 69, 1),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "alarm"),

          BottomNavigationBarItem(icon: Icon(Icons.cabin), label: "alarm"),

          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "alarm"),

          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "alarm"),
        ],
      ),

      /////////////////////////////////////
      ///
      ///floating Acion Button
      floatingActionButton: FloatingActionButton(
        // onPressed:
        //  () => Navigator.push(Builder(: builder), route),
        //  child: Icon((Icons.ad_units)),
        onPressed: () {
          print("button pressed");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class gridViewbestseller extends StatelessWidget {
  const gridViewbestseller({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),

      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 250,
      ),
      children: [
        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                // padding: EdgeInsets.all(5),
                width: 300,
                color: Colors.grey,
                child: Image.asset(
                  "assets/images/sea.png",
                  height: 150,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                "sea 1",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "dekjio;jij",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "230\$",
                style: TextStyle(
                  fontSize: 18,
                  color: const Color.fromARGB(255, 98, 18, 10),
                ),
              ),
            ],
          ),
        ),

        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 300,
                color: Colors.grey,
                child: Image.asset(
                  "assets/images/sea.png",
                  height: 150,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                "sea 1",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "dekjio;jij",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "230\$",
                style: TextStyle(
                  fontSize: 18,
                  color: const Color.fromARGB(255, 98, 18, 10),
                ),
              ),
            ],
          ),
        ),

        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 300,
                color: Colors.grey,
                child: Image.asset(
                  "assets/images/sea.png",
                  height: 150,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                "sea 1",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "dekjio;jij",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "230\$",
                style: TextStyle(
                  fontSize: 18,
                  color: const Color.fromARGB(255, 98, 18, 10),
                ),
              ),
            ],
          ),
        ),

        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 300,
                color: Colors.grey,
                child: Image.asset(
                  "assets/images/sea.png",
                  height: 150,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                "sea 1",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "dekjio;jij",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "230\$",
                style: TextStyle(
                  fontSize: 18,
                  color: const Color.fromARGB(255, 98, 18, 10),
                ),
              ),
            ],
          ),
        ),

        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 300,
                color: Colors.grey,
                child: Image.asset(
                  "assets/images/sea.png",
                  height: 150,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                "sea 1",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "dekjio;jij",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "230\$",
                style: TextStyle(
                  fontSize: 18,
                  color: const Color.fromARGB(255, 98, 18, 10),
                ),
              ),
            ],
          ),
        ),

        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 300,
                color: Colors.grey,
                child: Image.asset(
                  "assets/images/sea.png",
                  height: 150,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                "sea 1",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "dekjio;jij",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "230\$",
                style: TextStyle(
                  fontSize: 18,
                  color: const Color.fromARGB(255, 98, 18, 10),
                ),
              ),
            ],
          ),
        ),

        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 300,
                color: Colors.grey,
                child: Image.asset(
                  "assets/images/sea.png",
                  height: 150,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                "sea 1",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "dekjio;jij",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "230\$",
                style: TextStyle(
                  fontSize: 18,
                  color: const Color.fromARGB(255, 98, 18, 10),
                ),
              ),

              // Icon(Icons.favorite,
              // label: "noti",),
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
