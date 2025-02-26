import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ServiceRequestBanner extends StatefulWidget {
  final void Function() onPressed;

  const ServiceRequestBanner({
    super.key,
    required this.onPressed,
  });

  @override
  State<ServiceRequestBanner> createState() => _ServiceRequestBannerState();
}

class _ServiceRequestBannerState extends State<ServiceRequestBanner> {
  String _selectedTime = '9:00 - 11:00';

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: CupertinoButton(
                sizeStyle: CupertinoButtonSize.large,
                padding: const EdgeInsets.only(left: 0),
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(8),
                ),
                onPressed: widget.onPressed,
                color: const Color(0xFF295EFF),
                child: Text('Записаться\nна СТО',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        )),
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.horizontal(
                    right: Radius.circular(8),
                  ),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: DropdownButton<String>(
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                  ),
                  borderRadius: BorderRadius.circular(8),
                  value: _selectedTime,
                  isExpanded: true,
                  dropdownColor: const Color(0xFF1E1E1E),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                  underline: const SizedBox(),
                  items: [
                    '9:00 - 11:00',
                    '13:00 - 15:00',
                    '16:00 - 18:00',
                  ].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedTime = newValue!;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
