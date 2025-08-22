import 'package:flutter/material.dart';
import '../providers/truck_provider.dart';

class StatusFilter extends StatelessWidget {
  final String selectedStatus;
  final Function(String) onStatusChanged;
  final TruckProvider truckProvider;

  const StatusFilter({
    super.key,
    required this.selectedStatus,
    required this.onStatusChanged,
    required this.truckProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filter by Status',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('all', 'All', truckProvider.trucks.length),
                const SizedBox(width: 8),
                _buildFilterChip('active', 'Active', truckProvider.activeTrucks.length),
                const SizedBox(width: 8),
                _buildFilterChip('maintenance', 'Maintenance', truckProvider.maintenanceTrucks.length),
                const SizedBox(width: 8),
                _buildFilterChip('offline', 'Offline', truckProvider.offlineTrucks.length),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String status, String label, int count) {
    final isSelected = selectedStatus == status;
    
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          const SizedBox(width: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              count.toString(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.blue[600] : Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
      selected: isSelected,
      onSelected: (selected) {
        onStatusChanged(status);
      },
      backgroundColor: Colors.grey[100],
      selectedColor: Colors.blue[100],
      checkmarkColor: Colors.blue[600],
      labelStyle: TextStyle(
        color: isSelected ? Colors.blue[600] : Colors.grey[700],
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}
