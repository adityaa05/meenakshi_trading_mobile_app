import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/services/secure_storage_service.dart';
import 'package:meenakshitrading/shared/utility/ui_utils.dart';

import '../../../shared/utility/base_notifier.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/retailer_address_data.dart';

class RetailerAddressNotifier extends BaseNotifier {
  final ProductRepository _repo;

  RetailerAddressNotifier(this._repo) {
    loadAddresses();
  }

  List<RetailerAddressData> addresses = [];

  bool isLoadingAddresses = false;

  Future<void> loadAddresses() async {
    isLoadingAddresses = true;
    notifyListeners();
    addresses = await _repo.getRetailerAddress(
      retailerId: secureStorage.getRetailerId(),
    );
    isLoadingAddresses = false;
    notifyListeners();
  }

  addAddress(BuildContext context, {payload, int? retailerId}) async {
    showLoaderDialog(context, "Adding...");
    final result = await _repo.addRetailerAddress(
      retailerId: retailerId,
      payload: payload,
    );
    if (context.mounted) {
      GoRouter.of(context).pop();
    }
    if (result) {
      loadAddresses();
    }
    return result;
  }

  deleteAddress(BuildContext context, addressId) async {
    showLoaderDialog(context, "Deleting...");
    final result = await _repo.deleteAddress(addressId: addressId);
    if (context.mounted) {
      GoRouter.of(context).pop();
    }
    if (result) {
      loadAddresses();
    }
    return result;
  }
}
