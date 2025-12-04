import 'package:dio/dio.dart';

Future<void> details() async {
  try {
    final response = await Dio().post(
      "https://dummyjson.com/products/add",
      data: {"title": "product", "price": 19000},
    );
    print(response.data);
  } catch (e) {
    print("error $e");
  }
}
