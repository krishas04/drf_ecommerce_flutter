import 'package:drf_ecommerce_app/Services/api_service.dart';
import 'package:flutter/material.dart';

import 'Models/product_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DRF Ecommerce app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ProductsList(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProductsList extends StatefulWidget {
  const ProductsList({super.key});

  @override
  State<ProductsList> createState() => _ProductsListState();
}

class _ProductsListState extends State<ProductsList> {
  late Future<List<Product>> futureProducts;

  @override
  void initState(){
    super.initState();
    futureProducts= fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List of Products'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Product>>(
        future: futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator(); // Loading
          } else if (snapshot.hasError) {
            return Text("Error: ${snapshot.error}"); // Error
          } else if (snapshot.hasData) {
            final products=snapshot.data!;
            return ListView.separated(
                itemCount: products.length,
                separatorBuilder: (context,index)=>SizedBox(height: 10,),
                itemBuilder: (context,index){
                  final product=products[index];
                  return ListTile(
                    leading: Icon(Icons.shopping_bag_outlined),
                    title: Text(product.name),
                    subtitle: Text(product.price),
                    tileColor: Theme.of(context).colorScheme.surfaceContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50)
                    ),
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Scaffold()));
                    },
                  );
                }); // Success
          } else {
            return Text("No data");
          }
        },
      ),
    );
  }
}

