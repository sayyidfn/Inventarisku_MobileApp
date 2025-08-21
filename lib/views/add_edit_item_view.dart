import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../models/item.dart';
import '../services/database_helper.dart';

class AddEditItemView extends StatefulWidget {
  final Item? item;
  const AddEditItemView({super.key, this.item});

  @override
  State<AddEditItemView> createState() => _AddEditItemViewState();
}

class _AddEditItemViewState extends State<AddEditItemView> {
  final _formKey = GlobalKey<FormState>();
  final _itemCodeController = TextEditingController();
  final _itemNameController = TextEditingController();
  final _itemBrandController = TextEditingController();
  final _quantityController = TextEditingController();
  final _entryDateController = TextEditingController();
  final _exitDateController = TextEditingController();
  final _itemStatusController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime? _selectedEntryDate;
  DateTime? _selectedExitDate;

  final dbHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      _itemCodeController.text = widget.item!.itemCode;
      _itemNameController.text = widget.item!.itemName;
      _itemBrandController.text = widget.item!.itemBrand ?? '';
      _quantityController.text = widget.item!.quantity.toString();
      _itemStatusController.text = widget.item!.itemStatus;
      _descriptionController.text = widget.item!.description ?? '';
      _selectedEntryDate = widget.item!.entryDate;
      _entryDateController.text = DateFormat(
        'yyyy-MM-dd',
      ).format(_selectedEntryDate!);
      if (widget.item!.exitDate != null) {
        _selectedExitDate = widget.item!.exitDate;
        _exitDateController.text = DateFormat(
          'yyyy-MM-dd',
        ).format(_selectedExitDate!);
      }
    }
  }

  void _saveItem() async {
    if (_formKey.currentState!.validate()) {
      try {
        final item = Item(
          id: widget.item?.id,
          itemCode: _itemCodeController.text,
          itemName: _itemNameController.text,
          itemBrand: _itemBrandController.text,
          quantity: int.parse(_quantityController.text),
          entryDate: _selectedEntryDate!,
          exitDate: _selectedExitDate,
          itemStatus: _itemStatusController.text,
          description: _descriptionController.text,
        );

        if (widget.item == null) {
          await dbHelper.insertItem(item);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Data barang berhasil disimpan')),
          );
        } else {
          await dbHelper.updateItem(item);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Data barang berhasil diupdate')),
          );
        }
        if (mounted) Navigator.pop(context, true);
      } on DatabaseValidationException catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: ${e.message}')));
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Terjadi kesalahan: $e')));
      }
    }
  }

  Future<void> _selectDateIn() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedEntryDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _selectedEntryDate = picked;
        _entryDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> _selectDateOut() async {
    if (_selectedEntryDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap pilih tanggal masuk terlebih dahulu.'),
        ),
      );
      return;
    }

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedExitDate ?? _selectedEntryDate!,
      firstDate: _selectedEntryDate!,
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _selectedExitDate = picked;
        _exitDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  @override
  void dispose() {
    _itemCodeController.dispose();
    _itemNameController.dispose();
    _itemBrandController.dispose();
    _quantityController.dispose();
    _entryDateController.dispose();
    _exitDateController.dispose();
    _itemStatusController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.item == null ? 'Input Data Barang' : 'Update Data Barang',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _itemCodeController,
              decoration: const InputDecoration(
                labelText: 'Kode Barang',
                prefixIcon: Icon(Icons.qr_code),
              ),
              validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _itemNameController,
              decoration: const InputDecoration(
                labelText: 'Nama Barang',
                prefixIcon: Icon(Icons.inventory_2),
              ),
              validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _itemBrandController,
              decoration: const InputDecoration(
                labelText: 'Merek Barang',
                prefixIcon: Icon(Icons.branding_watermark),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _quantityController,
              decoration: const InputDecoration(
                labelText: 'Jumlah',
                prefixIcon: Icon(Icons.format_list_numbered),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _entryDateController,
              decoration: const InputDecoration(
                labelText: 'Tanggal Masuk',
                prefixIcon: Icon(Icons.calendar_today),
              ),
              readOnly: true,
              onTap: _selectDateIn,
              validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _exitDateController,
              decoration: InputDecoration(
                labelText: 'Tanggal Keluar (Opsional)',
                prefixIcon: const Icon(Icons.calendar_today),
                suffixIcon: _exitDateController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _selectedExitDate = null;
                            _exitDateController.clear();
                          });
                        },
                      )
                    : null,
              ),
              readOnly: true,
              onTap: _selectDateOut,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _itemStatusController,
              decoration: const InputDecoration(
                labelText: 'Status Barang',
                prefixIcon: Icon(Icons.info),
              ),
              validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _saveItem,
              child: Text(
                widget.item == null ? 'SIMPAN BARANG' : 'UPDATE BARANG',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
