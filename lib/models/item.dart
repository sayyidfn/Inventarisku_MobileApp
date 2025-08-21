class Item {
  final int? id;
  final String itemCode;
  final String itemName;
  final String? itemBrand;
  final int quantity;
  final DateTime entryDate;
  final DateTime? exitDate;
  final String itemStatus;
  final String? description;

  Item({
    this.id,
    required this.itemCode,
    required this.itemName,
    this.itemBrand,
    required this.quantity,
    required this.entryDate,
    this.exitDate,
    required this.itemStatus,
    this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'itemCode': itemCode,
      'itemName': itemName,
      'itemBrand': itemBrand,
      'quantity': quantity,
      'entryDate': entryDate.millisecondsSinceEpoch,
      'exitDate': exitDate?.millisecondsSinceEpoch,
      'itemStatus': itemStatus,
      'description': description,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    int? safeParseInt(dynamic value) {
      if (value == null) return null;
      return int.tryParse(value.toString());
    }

    if (map['itemCode'] == null ||
        map['itemName'] == null ||
        map['entryDate'] == null ||
        map['itemStatus'] == null) {
      throw const FormatException('Data dari database tidak lengkap');
    }

    return Item(
      id: map['id'],
      itemCode: map['itemCode'],
      itemName: map['itemName'],
      itemBrand: map['itemBrand'],
      quantity: safeParseInt(map['quantity']) ?? 0,
      entryDate: DateTime.fromMillisecondsSinceEpoch(map['entryDate']),
      exitDate: map['exitDate'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['exitDate'])
          : null,
      itemStatus: map['itemStatus'],
      description: map['description'],
    );
  }
}
