import 'ProductResponse.dart';

class CartResponse {
  final String? status;
  final int? numOfCartItems;
  final String? cartId;
  final CartData? data;

  CartResponse({
    this.status,
    this.numOfCartItems,
    this.cartId,
    this.data,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      status: json['status']?.toString(),
      numOfCartItems: json['numOfCartItems'] is int
          ? json['numOfCartItems']
          : int.tryParse(json['numOfCartItems']?.toString() ?? '0'),
      cartId: json['cartId']?.toString(),
      data: json['data'] != null ? CartData.fromJson(json['data']) : null,
    );
  }
}

class CartData {
  final String? id;
  final String? cartOwner;
  final List<CartProduct> products;
  final double totalCartPrice;

  CartData({
    this.id,
    this.cartOwner,
    required this.products,
    required this.totalCartPrice,
  });

  factory CartData.fromJson(Map<String, dynamic> json) {
    return CartData(
      id: json['_id']?.toString(),
      cartOwner: json['cartOwner']?.toString(),
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => CartProduct.fromJson(e))
          .toList() ??
          [],
      totalCartPrice: (json['totalCartPrice'] ?? 0).toDouble(),
    );
  }
}

class CartProduct {
  final int count;
  final double price;
  final Product product;

  CartProduct({
    required this.count,
    required this.price,
    required this.product,
  });

  factory CartProduct.fromJson(Map<String, dynamic> json) {
    return CartProduct(
      count: json['count'] ?? 0,
      price: (json['price'] ?? 0).toDouble(),
      product: Product.fromJson(json['product'] ?? {}),
    );
  }
}
