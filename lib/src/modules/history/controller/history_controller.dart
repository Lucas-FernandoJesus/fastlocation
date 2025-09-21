import '../../home/model/address_model.dart';
import '../../../shared/storage/app_storage.dart';

class HistoryController {
  List<Address> getHistory() {
    return AppStorage.getHistory();
  }
}
