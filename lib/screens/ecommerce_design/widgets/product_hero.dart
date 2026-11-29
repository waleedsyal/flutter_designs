import 'package:flutter/material.dart';

class ProductHero extends StatelessWidget {
  const ProductHero({super.key, required this.productId, required this.child});

  final int productId;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'product-$productId',
      // The flight is drawn above the route's Theme, so carry it along.
      flightShuttleBuilder: (_, _, _, _, toContext) =>
          Theme(data: Theme.of(toContext), child: (toContext.widget as Hero).child),
      child: child,
    );
  }
}
