class AddressResponse {
  final int? results;
  final String? status;
  final List<AddressData>? data;

  AddressResponse({
    this.results,
    this.status,
    this.data,
  });

  factory AddressResponse.fromJson(Map<String, dynamic> json) {
    return AddressResponse(
      results: json['results'],
      status: json['status'],
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => AddressData.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'results': results,
    'status': status,
    'data': data?.map((e) => e.toJson()).toList(),
  };
}

class AddressData {
  final String? id;
  final String? name;
  final String? details;
  final String? phone;
  final String? city;

  AddressData({
    this.id,
    this.name,
    this.details,
    this.phone,
    this.city,
  });

  factory AddressData.fromJson(Map<String, dynamic> json) {
    return AddressData(
      id: json['_id'],
      name: json['name'],
      details: json['details'],
      phone: json['phone'],
      city: json['city'],
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'name': name,
    'details': details,
    'phone': phone,
    'city': city,
  };
}
