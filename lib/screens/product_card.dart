// import 'package:flutter/material.dart';
// import 'package:mavazi/model/cart.dart';
// import 'package:mavazi/model/product.dart';
// import 'package:provider/provider.dart'; // Added the missing Provider dependency import statement

// class ProductCard extends StatelessWidget {
//   final Product product;
//   const ProductCard({super.key, required this.product});

//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Card(
//       margin: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(10),
//         child: Row(
//           children: [
//             // Corrected: Nested the Image SizedBox inside the ClipRRect widget child property
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8), // Fixed typo: changed 'BorderRadius:' to lowercase 'borderRadius:'
//               child: SizedBox(
//                 width: 100,
//                 height: 100,
//                 child: Image.network(product.imageUrl, fit: BoxFit.cover), // Cleaned up layout width/height properties to fit the box
//               ),
//             ),
//             const SizedBox(width: 13),

//             // Wrapped column inside Expanded so long text layouts don't break your UI boundaries
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     product.name,
//                     style: const TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     product.description,
//                   ),
//                   // Corrected String Interpolation: Removed the extra whitespace space after the '$' symbol
//                   Text(' KES ${product.price}'),

//                   IconButton(
//                     onPressed: () {
//                       Provider.of< CartModel >(
//                         context,
//                         listen: false,
//                       ).addItem(product);
//                     },
//                     icon: const Icon(Icons.shopping_cart_outlined),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:mavazi/model/cart.dart';
import 'package:mavazi/model/product.dart';
import 'package:provider/provider.dart'; // Added the missing Provider dependency import statement

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Card(
      margin: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            // Corrected: Nested the Image SizedBox inside the ClipRRect widget child property
            ClipRRect(
              borderRadius: BorderRadius.circular(8), // Fixed typo: changed 'BorderRadius:' to lowercase 'borderRadius:'
              child: SizedBox(
                width: 100,
                height: 100,
                child: Image.network(product.imageUrl, fit: BoxFit.cover), // Cleaned up layout width/height properties to fit the box
              ),
            ),
            const SizedBox(width: 13),

            // Wrapped column inside Expanded so long text layouts don't break your UI boundaries
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    product.description,
                  ),
                  // Corrected String Interpolation: Removed the extra whitespace space after the '$' symbol
                  Text(' KES ${product.price}'),

                  IconButton(
                    onPressed: () {
                      Provider.of< CartModel >(
                        context,
                        listen: false,
                      ).addItem(product);
                    },
                    icon: const Icon(Icons.shopping_cart_outlined),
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
