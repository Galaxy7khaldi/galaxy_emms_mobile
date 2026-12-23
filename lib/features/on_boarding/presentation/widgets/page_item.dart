import 'package:flutter/material.dart';
import 'package:galaxy_emms_mobile/features/on_boarding/presentation/models/page_item_model.dart';

class PageItem extends StatelessWidget {
  const new({
    super.key,
    required this.pageItem,
  });

  final PageItemModel pageItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          pageItem.image,
          width: 200,
          height: 200,
        ),
        SizedBox(height: 20),
        Text(
          pageItem.title(context),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        SizedBox(height: 10),
        Text(
          pageItem.subtitle(context),
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
