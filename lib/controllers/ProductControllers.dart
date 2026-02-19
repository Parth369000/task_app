import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:test_customer/data/services/api_services.dart';
import 'package:test_customer/models/productModel.dart';

class Productcontrollers extends GetxController{

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getProduct();
  }

  bool isLoading = false;
  List<ProductModel> products = [];

  Future<void> getProduct() async{
    try{
      isLoading = true;
      final response = await http.get(
          Uri.parse(ApiServices.getProduct)
      );

      var jsonData =jsonDecode(response.body);
      if(response.statusCode == 200){

        products = (jsonData['products'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
        print("Response is ${products[0]}");
      }
    } catch(e){
      print("error is ${e}");
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> updateProduct() async {
    try{
      // isLoading = true;
      final response = await http.get(
          Uri.parse(ApiServices.getProduct)
      );

      var jsonData =jsonDecode(response.body);
      if(response.statusCode == 200){

        products = (jsonData['products'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
        print("Response is ${products[0]}");
      }
    } catch(e){
      print("error is ${e}");
    } finally {
      isLoading = false;
      update();
    }
  }

  refreshProducts() async {
    products.clear();
    await getProduct();
  }
}