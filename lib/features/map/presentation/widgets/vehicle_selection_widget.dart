import 'package:flutter/material.dart';

class VehicleSelectionWidget extends StatelessWidget {
  const VehicleSelectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Select a Vehicle',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildVehicleOption(context, 'Standard', '1-4 Seats', '\$10'),
          _buildVehicleOption(context, 'Premium', '1-4 Seats', '\$20'),
          _buildVehicleOption(context, 'SUV', '1-6 Seats', '\$30'),
        ],
      ),
    );
  }

  Widget _buildVehicleOption(
      BuildContext context, String title, String subtitle, String price) {
    return ListTile(
      leading: const Icon(Icons.directions_car),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Text(price),
      onTap: () {
        // TODO: Handle vehicle selection
        Navigator.pop(context);
      },
    );  
  }
}
