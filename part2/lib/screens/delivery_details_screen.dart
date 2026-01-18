import 'package:flutter/material.dart';
import '../models/delivery.dart';
import '../screens/delivery_map_screen.dart';

class DeliveryDetailsScreen extends StatelessWidget {
  final DeliveryData data;
  const DeliveryDetailsScreen({super.key, required this.data});

  String _formatDate(DateTime d) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    return "${d.day} ${months[d.month - 1]} ${d.year}";
  }

  @override
  Widget build(BuildContext context) {
    final dest = data.destination;

    return Scaffold(
      appBar: AppBar(title: Text("Delivery ${data.id}")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.customerName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text("Delivery Date: ${_formatDate(data.deliveryDate)}"),
                  const SizedBox(height: 10),
                  const Text(
                    "Package",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(data.packageDetails),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Destination",
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(dest.address),
                  const SizedBox(height: 6),
                  Text("Lat: ${dest.latitude}"),
                  Text("Lng: ${dest.longitude}"),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DeliveryMapScreen(data: data),
                ),
              );
            },
            icon: const Icon(Icons.map),
            label: const Text("Open Map"),
          ),
        ],
      ),
    );
  }
}
