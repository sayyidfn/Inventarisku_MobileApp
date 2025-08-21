import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/item.dart';

class ItemDetailView extends StatelessWidget {
  final Item item;
  const ItemDetailView({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Data Barang')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildDetailItem(Icons.qr_code, 'Kode Barang', item.itemCode),
            _buildDetailItem(Icons.inventory_2, 'Nama Barang', item.itemName),
            _buildDetailItem(
              Icons.branding_watermark,
              'Merek Barang',
              item.itemBrand ?? 'Tidak ada data',
            ),
            _buildDetailItem(
              Icons.format_list_numbered,
              'Jumlah',
              item.quantity.toString(),
            ),
            _buildDetailItem(
              Icons.calendar_today,
              'Tanggal Masuk',
              DateFormat('d MMMM yyyy', 'id_ID').format(item.entryDate),
            ),
            _buildDetailItem(
              Icons.calendar_today,
              'Tanggal Keluar',
              item.exitDate != null
                  ? DateFormat('d MMMM yyyy', 'id_ID').format(item.exitDate!)
                  : 'Belum keluar',
            ),
            _buildDetailItem(Icons.info, 'Status Barang', item.itemStatus),
            _buildDetailItem(
              Icons.description,
              'Deskripsi',
              item.description ?? 'Tidak ada data',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.indigo, size: 28),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
