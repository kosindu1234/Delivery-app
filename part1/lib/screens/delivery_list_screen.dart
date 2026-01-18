import 'package:flutter/material.dart';
import '../models/delivery.dart';
import 'delivery_details_screen.dart';

class DeliveryListScreen extends StatelessWidget {
  const DeliveryListScreen({super.key});

  List<DeliveryData> _demoDeliveries() {
    return [
      DeliveryData(
        id: "D001",
        customerName: "John Doe",
        packageDetails: "Small box - documents",
        deliveryDate: DateTime(2026, 1, 18),
        destination: DeliveryDestination(
          address: "Colombo Fort",
          latitude: 6.9344,
          longitude: 79.8428,
        ),
      ),
      DeliveryData(
        id: "D002",
        customerName: "Amaya Silva",
        packageDetails: "Medium package - clothes",
        deliveryDate: DateTime(2026, 1, 20),
        destination: DeliveryDestination(
          address: "Kandy City Center",
          latitude: 7.2906,
          longitude: 80.6337,
        ),
      ),
      DeliveryData(
        id: "D003",
        customerName: "Nimal Perera",
        packageDetails: "Large box - electronics",
        deliveryDate: DateTime(2026, 1, 22),
        destination: DeliveryDestination(
          address: "Galle Fort",
          latitude: 6.0300,
          longitude: 80.2167,
        ),
      ),
    ];
  }

  String _formatDate(DateTime d) {
    // simple format without intl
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
    final deliveries = _demoDeliveries();

    return Scaffold(
      appBar: AppBar(title: const Text("Deliveries")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: deliveries.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final d = deliveries[i];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(d.id.replaceAll("D", ""))),
              title: Text("${d.customerName} • ${d.id}"),
              subtitle: Text(
                "${_formatDate(d.deliveryDate)}\n${d.destination.address}",
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DeliveryDetailsScreen(data: d),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
