import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/change_phone/presentation/pages/change_phone_page.dart';
import 'dart:io';

part '../widgets/_custom_checkbox_row.dart';
part '../widgets/_laveled_value_row.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _newsletter = false;
  bool _personalDataProcessing = true;
  bool _personalDataExplained = true;

  final Color _colorButton = const Color(0xFF295EFF);

  // Добавлено: переменная для хранения выбранного фото
  File? _profilePhoto;

  // Добавлено: функция выбора фото
  Future<void> _pickProfilePhoto() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: false,
    );
    if (result != null && result.files.single.path != null) {
      setState(() {
        _profilePhoto = File(result.files.single.path!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const horizontalPadding = EdgeInsets.symmetric(horizontal: 16);

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 16),
              child: Text(
                'Профиль',
                style: textTheme.headlineLarge,
              ),
            ),
            // Блок аватара
            Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(16),
              color: const Color(0xFFF4F4F4),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _pickProfilePhoto,
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.black,
                      backgroundImage: _profilePhoto != null
                          ? FileImage(_profilePhoto!)
                          : null,
                      child: _profilePhoto == null
                          ? const Icon(
                              Icons.person,
                              size: 80,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('изменить', style: textTheme.titleLarge)
                ],
              ),
            ),

            // Данные профиля
            Padding(
              padding: horizontalPadding.copyWith(top: 16),
              child: Column(
                children: [
                  _LabeledValueRow(
                    label: 'Ваше имя:',
                    value: 'Имя Фамилия',
                    textTheme: textTheme,
                  ),
                  _LabeledValueRow(
                    label: 'Телефон:',
                    value: '+375 (00) 000-00-00',
                    action: ElevatedButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChangePhonePage(),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        backgroundColor: _colorButton,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Изменить',
                        style: textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    textTheme: textTheme,
                  ),
                  _LabeledValueRow(
                    textTheme: textTheme,
                    label: 'Почта:',
                    value: 'example@mail.ru',
                    // action: ElevatedButton(
                    //   onPressed: () => Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //       builder: (context) => const ChangePhonePage(),
                    //     ),
                    //   ),
                    //   style: ElevatedButton.styleFrom(
                    //     backgroundColor: _colorButton,
                    //     padding: const EdgeInsets.symmetric(horizontal: 16),
                    //   ),
                    //   child: Text(
                    //     'Привязать',
                    //     style: textTheme.titleMedium?.copyWith(
                    //       color: Colors.white,
                    //     ),
                    //   ),
                    // ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
            // Чек-боксы
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CustomCheckboxRow(
                  value: _newsletter,
                  onChanged: (value) =>
                      setState(() => _newsletter = value ?? false),
                  text: 'Получать рассылку о важных изменениях на сайте.',
                  textTheme: textTheme,
                ),
                const SizedBox(height: 24),
                _CustomCheckboxRow(
                  value: _personalDataProcessing,
                  onChanged: (value) =>
                      setState(() => _personalDataProcessing = value ?? false),
                  text: 'Я даю своё согласие ',
                  highlightedText: 'ООО «ГродноАвтоСервис» ',
                  remainingText:
                      'на обработку моих персональных данных для создания, администрирования аккаунта и формирования базы с предоставлением.',
                  textTheme: textTheme,
                ),
                const SizedBox(height: 24),
                _CustomCheckboxRow(
                  value: _personalDataExplained,
                  onChanged: (value) =>
                      setState(() => _personalDataExplained = value ?? false),
                  text: 'Мне разъяснены ',
                  highlightedText: 'Порядок обработки персональных данных ',
                  remainingText:
                      'посредством название сайта, права, связанные с обработкой персональных данных, механизм их реализации, а также последствия дачи мной согласия или отказа в даче такого.',
                  textTheme: textTheme,
                ),
              ],
            ),

            const SizedBox(height: 32),
            // Запрос удаления профиля
            Padding(
              padding: horizontalPadding,
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Запросить удаление профиля',
                    style: textTheme.titleLarge?.copyWith(
                      color: Colors.red,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
