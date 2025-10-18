import 'dart:convert';
import 'package:e_commerce_flutter/API/AddressResponse.dart';
import 'package:e_commerce_flutter/API/subCategoryResponse.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'CategoryResponse.dart';
import 'ProductResponse.dart';
import 'ResponseSignUp.dart';
import 'WatchLiistResponse.dart';

class ApiService {
  static const String baseUrl = "https://ecommerce.routemisr.com/api/v1";


  static Future<String?> signUp(ResponseSignUp user) async {
    final url = Uri.parse("$baseUrl/auth/signup");
    try {
      final body = jsonEncode(user.toJson());
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        final token = responseData["token"];
        if (token != null) {
          await saveToken(token);
          return null; // signup successful
        } else {
          return "Signup successful but token not found";
        }
      } else {
        final responseData = jsonDecode(response.body);
        if (responseData["errors"] != null) {
          return responseData["errors"]["msg"];
        }
        return responseData["message"] ?? "Unknown error";
      }
    } catch (e) {
      return "Exception in signUp: $e";
    }
  }
  static Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse("$baseUrl/auth/signin");
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        final token = responseData["token"];
        if (token != null) {
          await saveToken(token);
          return null; // login successful
        } else {
          return "Login successful but token not found";
        }
      } else {
        final responseData = jsonDecode(response.body);
        if (responseData["errors"] != null) {
          return responseData["errors"]["msg"];
        }
        return responseData["message"] ?? "Login failed";
      }
    } catch (e) {
      return "Exception in signIn: $e";
    }
  }



  static Future<String?> forgetPassword(String email) async {
    final url = Uri.parse("$baseUrl/auth/forgotPasswords");
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email}),
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        final responseData = jsonDecode(response.body);
        return responseData["message"] ?? "Error while sending reset code";
      }
    } catch (e) {
      return "Exception in forgetPassword: $e";
    }
  }

  static Future<String?> verifyResetCode(String code) async {
    final url = Uri.parse("$baseUrl/auth/verifyResetCode");
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"resetCode": code}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["status"] == "Success") {
        return null; // Success
      }

      return data["message"] ?? "Invalid or expired code";
    } catch (e) {
      return "Exception in verifyResetCode: $e";
    }
  }


  static Future<String?> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final url = Uri.parse("$baseUrl/auth/resetPassword");
    try {
      final response = await http.put(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "newPassword": newPassword}),
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        final responseData = jsonDecode(response.body);
        return responseData["message"] ?? "Reset password failed";
      }
    } catch (e) {
      return "Exception in resetPassword: $e";
    }
  }

  static Future<List<Data>?> getCategories() async {
    final response = await http.get(Uri.parse("$baseUrl/categories"));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);


      final categoryResponse = CategoryResponse.fromJson(jsonData);
      return categoryResponse.data;
    } else {
      throw Exception("Failed to load categories");
    }

  }

  static Future<SubCategoryResponse> getSubCategories() async {
    final response = await http.get(
      Uri.parse("$baseUrl/subcategories"),
    );
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return SubCategoryResponse.fromJson(jsonData);
    } else {
      throw Exception("Failed to load subcategories");







  }}
  static Future<SubCategoryResponse> getSubCategoriesById(String categoryId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/categories/$categoryId/subcategories"),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return SubCategoryResponse.fromJson(jsonData);
    } else {
      throw Exception("Failed to load subcategories");
    }
  }

  static Future<ProductResponse> getProducts(String subCategoryId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/products?subcategory=$subCategoryId"),
    );



    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return ProductResponse.fromJson(jsonData);
    } else {
      throw Exception("Failed to load products: ${response.statusCode}");
    }
  }
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    print("Token saved: $token");
  }


  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }


  static Future<String> addToCard(String productId) async {
    final token = await getToken();
    print("Token before sending request: $token");

    if (token == null) {
      throw Exception("User not logged in — token missing");
    }

    final response = await http.post(
      Uri.parse("$baseUrl/cart"),
      headers: {
        'Content-Type': 'application/json',
        'token': token,
      },
      body: json.encode({
        "productId": productId,
      }),
    );



    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      return jsonData["message"] ?? "Added to cart successfully";
    } else {
      final Map<String, dynamic> errorData = json.decode(response.body);
      throw Exception(errorData["message"] ?? "Failed to add to cart");
    }
  }

  static Future<Map<String, dynamic>> getCart() async {
    final token = await getToken();
    if (token == null) throw Exception("User not logged in");

    final response = await http.get(
      Uri.parse("$baseUrl/cart"),
      headers: {
        'Content-Type': 'application/json',
        'token': token,
      },
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      return jsonData;
    } else if (response.statusCode == 401) {
      throw Exception("Unauthorized: Please login again");
    } else {
      throw Exception("Failed to fetch cart: ${response.statusCode}");
    }
  }




  static Future<WishlistResponse> addToWatchList(String productId) async {
    final token = await getToken();
    if (token == null) throw Exception("User not logged in");

    final response = await http.post(
      Uri.parse("$baseUrl/wishlist"),
      headers: {
        'Content-Type': 'application/json',
        'token': token,
      },
      body: json.encode({"productId": productId}),
    );

    print("Status Code: ${response.statusCode}");
    print("Raw Response Body: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      try {
        final decoded = json.decode(response.body);
        if (decoded is Map<String, dynamic>) {
          print("Decoded JSON Map Successfully");
          return WishlistResponse.fromJson(decoded);
        } else {
          throw Exception("Unexpected JSON format: ${decoded.runtimeType}");
        }
      } catch (e) {
        throw Exception("JSON parsing error: $e");
      }
    } else {
      throw Exception("Failed to add to watchlist: ${response.statusCode}");
    }
  }
  static Future<ProductResponse> getAllWatchList() async {
    final token = await getToken();
    if (token == null) throw Exception("User not logged in");

    final response = await http.get(
      Uri.parse("$baseUrl/wishlist"),
      headers: {
        'Content-Type': 'application/json',
        'token': token,
      },
    );

    print("Status Code: ${response.statusCode}");
    print("Watchlist Response: ${response.body}");

    if (response.statusCode == 200) {
      try {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        if (jsonData.containsKey("data")) {
          return ProductResponse.fromJson(jsonData);
        } else {
          throw Exception("Invalid response structure");
        }
      } catch (e) {
        throw Exception("Failed to parse Watchlist JSON: $e");
      }
    } else {
      throw Exception("Failed to fetch watchlist: ${response.statusCode}");
    }
  }

  static Future<void> removeFromWatchList(String productId) async {
    final token = await getToken();
    if (token == null) throw Exception("User not logged in");
    final response = await http.delete(
      Uri.parse("$baseUrl/wishlist/$productId"),
      headers: {
        'Content-Type': 'application/json',
        'token': token,
        },
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("Product removed from watchlist successfully");
    } else {
      print("Failed to remove product from watchlist: ${response.statusCode}");
      print("Response Body: ${response.body}");
      throw Exception("Failed to remove product from watchlist: ${response.statusCode}");

    }

  }
  static Future<AddressResponse> addAddress({
    required String name,
    required String details,
    required String phone,
    required String city,
    required String token,
  }) async {
    final url = Uri.parse('$baseUrl/addresses');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'token': token,
        },
        body: jsonEncode({
          "name": name,
          "details": details,
          "phone": phone,
          "city": city,
        }),
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return AddressResponse.fromJson(jsonData);
      } else {
        throw Exception('Failed to add address: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error while adding address: $e');
    }
  }




}
