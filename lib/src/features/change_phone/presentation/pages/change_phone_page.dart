import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';

class ChangePhonePage extends StatefulWidget {
  const ChangePhonePage({super.key});

  @override
  State<ChangePhonePage> createState() => _ChangePhonePageState();
}

class _ChangePhonePageState extends State<ChangePhonePage> {
  bool _isSmsStep = false;
  final _phoneController = TextEditingController();
  final _smsController = TextEditingController();
  final hintColor = const Color(0xFFD9D9D9);

  @override
  void dispose() {
    _phoneController.dispose();
    _smsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Изменить номер телефона',
              style: textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Укажите номер телефона',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            if (!_isSmsStep)
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black26),
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                    ),
                    child: Text(
                      '+375',
                      style: textTheme.bodyLarge,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintStyle:
                            textTheme.titleSmall?.copyWith(color: hintColor),
                        hintText: 'Номер телефона',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            else
              TextField(
                controller: _smsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Код из СМС:',
                  hintText: '0000',
                  hintStyle: textTheme.titleSmall?.copyWith(color: hintColor),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                ),
              ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF295EFF),
                ),
                onPressed: () {
                  setState(() {
                    if (!_isSmsStep) {
                      _isSmsStep = true;
                    } else {}
                  });
                },
                child: Text(
                  _isSmsStep ? 'Отправить' : 'Далее',
                  style: textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'На ваш номер телефона будет отправлено SMS с кодом подтверждения. Пожалуйста, введите код, чтобы завершить изменение номера телефона в личном кабинете. Если вы не получили SMS в течение нескольких минут, проверьте правильность введённого номера или запросите отправку кода повторно.',
              style: textTheme.titleSmall?.copyWith(height: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}
