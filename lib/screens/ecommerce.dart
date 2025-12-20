import 'package:flutter/material.dart';

class ComplexHomeScreen extends StatefulWidget {
  const ComplexHomeScreen({super.key});

  @override
  State<ComplexHomeScreen> createState() => _ComplexHomeScreenState();
}

class _ComplexHomeScreenState extends State<ComplexHomeScreen>
    with TickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: _buildSearchBar(),
        centerTitle: true,
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),

      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                _buildTabContent(),
                _buildTabContent(),
                _buildTabContent(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------
  // Search Bar
  Widget _buildSearchBar() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 8),
          Text("Search...", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // -------------------------------
  // TabBar
  Widget _buildTabBar() {
    return Container(
      color: Colors.indigo,
      child: TabBar(
        controller: tabController,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white70,
        tabs: const [
          Tab(text: "Featured"),
          Tab(text: "Categories"),
          Tab(text: "Trending"),
        ],
      ),
    );
  }

  // -------------------------------
  // Tab Content → CustomScrollView
  Widget _buildTabContent() {
    return CustomScrollView(
      slivers: [
        // ---------- GridView ----------
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildGridItem(),
              childCount: 4,
            ),
          ),
        ),

        // ---------- Horizontal List ----------
        SliverToBoxAdapter(
          child: Container(
            height: 100,
            margin: const EdgeInsets.symmetric(vertical: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  width: 90,
                  margin: const EdgeInsets.only(right: 12),
                  child: Column(
                    children: [
                      const CircleAvatar(radius: 30),
                      const SizedBox(height: 8),
                      Text("Item $index"),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // -------------------------------
  // Grid Item Box
  Widget _buildGridItem() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(height: 120, color: Colors.grey[300]),
          const SizedBox(height: 10),
          const Text("Item Name", style: TextStyle(fontSize: 16)),
          const Text("Price", style: TextStyle(color: Colors.grey)),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite_border),
            ),
          ),
        ],
      ),
    );
  }
}




// import 'package:flutter/material.dart';

// class Ecommerce extends StatefulWidget {
//   const Ecommerce({super.key});

//   @override
//   State<Ecommerce> createState() => _EcommerceState();
// }

// class _EcommerceState extends State<Ecommerce>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(

//     appBar: AppBar(
//     title: Text("Ecommerce"),
//     bottom: TabBar(
//       controller: _tabController,
//       tabs: [
//         Tab(text: "Laptop"),
//         Tab(text: "Phone"),
//         Tab(text: "Accessory"),
//       ],
//     ),
//   ),
//   drawer: Drawer(),
//   body: Column(
//     children: [
//       Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: TextFormField(
//           decoration: InputDecoration(
//             hintText: "Search",
//             prefixIcon: Icon(Icons.search),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(100),
//             ),
//           ),
//         ),
//       ),
//       Expanded(
//         child: TabBarView(
//           controller: _tabController,
//           children: [
//             Center(child: Text("Laptop Content")),
//             Center(child: Text("Phone Content")),
//             Center(child: Text("Accessory Content")),
//           ],
//         ),
//       ),
//     ],
//   ),
// ),

//   }
// }


// body: Container(
      //   child: ListView(
      //     // children: [
      //     //   Row(
      //     //     children: [
      //     //       Expanded(
      //     //         child: TextFormField(
      //     //           decoration: InputDecoration(
      //     //             hintText: "search",
      //     //             prefix: Icon(Icons.search),
      //     //             icon: Icon(Icons.search),
      //     //             border: OutlineInputBorder(
      //     //               borderRadius: BorderRadius.circular(100),
      //     //             ),
      //     //           ),
      //     //         ),
      //     //       ),
      //     //     ],
      //     //   ),
      //     // ],
      //   ),
      // ),
      // appBar: PreferredSize(
      //   preferredSize: Size.fromHeight(60),
      //   child: AppBar(
      //     title: TextFormField(
      //       decoration: InputDecoration(
      //         hintText: "search",
      //         prefix: Icon(Icons.search),
      //         // icon: Icon(Icons.search),
      //         border: OutlineInputBorder(
      //           borderRadius: BorderRadius.circular(100),
      //         ),
      //       ),
      //     ),
      //   ),

      //   // title: Container(
      //   //   child: TextFormField(
      //   //     decoration: InputDecoration(
      //   //       hintText: "search",
      //   //       prefix: Icon(Icons.search),
      //   //       // icon: Icon(Icons.search),
      //   //       border: OutlineInputBorder(
      //   //         borderRadius: BorderRadius.circular(100),
      //   //       ),
      //   //     ),
      //   //   ),
      //   // ),

        // bottom: TabBar(
        //   tabs: [
        //     Tab(child: Text("laptop")),
        //     Tab(child: Text("laptop")),
        //     Tab(child: Text("laptop")),
        //   ],
        // ),
      // ),
      // drawer: Drawer(),
      // // endDrawer: Drawer(),