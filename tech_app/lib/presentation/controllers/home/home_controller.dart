import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../domain/entities/product.dart';
import '../../../domain/usecases/get_products_usecase.dart';
import '../../../core/routes/app_routes.dart';

class HomeController extends GetxController {
  final GetProductsUseCase _getProductsUseCase;
  
  HomeController(this._getProductsUseCase);

  var userName = ''.obs;
  var products = <Product>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserName();
    fetchProducts();
  }

  void _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    userName.value = prefs.getString('userName') ?? 'User';
  }

  void fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final result = await _getProductsUseCase.execute(limit: 30, skip: 0);
      products.assignAll(result);
      
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    await prefs.remove('userName');
    
    // In a real app, also sign out from Firebase
    // await FirebaseAuth.instance.signOut();
    
    Get.offAllNamed(AppRoutes.login);
  }

  void goToGame() {
    Get.toNamed(AppRoutes.game, arguments: products.toList());
  }
}
