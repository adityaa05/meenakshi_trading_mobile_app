import '../../../shared/utility/base_notifier.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/banner_data.dart';

class BannerNotifier extends BaseNotifier {
  final ProductRepository _repository;

  List<BannerData> _banners = [];
  List<BannerData> get banners => _banners;

  bool _loading = false;
  bool get loading => _loading;

  BannerNotifier(this._repository) {
    fetchBanners();
  }

  Future<void> fetchBanners() async {
    _loading = true;
    notifyListeners();

    _banners = await _repository.getAllBanners();
    _loading = false;
    notifyListeners();
  }
}
