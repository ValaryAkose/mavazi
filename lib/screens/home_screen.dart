// import 'package:flutter/material.dart';
// import 'package:mavazi/model/product.dart';
// import 'package:mavazi/screens/product_card.dart';

// // import 'package:mavazi/screens/signup_screen.dart';
// // import 'package:mavazi/screens/login_screen.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override 
//   State<HomeScreen> createState() {
//     return 
//     _HomeScreenState();
//   }
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int _selectedIndex = 0; // Fixed typo: _selectdIndex -> _selectedIndex

//   final List<Widget> _tabs = const [
//     _HomeTab(), 
//     _OrderTab(),
//     _CartTab(), 
//     _ProfileTab(),
//   ];
  
//   final List<String> _titles = const ['Home', 'Order','Cart', 'Profile'];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(_titles[_selectedIndex]), 
//       ),
//       body: IndexedStack(
//         index: _selectedIndex,
//         children: _tabs,
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             activeIcon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_bag_outlined),
//             activeIcon: Icon(Icons.shopping_bag),
//             label: 'Order',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart_outlined),
//             activeIcon: Icon(Icons.shopping_cart),
//             label: 'Cart',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline),
//             activeIcon: Icon(Icons.person), 
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }

// // Converted to StatelessWidget since these tabs don't hold internal mutable state yet
// class _HomeTab extends StatelessWidget {
//   const _HomeTab({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return  ListView.builder(
//       itemCount: dummyProducts.length,
//       itemBuilder :(context,index){
//         var product =dummyProducts[index];
//         return ProductCard(product:product);
//       },
//     );
  
//   }
// }

// class _OrderTab extends StatelessWidget {
//   const _OrderTab({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(child: Text("Order"));
//   }
// }

// class _CartTab extends StatelessWidget {
//   const _CartTab({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(child: Text("Cart"));
//   }
// }

// class _ProfileTab extends StatelessWidget {
//   const _ProfileTab({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(child: Text("Profile")); // Capitalized 'Profile' for UI consistency
//   }
// }












// import 'package:flutter/material.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override 
//   State<HomeScreen> createState() {
//     return _HomeScreenState();
//   }
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int _selectdIndex = 0;
//   String _tabTitle = "Home";

//   final List<Widget> _tabs = [const _HomeTab(), const _CartTab(), const _ProfileTab()];
//   final List<String> _titles = ['Home', 'Cart', 'Profile'];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(_tabTitle),
//       ),
//       body: IndexedStack(
//         index: _selectdIndex,
//         children: _tabs,
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectdIndex,
//         onTap: (index) {
//           setState(() {
//             _selectdIndex = index;
//             _tabTitle = _titles[index];
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             activeIcon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart_outlined),
//             activeIcon: Icon(Icons.shopping_cart),
//             label: 'Cart',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline),
//             activeIcon: Icon(Icons.person_2),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _HomeTab extends StatefulWidget {
//   const _HomeTab({super.key});

//   @override
//   State<_HomeTab> createState() => _HomeTabState();
// }

// class _HomeTabState extends State<_HomeTab> {
//   final List<Map<String, String>> _products = [
//     {'name': 'Classic Jacket', 'price': '\$45.00', 'img': 'assets/classicjacket.jpg'},
//     {'name': 'Casual T-Shirt', 'price': '\$20.00', 'img': 'assets/t-shirt.jpg'},
//     {'name': 'Denim Jeans', 'price': '\$35.00', 'img': 'assets/denimjeans.png'},
//     {'name': 'Sport Shoes', 'price': '\$60.00', 'img': 'assets/sportshoes.jpeg'},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: GridView.builder(
//         itemCount: _products.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 12,
//           mainAxisSpacing: 12,
//           childAspectRatio: 0.75,
//         ),
//         itemBuilder: (context, index) {
//           final item = _products[index];
//           return Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: Container(
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       color: Colors.grey[200],
//                       borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                     ),
//                     child: const Center(
//                       child: Icon(
//                         Icons.shopping_bag_outlined,
//                         size: 50,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         item['name']!,
//                         style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       const SizedBox(height: 4),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             item['price']!,
//                             style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
//                           ),
//                           IconButton(
//                             padding: EdgeInsets.zero,
//                             constraints: const BoxConstraints(),
//                             icon: const Icon(Icons.add_shopping_cart, size: 20),
//                             onPressed: () {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(content: Text('${item['name']} added to cart!')),
//                               );
//                             },
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class _CartTab extends StatefulWidget {
//   const _CartTab({super.key});

//   @override
//   State<_CartTab> createState() => _CartTabState();
// }

// class _CartTabState extends State<_CartTab> {
//   @override
//   Widget build(BuildContext context) {
//     return const Center(child: Text("Cart"));
//   }
// }

// class _ProfileTab extends StatefulWidget {
//   const _ProfileTab({super.key});

//   @override
//   State<_ProfileTab> createState() => _ProfileTabState();
// }

// class _ProfileTabState extends State<_ProfileTab> {
//   @override
//   Widget build(BuildContext context) {
//     return const Center(child: Text("profile"));
//   }
// }


import 'package:flutter/material.dart';
import 'package:mavazi/model/cart.dart';
import 'package:mavazi/model/product.dart';
import 'package:mavazi/screens/product_card.dart';

// import 'package:mavazi/screens/signup_screen.dart';
// import 'package:mavazi/screens/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override 
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // Fixed typo: _selectdIndex -> _selectedIndex

  // 1. Updated Tab Widget arrangement order
  final List<Widget> _tabs = const [
    _HomeTab(), 
    _CartTab(), 
    _OrderTab(),
    _ProfileTab(),
  ];
  
  // 2. Updated Title Text arrangement order
  final List<String> _titles = const ['Home', 'Cart', 'Order', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]), 
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed, 
        selectedItemColor: const Color.fromARGB(255, 50, 0, 6), 
        unselectedItemColor: const Color.fromARGB(255, 123, 0, 0),
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Order',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person), 
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Converted to StatelessWidget since these tabs don't hold internal mutable state yet
class _HomeTab extends StatelessWidget {
  const _HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
      itemCount: dummyProducts.length,
      itemBuilder :(context,index){
        var product =dummyProducts[index];
        return ProductCard(product:product);
      },
    );
  
  }
}

class _CartTab extends StatelessWidget {
  const _CartTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartModel>(
      builder: (context, cart, child) {
        if (cart.items.isEmpty) { // Corrected field property name if your model uses 'items' instead of 'item'
          return const Center(child: Text("Your cart is empty"));
        }
        return ListView.builder(
          itemCount: cart.items.length,
          itemBuilder: (context, index) {
            var product = cart.items[index];
            return ProductCard(product: product); // Renders your existing card layout here
          },
        );
      },
    );
  }
}

class _OrderTab extends StatelessWidget {
  const _OrderTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Order"));
  }
}


class _ProfileTab extends StatelessWidget {
  const _ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Profile")); // Capitalized 'Profile' for UI consistency
  }
}
