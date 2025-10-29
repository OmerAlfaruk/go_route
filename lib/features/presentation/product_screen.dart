import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('Product Screen'),
            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: () {
                var extra=<String, dynamic>{
                  'age': 30,
                  'name': 'john doe',
                  'updateName': updateName,
                };
                context.push('/product/product-details',extra:extra );

              },
              child: Text('Go To product Details'),
            ),

          ],
        ),
      ),
    );
  }
  void updateName(String newName) {

    print('Name updated to: $newName');
  }
}
