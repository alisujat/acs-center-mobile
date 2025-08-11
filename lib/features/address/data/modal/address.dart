class Address {
  final String addressId;
  final String userId;
  final String street;
  final String apartmentNo;
  final String locality;
  final String city;
  final String state;
  final String postalCode;
  final String nearestPoint;

  Address({
    required this.addressId,
    required this.userId,
    required this.street,
    required this.apartmentNo,
    required this.locality,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.nearestPoint,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() => {
        'addressId': addressId,
        'userId': userId,
        'street': street,
        'apartmentNo': apartmentNo,
        'locality': locality,
        'city': city,
        'state': state,
        'postalCode': postalCode,
        'nearestPoint': nearestPoint,
      };

  // Create from JSON
  factory Address.fromJson(Map<String, dynamic> json) => Address(
        addressId: json['addressId'],
        userId: json['userId'],
        street: json['street'],
        apartmentNo: json['apartmentNo'],
        locality: json['locality'],
        city: json['city'],
        state: json['state'],
        postalCode: json['postalCode'],
        nearestPoint: json['nearestPoint'],
      );
}
  