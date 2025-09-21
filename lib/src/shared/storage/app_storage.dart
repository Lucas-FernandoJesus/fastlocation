import 'package:hive_flutter/hive_flutter.dart';
import '../../modules/home/model/address_model.dart';

class AppStorage {
  static late Box<Address> _historyBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(AddressAdapter());

    _historyBox = await Hive.openBox<Address>('history');
  }

  static Future<void> addHistory(Address address) async {
    await _historyBox.add(address);
  }

  static List<Address> getHistory() {
    return _historyBox.values.toList();
  }
}