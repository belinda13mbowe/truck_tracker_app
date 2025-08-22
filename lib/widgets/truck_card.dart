import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/truck.dart';

class TruckCard extends StatelessWidget {
  final Truck truck;
  final VoidCallback onTap;

  const TruckCard({
    super.key,
    required this.truck,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with truck name and status
              Row(
                children: [
                  Expanded(
                    child: Text(
                      truck.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _buildStatusChip(truck.status),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // License plate
              Text(
                'License: ${truck.licensePlate}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Driver info
              Row(
                children: [
                  Icon(
                    Icons.person,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      truck.driverName,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Location and time info
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      truck.currentLocation ?? 'Location unavailable',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Bottom row with speed, fuel, and last updated
              Row(
                children: [
                  // Speed indicator
                  if (truck.speed != null) ...[
                    Icon(
                      Icons.speed,
                      size: 16,
                      color: Colors.blue[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${truck.speed!.toStringAsFixed(0)} km/h',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                  
                  // Fuel level indicator
                  if (truck.fuelLevel != null) ...[
                    Icon(
                      Icons.local_gas_station,
                      size: 16,
                      color: _getFuelColor(truck.fuelLevel!),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${truck.fuelLevel!.toStringAsFixed(0)}%',
                      style: TextStyle(
                        fontSize: 12,
                        color: _getFuelColor(truck.fuelLevel!),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                  
                  // Last updated time
                  Expanded(
                    child: Text(
                      'Updated: ${_formatLastUpdated(truck.lastUpdated)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color chipColor;
    Color textColor;
    String displayText;

    switch (status.toLowerCase()) {
      case 'active':
        chipColor = Colors.green[100]!;
        textColor = Colors.green[800]!;
        displayText = 'Active';
        break;
      case 'maintenance':
        chipColor = Colors.orange[100]!;
        textColor = Colors.orange[800]!;
        displayText = 'Maintenance';
        break;
      case 'offline':
        chipColor = Colors.red[100]!;
        textColor = Colors.red[800]!;
        displayText = 'Offline';
        break;
      default:
        chipColor = Colors.grey[100]!;
        textColor = Colors.grey[800]!;
        displayText = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: chipColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        displayText,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Color _getFuelColor(double fuelLevel) {
    if (fuelLevel > 50) return Colors.green[600]!;
    if (fuelLevel > 20) return Colors.orange[600]!;
    return Colors.red[600]!;
  }

  String _formatLastUpdated(DateTime lastUpdated) {
    final now = DateTime.now();
    final difference = now.difference(lastUpdated);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return DateFormat('MMM dd').format(lastUpdated);
    }
  }
}
