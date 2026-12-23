import 'package:flutter/material.dart';
import 'package:galaxy_emms_mobile/core/utils/constants/assets.dart';
import 'package:galaxy_emms_mobile/generated/l10n.dart';

class PageItemModel {
  final String image;
  final String Function(BuildContext context) title;
  final String Function(BuildContext context) subtitle;

  PageItemModel({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

List<PageItemModel> get pageItems => [
  PageItemModel(
    image: Assets.assetsImagesOnBoardingImage1,
    title: (context) => S.of(context).onBoardingTitle1,
    subtitle: (context) => S.of(context).onBoardingSubtitle1,
  ),
  PageItemModel(
    image: Assets.assetsImagesOnBoardingImage2,
    title: (context) => S.of(context).onBoardingTitle2,
    subtitle: (context) => S.of(context).onBoardingSubtitle2,
  ),
  PageItemModel(
    image: Assets.assetsImagesOnBoardingImage3,
    title: (context) => S.of(context).onBoardingTitle3,
    subtitle: (context) => S.of(context).onBoardingSubtitle3,
  ),
];
