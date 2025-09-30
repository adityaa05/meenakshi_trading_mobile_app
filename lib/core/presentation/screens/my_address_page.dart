import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';
import 'package:meenakshitrading/shared/widgets/empty_view.dart';

import '../../../shared/utility/common_dialogs.dart';
import '../../domain/providers/product_providers.dart';

class MyAddressPage extends ConsumerWidget {
  const MyAddressPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: "My Addresses",
            onBackPressed: () => GoRouter.of(context).pop(),
            actionsList: [
              TextButton(
                onPressed: () {
                  GoRouter.of(context).pushNamed(RoutesConstant.addAddress);
                },
                child: Text("Add New +"),
              ),
            ],
          ),
          Expanded(
            child: Consumer(
              builder: (context, ref, _) {
                final notifier = ref.watch(myAddressProvider);
                if (notifier.isLoadingAddresses) {
                  return const Center(child: CircularProgressIndicator());
                }
                final addresses = notifier.addresses;
                if (addresses.isEmpty) {
                  return const EmptyView(
                    message: "Looks like you haven’t added any addresses.",
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: addresses.length,
                  itemBuilder: (context, index) {
                    final addr = addresses[index];
                    return Dismissible(
                      key: ValueKey(index),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.red,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      confirmDismiss: (direction) async {
                        final confirm =
                            await CommonDialogs.showConfirmationDialog(
                              context,
                              title: "Delete Address",
                              content:
                                  "Are you sure you want to delete this address?",
                              confirmText: "Delete",
                              cancelText: "Cancel",
                              confirmBtnColor: Colors.red,
                            );
                        if (confirm == true) {
                          if (context.mounted) {
                            ref
                                .read(myAddressProvider)
                                .deleteAddress(context, addr.addressId);
                          }
                        }
                        return false;
                      },
                      child: CustomContainer(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              addr.fullName,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.email,
                                  size: 16,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  addr.email ?? "",
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.phone,
                                  size: 16,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  addr.contactNumber ?? "",
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  size: 18,
                                  color: Colors.red,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "${addr.address}, ${addr.state}, ${addr.country}",
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
