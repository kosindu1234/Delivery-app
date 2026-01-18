class DeliveryDestination {
  final String address;
  final double latitude;
  final double longitude;

  const DeliveryDestination({
    required this.address,
    required this.latitude,
    required this.longitude,
  });
}

class DeliveryData {
  final String id;
  final String customerName;
  final String packageDetails;
  final DateTime deliveryDate;
  final DeliveryDestination destination;

  const DeliveryData({
    required this.id,
    required this.customerName,
    required this.packageDetails,
    required this.deliveryDate,
    required this.destination,
  });
}
