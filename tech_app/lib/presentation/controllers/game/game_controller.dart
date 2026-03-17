import 'dart:math';
import 'package:get/get.dart';
import '../../../domain/entities/product.dart';

class GameController extends GetxController {
  var products = <Product>[].obs;
  var currentProduct = Rxn<Product>();
  
  var score = 0.obs;
  var attempts = 0.obs;
  var isGameOver = false.obs;
  var feedbackMessage = ''.obs;
  
  final Random _random = Random();
  late List<double> priceOptions;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as List<Product>?;
    if (args != null && args.isNotEmpty) {
      products.assignAll(args);
      _startNewRound();
    } else {
      feedbackMessage.value = 'Not enough data to play.';
      isGameOver.value = true;
    }
  }

  void _startNewRound() {
    if (attempts.value >= 10) {
      isGameOver.value = true;
      feedbackMessage.value = 'Game Over! You scored ${score.value}/10.';
      return;
    }

    feedbackMessage.value = '';
    final randomIndex = _random.nextInt(products.length);
    final product = products[randomIndex];
    currentProduct.value = product;

    _generatePriceOptions(product.price);
  }

  void _generatePriceOptions(double actualPrice) {
    Set<double> options = {actualPrice};
    while (options.length < 4) {
      // Generate realistic wrong prices within +/- 50%
      double variation = actualPrice * (_random.nextDouble() - 0.5);
      double wrongPrice = double.parse((actualPrice + variation).toStringAsFixed(2));
      if (wrongPrice > 0) {
        options.add(wrongPrice);
      }
    }
    priceOptions = options.toList()..shuffle();
    update(); // Notify the UI
  }

  void checkAnswer(double selectedPrice) {
    if (isGameOver.value) return;

    attempts.value++;
    if (selectedPrice == currentProduct.value?.price) {
      score.value++;
      feedbackMessage.value = 'Correct! 🎉';
    } else {
      feedbackMessage.value = 'Wrong! The actual price was \$${currentProduct.value?.price}';
    }
    
    Future.delayed(const Duration(seconds: 2), () {
      _startNewRound();
    });
  }
  
  void restartGame() {
    score.value = 0;
    attempts.value = 0;
    isGameOver.value = false;
    _startNewRound();
  }
}
