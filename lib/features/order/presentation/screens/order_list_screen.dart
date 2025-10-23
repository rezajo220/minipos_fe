import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/order_controller.dart';

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({super.key});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late final OrderController _controller;
  late AnimationController _fadeController;
  late Animation<double> _fadeInAnimation;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<OrderController>();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeInAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOut),
    );

    if (_controller.orders.isEmpty) {
      _controller.fetchActiveOrders().then((_) {
        _fadeController.forward();
      });
    } else {
      _fadeController.forward();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _refreshOrders() async {
    // Reset animation
    await _fadeController.reverse();
    await _controller.fetchActiveOrders();
    // Scroll to top
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    await _fadeController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Orders'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (_controller.isLoading && _controller.orders.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: _refreshOrders,
          backgroundColor: Colors.blue,
          color: Colors.white,
          child: FadeTransition(
            opacity: _fadeInAnimation,
            child: _controller.orders.isEmpty
                ? const Center(child: Text('No active orders'))
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: _controller.orders.length,
                    itemBuilder: (context, index) {
                      final order = _controller.orders[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Order #${order.id}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text('Status: ${order.status}'),
                              Text('Created: ${order.createdAt.toString().split(' ')[0]}'),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                children: order.items.map((item) {
                                  return Chip(
                                    label: Text('${item.menuName} x${item.quantity}'),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 16),
                              if (order.status == 'pending')
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      _controller.markAsCompleted(order.id);
                                    },
                                    icon: const Icon(Icons.check_circle, size: 18),
                                    label: const Text('Mark as Done'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.shade600,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        );
      }),
    );
  }
}