class DeliveryDestination {
  final String address;
  final double latitude;
  final double longitude;

  DeliveryDestination({
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  // Factory constructor to create a DeliveryDestination from JSON data
  factory DeliveryDestination.fromJson(Map<String, dynamic> json) {
    return DeliveryDestination(
      address: (json["address"] ?? "").toString(),
      latitude: (json["latitude"] as num?)?.toDouble() ?? 0.0,
      longitude: (json["longitude"] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class DeliveryData {
  final String id;
  final String customerName;
  final String packageDetails;
  final DateTime deliveryDate;
  final DeliveryDestination destination;

  DeliveryData({
    required this.id,
    required this.customerName,
    required this.packageDetails,
    required this.deliveryDate,
    required this.destination,
  });

  // Factory constructor to create a DeliveryData object from JSON data
  factory DeliveryData.fromJson(Map<String, dynamic> json) {
    return DeliveryData(
      id: json["id"]?.toString() ?? "D001",
      customerName: (json["customerName"] ?? "").toString(),
      packageDetails: (json["packageDetails"] ?? "").toString(),
      deliveryDate: DateTime.now(), // API has no date → safe default
      destination: DeliveryDestination.fromJson(
        (json["destination"] ?? {}) as Map<String, dynamic>,
      ),
    );
  }
}
