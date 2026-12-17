import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';

class ServiceCenterCard extends StatelessWidget {
  const ServiceCenterCard({
    super.key,
    required this.serviceCenter,
    this.infoPageTitle,
    this.onInfoTap,
  });

  final ServiceCenterModel serviceCenter;
  final String? infoPageTitle;
  final VoidCallback? onInfoTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final address = serviceCenter.address?.trim();
    final description = serviceCenter.description?.trim();
    final hours = serviceCenter.openingHours?.trim();
    final city = serviceCenter.city?.trim();
    final phone = serviceCenter.phone?.trim();
    final email = serviceCenter.email?.trim();

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD6D6D6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ServiceCenterCardHeader(
            hours: hours,
            city: city,
            textStyle: textTheme.bodyMedium,
          ),
          if (infoPageTitle?.trim().isNotEmpty == true &&
              onInfoTap != null) ...[
            const SizedBox(height: 10),
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(6),
                onTap: onInfoTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      const Icon(Icons.article_outlined, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          infoPageTitle!,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Text(
            serviceCenter.name,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          if (address != null && address.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(address, style: textTheme.bodyLarge),
          ],
          if (description != null && description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(description, style: textTheme.bodyMedium),
          ],
          if ((phone != null && phone.isNotEmpty) ||
              (email != null && email.isNotEmpty)) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                if (phone != null && phone.isNotEmpty)
                  Expanded(
                    flex: email != null && email.isNotEmpty ? 1 : 2,
                    child: _ServiceContactButton(label: phone, isPhone: true),
                  ),
                if (phone != null &&
                    phone.isNotEmpty &&
                    email != null &&
                    email.isNotEmpty)
                  const SizedBox(width: 22),
                if (email != null && email.isNotEmpty)
                  Expanded(flex: 2, child: _ServiceContactButton(label: email)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ServiceCenterCardHeader extends StatelessWidget {
  const _ServiceCenterCardHeader({
    required this.hours,
    required this.city,
    required this.textStyle,
  });

  final String? hours;
  final String? city;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final hasHours = hours?.isNotEmpty == true;
      final hasCity = city?.isNotEmpty == true;
      final textDirection = Directionality.of(context);
      final cityMaxWidth = constraints.maxWidth * 0.4;
      final cityWidth = hasCity
          ? _measureText(city!, cityMaxWidth, textDirection)
          : 0.0;
      final gap = hasHours && hasCity ? 8.0 : 0.0;
      final hoursMaxWidth = math.min(
        math.max(0.0, constraints.maxWidth - cityWidth - gap),
        constraints.maxWidth * 0.8,
      );
      final hoursWidth = hasHours
          ? math.min(
              hoursMaxWidth,
              _measureText(
                    hours!,
                    math.max(0.0, hoursMaxWidth - 16),
                    textDirection,
                  ) +
                  16,
            )
          : 0.0;

      return SizedBox(
        width: constraints.maxWidth,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (hasHours)
              Container(
                width: hoursWidth,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8E8E8),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  hours!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
              ),
            if (hasCity)
              SizedBox(
                width: cityWidth,
                child: Text(
                  city!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: textStyle,
                ),
              ),
          ],
        ),
      );
    },
  );

  double _measureText(
    String text,
    double maxWidth,
    TextDirection textDirection,
  ) {
    if (maxWidth <= 0) return 0;

    final painter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      textDirection: textDirection,
      textWidthBasis: TextWidthBasis.longestLine,
      maxLines: 1,
      ellipsis: '…',
    )..layout();
    return math.min(painter.computeLineMetrics().first.width, maxWidth);
  }
}

class _ServiceContactButton extends StatelessWidget {
  const _ServiceContactButton({required this.label, this.isPhone = false});

  final String label;
  final bool isPhone;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFDCE4FF),
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: isPhone
            ? () => const AppLinkHandler().open(
                context,
                Uri(scheme: 'tel', path: label).toString(),
              )
            : () => _copyContact(context),
        onLongPress: () => _copyContact(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: const Color(0xFF315EFF),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _copyContact(BuildContext context) async {
    try {
      await Clipboard.setData(ClipboardData(text: label));
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(AppSnackBar.success('Скопировано в буфер обмена.'));
      }
    } on PlatformException {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(AppSnackBar.error('Не удалось скопировать данные.'));
      }
    }
  }
}
