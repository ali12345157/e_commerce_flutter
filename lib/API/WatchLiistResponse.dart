class WishlistResponse {
  final String status;
  final String message;
  final List<String> data;

  WishlistResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory WishlistResponse.fromJson(Map<String, dynamic> json) {
    return WishlistResponse(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: List<String>.from(json['data'] ?? []),
    );
  }
}
