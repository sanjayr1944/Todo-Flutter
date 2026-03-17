import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../controllers/game/game_controller.dart';

class GamePage extends GetView<GameController> {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guess the Price!'),
      ),
      body: SafeArea(
        child: GetBuilder<GameController>(
          builder: (ctrl) {
            if (ctrl.products.isEmpty) {
              return Center(child: Text(ctrl.feedbackMessage.value));
            }

            if (ctrl.isGameOver.value && ctrl.attempts.value > 0) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Game Over!',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'You scored ${ctrl.score.value} out of ${ctrl.attempts.value}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 32.h),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 15.h),
                      ),
                      onPressed: ctrl.restartGame,
                      child: const Text('Play Again'),
                    )
                  ],
                ),
              );
            }

            final product = ctrl.currentProduct.value;
            if (product == null) return const Center(child: CircularProgressIndicator());

            return SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Score: ${ctrl.score.value}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Attempt: ${ctrl.attempts.value + 1}/10',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: CachedNetworkImage(
                      imageUrl: product.thumbnail,
                      height: 250.h,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 250.h,
                        color: Colors.grey.shade200,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    product.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Which price is correct?',
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24.h),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16.w,
                      mainAxisSpacing: 16.h,
                      childAspectRatio: 2.5,
                    ),
                    itemCount: ctrl.priceOptions.length,
                    itemBuilder: (context, index) {
                      final optionPrice = ctrl.priceOptions[index];
                      return Obx(() => ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ctrl.feedbackMessage.value.isNotEmpty
                                  ? Colors.grey.shade300
                                  : Theme.of(context).primaryColor,
                            ),
                            onPressed: ctrl.feedbackMessage.value.isNotEmpty
                                ? null
                                : () => ctrl.checkAnswer(optionPrice),
                            child: Text(
                              '\$${optionPrice.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: ctrl.feedbackMessage.value.isNotEmpty
                                  ? Colors.grey.shade500
                                  : Colors.white,
                              ),
                            ),
                          ));
                    },
                  ),
                  SizedBox(height: 32.h),
                  Obx(() => ctrl.feedbackMessage.value.isNotEmpty
                      ? AnimatedOpacity(
                          opacity: 1.0,
                          duration: const Duration(milliseconds: 300),
                          child: Text(
                            ctrl.feedbackMessage.value,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: ctrl.feedbackMessage.value.contains('Correct')
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        )
                      : const SizedBox.shrink()),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
