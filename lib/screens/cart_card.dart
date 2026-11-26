import 'package:flutter/material.dart';
import 'package:mavazi/model/cart_item.dart';

class CartCard extends StatelessWidget {

  final CartItem cartItem;
  final VoidCallback increment;
  final VoidCallback decrement;

  const CartCard({
    super.key,
    required this.cartItem,
    required this.increment,
    required this.decrement,
  });
  
  @override
  Widget build(BuildContext context) {
    final product = cartItem.product;
    // Calculate the running total price for this specific item group
    final itemTotal = product.price * cartItem.quantity;

    return Card(
      margin: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 100,
                height: 100,
                child: Image.network(product.imageUrl, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 13),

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
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  // Shows both unit price and the rolling overall cost
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('KES ${product.price} each', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                      Text('Total: KES $itemTotal', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        onPressed: decrement,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text(
                        '${cartItem.quantity}',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      IconButton(
                        onPressed: increment,
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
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

// return ListView.builder (
//   itemCount: cart.items.length
//   item builder:(context,index){
//var cartItem =cart.items[index];
//return CartCard (AboutDialogcartItem:cartItem)
//}
// )








// import 'package:flutter/material.dart';
// import 'package:mavazi/model/cart_item.dart';
// import 'package:provider/provider.dart';
// import 'package:mavazi/model/cart.dart';

// class CartCard extends StatelessWidget {

//   final CartItem cartItem;
//   final VoidCallback increment;
//   final VoidCallback decrement;

//   const CartCard({
//     super.key,
//     required this.cartItem,
//     required this.increment,
//     required this.decrement,
//   });
  
//   @override
//   Widget build(BuildContext context) {
//     // Extracted the product out from the cart item instance safely
//     final product = cartItem.product;

//     return Card(
//       margin: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(10),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: SizedBox(
//                 width: 100,
//                 height: 100,
//                 child: Image.network(product.imageUrl, fit: BoxFit.cover),
//               ),
//             ),
//             const SizedBox(width: 13),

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
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   Text(' KES ${product.price}'),

//                   // Replaced the standalone shopping cart icon with your step counter row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       IconButton(
//                         onPressed: decrement,
//                         icon: const Icon(Icons.remove_circle_outline),
//                       ),
//                       Text(
//                         '${cartItem.quantity}',
//                         style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                       ),
//                       IconButton(
//                         onPressed: increment,
//                         icon: const Icon(Icons.add_circle_outline),
//                       ),
//                     ],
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
































// import 'package:flutter/material.dart';
// import 'package:mavazi/model/cart_item.dart';

// class CarCard extends StatelessWidget{

//   final CartItem cartItem;
//   final Voidcallback increment;
//   final VoidCallback decrement;

//   const CartCard ({
//     super.key ,
//     required this.cartItem,
//     required this.increment,
//     required this.decrement,
//   });
  
//   @override
//   Widget build(BuildContext context){
//     throw UnimplementedError();
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:mavazi/model/cart_item.dart';

// class CartCard extends StatelessWidget { // 1. Fixed typo: changed 'CarCard' to 'CartCard'

//   final CartItem cartItem;
//   final VoidCallback increment; // 2. Fixed typo: changed lowercase 'Voidcallback' to capitalized 'VoidCallback'
//   final VoidCallback decrement;

//   const CartCard({ // 3. Cleaned up accidental space before parenthesis
//     super.key,
//     required this.cartItem,
//     required this.increment,
//     required this.decrement,
//   });
  
//   @override
//   Widget build(BuildContext context) {
//     throw UnimplementedError();
    
//   }
// }
