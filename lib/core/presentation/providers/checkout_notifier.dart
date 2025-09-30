import '../../../services/secure_storage_service.dart';
import '../../../shared/utility/base_notifier.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/retailer_address_data.dart';
import '../models/retailer_data.dart';

class CheckoutNotifier extends BaseNotifier {
  final ProductRepository _repo;

  CheckoutNotifier(this._repo) {
    if (secureStorage.getUserType() == "salesperson") {
      loadRetailers();
    }
  }

  List<RetailerData> retailers = [];
  List<RetailerAddressData> addresses = [];

  RetailerData? selectedRetailer;
  RetailerAddressData? selectedAddress;

  bool isLoadingRetailers = false;
  bool isLoadingAddresses = false;

  Future<void> loadRetailers() async {
    isLoadingRetailers = true;
    notifyListeners();
    retailers = await _repo.getRetailerList();
    isLoadingRetailers = false;
    notifyListeners();
  }

  Future<void> loadAddresses(int retailerId) async {
    isLoadingAddresses = true;
    notifyListeners();
    addresses = await _repo.getRetailerAddress(retailerId: retailerId);
    isLoadingAddresses = false;
    notifyListeners();
  }

  void selectRetailer(RetailerData retailer) {
    selectedRetailer = retailer;
    selectedAddress = null;
    addresses = [];
    loadAddresses(retailer.clientId!);
  }

  void selectAddress(RetailerAddressData address) {
    selectedAddress = address;
    notifyListeners();
  }
}
