import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_customer/controllers/ProductControllers.dart';

class Productlistscreen extends StatelessWidget {
  const Productlistscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(
          "Product List Screen",
        ),
      ),
      body: GetBuilder<Productcontrollers>(builder: (logic) {

        if(logic.isLoading){
          return Center(child: CircularProgressIndicator(),);
        }

        if(logic.products.isEmpty){
          return Center(
            child: Text("No Product Found"),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
             logic.refreshProducts();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Refreshed"),)
            );
          },
          child: ListView.builder(
              itemCount: logic.products.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
          
                final p = logic.products[index];
          
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow:[
                        BoxShadow(
                          color:Colors.black.withOpacity(0.1),
                          blurRadius: 2,
                          spreadRadius: 2,
                          offset: Offset(0, 2)
                        )
                      ]
                    ),
                    padding: EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Container(
                          height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: BoxBorder.all(
                                color: Colors.blueGrey.withValues(alpha: .3),
                                width: 1
                              ),
                              image: DecorationImage(image: NetworkImage(p.image)),
                            ),
                            ),
                        Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              spacing: 5,
                              children: [
                                Text(p.title),
                                Text(p.price.toString()),
                              ],
                            ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 10,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                // color: Colors.white
                              ),
                              child: Icon(Icons.edit,color: Colors.black54,),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                // color: Colors.white
                              ),
                              child: Icon(Icons.delete,color: Colors.black54,),
                            ),
          
                          ],
                        )
                      ],
                    ),
                  ),
                );
              }
          ),
        );
      }),
    );
  }
}

