import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../providers/providers.dart';
import '../../utils/routes.dart';
import 'widgets/product_card.dart';
import 'widgets/product_card_skeleton.dart';
import 'widgets/state_view.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late final _store = context.read<ProductsProvider>();

  static const _loadMoreThreshold = 400.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _store.products.isEmpty) _store.load();
    });
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.extentAfter < _loadMoreThreshold && _store.loadMoreError == null) {
      _store.loadMore();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Consumer<ProductsProvider>(builder: (_, _, _) => _buildBody()),
    );
  }

  Widget _buildBody() {
    if (_store.isLoading && _store.products.isEmpty) {
      return const ProductGridSkeleton();
    }

    final error = _store.errorMessage;
    if (error != null) {
      return _RefreshableState(
        onRefresh: _store.refresh,
        child: StateView(
          icon: Icons.cloud_off_outlined,
          title: 'Could not load products',
          message: error,
          onAction: _store.load,
        ),
      );
    }

    if (_store.isEmpty) {
      return _RefreshableState(
        onRefresh: _store.refresh,
        child: const StateView(
          icon: Icons.inventory_2_outlined,
          title: 'No products yet',
          message: 'Pull down to check again.',
        ),
      );
    }

    final products = _store.products;
    return RefreshIndicator(
      onRefresh: _store.refresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
              sliver: SliverGrid.builder(
                gridDelegate: productGridDelegate(),
                // Two placeholder cards while the next page loads.
                itemCount: products.length + (_store.isLoadingMore ? 2 : 0),
                itemBuilder: (context, index) {
                  if (index >= products.length) return const ProductCardSkeleton();
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    onTap: () => Navigator.pushNamed(context, Routes.ecommerceProductDetail, arguments: product),
                  );
                },
              ),
            ),
            SliverToBoxAdapter(child: _buildFooter()),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    if (_store.loadMoreError != null) {
      return Column(
        children: [
          SizedBox(height: 12.h),
          Text(_store.loadMoreError!, textAlign: TextAlign.center),
          TextButton(onPressed: _store.loadMore, child: const Text('Retry')),
        ],
      );
    }
    if (!_store.hasMore) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Text(
          'You have seen all ${_store.total} products',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14.sp, color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      );
    }
    return SizedBox(height: 24.h);
  }
}

class _RefreshableState extends StatelessWidget {
  const _RefreshableState({required this.onRefresh, required this.child});

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
      ),
    );
  }
}
