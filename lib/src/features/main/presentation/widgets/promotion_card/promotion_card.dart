import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/pages/%D1%81ommon_details_page/common_details_page.dart';
import 'package:grodno_sto/src/features/main/data/models/news_model.dart';
import 'package:grodno_sto/src/features/main/presentation/pages/deatails_promotion_page/details_promotion_page.dart';

class PromotionCard extends StatelessWidget {
  final PromotionModel promotionModel;

  const PromotionCard({super.key, required this.promotionModel});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () async => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CommonDetailsPage(data: promotionModel),
        ),
      ),
      child: Container(
        width: 280,
        decoration: const BoxDecoration(
            color: Color(0xFFF4F4F4),
            borderRadius: BorderRadius.all(Radius.circular(8))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (promotionModel.imageUrl != null)
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(4),
                ),
                // child: CachedNetworkImage(
                //   imageUrl: newsModel.imageUrl!,
                //   fit: BoxFit.fill,
                // ),
                child: Image.asset(promotionModel.imageUrl!, fit: BoxFit.fill),
              ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                overflow: TextOverflow.ellipsis,
                maxLines: 3,
                '${promotionModel.title}\n${promotionModel.description}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
