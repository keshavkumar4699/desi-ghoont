import 'package:flutter/material.dart';

class InventoryItem {
  final String id;
  final String name;
  final String icon;
  double quantity;
  final String unit;
  final double criticalThreshold;
  final Color baseColor;

  InventoryItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.quantity,
    required this.unit,
    required this.criticalThreshold,
    required this.baseColor,
  });

  bool get isCritical => quantity <= criticalThreshold;
}

class MenuItem {
  final String id;
  final String name;
  final double price;
  final Color cardColor;

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.cardColor,
  });
}

class Transaction {
  final String id;
  final MenuItem item;
  final bool isOnline;
  final DateTime time;

  Transaction({
    required this.id,
    required this.item,
    required this.isOnline,
    required this.time,
  });
}

class AppState extends ChangeNotifier {
  List<InventoryItem> inventory = [
    InventoryItem(id: '1', name: 'Doodh', icon: 'water_drop', quantity: 1, unit: 'litre', criticalThreshold: 2, baseColor: const Color(0xFFFFD1A9)),
    InventoryItem(id: '2', name: 'Aam', icon: 'nutrition', quantity: 2, unit: 'kg', criticalThreshold: 3, baseColor: const Color(0xFFFFD1A9)),
    InventoryItem(id: '3', name: 'Dahi', icon: 'icecream', quantity: 10, unit: 'kg', criticalThreshold: 5, baseColor: const Color(0xFFA8D0FD)),
    InventoryItem(id: '4', name: 'Kela', icon: 'restaurant', quantity: 12, unit: 'units', criticalThreshold: 5, baseColor: const Color(0xFFA8D0FD)),
    InventoryItem(id: '5', name: 'Kitkat', icon: 'bakery_dining', quantity: 12, unit: 'units', criticalThreshold: 5, baseColor: const Color(0xFFA8D0FD)),
    InventoryItem(id: '6', name: 'Mosambi', icon: 'eco', quantity: 15, unit: 'kg', criticalThreshold: 5, baseColor: const Color(0xFFA8D0FD)),
  ];

  List<MenuItem> menuItems = [
    MenuItem(id: '1', name: 'Ganna', price: 20, cardColor: const Color(0xFFCBE2FF)),
    MenuItem(id: '2', name: 'Shikanji', price: 20, cardColor: const Color(0xFFB9E88F)),
    MenuItem(id: '3', name: 'Aam Panna', price: 20, cardColor: const Color(0xFFFFD1A9)),
    MenuItem(id: '4', name: 'Herbal', price: 20, cardColor: const Color(0xFFCBE2FF)),
    MenuItem(id: '5', name: 'Sattu', price: 20, cardColor: const Color(0xFFE7E2DB)),
    MenuItem(id: '6', name: 'Banana Shake', price: 40, cardColor: const Color(0xFFCBE2FF)),
    MenuItem(id: '7', name: 'Mango Shake', price: 40, cardColor: const Color(0xFFFFD1A9)),
    MenuItem(id: '8', name: 'Oreo Shake', price: 50, cardColor: const Color(0xFFB9E88F)),
  ];

  List<Transaction> recentTransactions = [
    Transaction(id: 't1', item: MenuItem(id: '7', name: 'Mango Shake (L)', price: 80, cardColor: const Color(0xFFFFD1A9)), isOnline: true, time: DateTime.now().subtract(const Duration(minutes: 5))),
    Transaction(id: 't2', item: MenuItem(id: 'x', name: 'Masala Soda x 2', price: 120, cardColor: const Color(0xFFFFD1A9)), isOnline: false, time: DateTime.now().subtract(const Duration(minutes: 30))),
  ];

  Transaction? get mostRecentSale => recentTransactions.isNotEmpty ? recentTransactions.first : null;

  double get todayOnlineKamai {
    return recentTransactions.where((t) => t.isOnline).fold(0, (sum, item) => sum + item.item.price) + 4170; // Base + actuals
  }

  double get todayOfflineKamai {
    return recentTransactions.where((t) => !t.isOnline).fold(0, (sum, item) => sum + item.item.price) + 2720; // Base + actuals
  }

  double get monthlyKamai {
    return todayOnlineKamai + todayOfflineKamai + 135470; // Base month
  }

  void addInventory(String itemId, double amount) {
    var item = inventory.firstWhere((i) => i.id == itemId);
    item.quantity += amount;
    notifyListeners();
  }

  void recordSale(MenuItem item, bool isOnline) {
    recentTransactions.insert(0, Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      item: item,
      isOnline: isOnline,
      time: DateTime.now(),
    ));
    notifyListeners();
  }
}
