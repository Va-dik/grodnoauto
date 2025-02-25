import 'package:flutter/material.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key});

  @override
  BannerWidgetState createState() => BannerWidgetState();
}

class BannerWidgetState extends State<BannerWidget> {
  bool _isExpanded = false; // Состояние для управления открытием списка
  String _selectedValue =
      'Выберите запись'; // Переменная для хранения выбранного значения

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 150,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    ),
                  ),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.all(16),
                  child: const Text(
                    'Записаться на СТО',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isExpanded =
                          !_isExpanded; // Меняем состояние при нажатии
                    });
                  },
                  child: Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'HAVAL JOLION 1.5T 4WD',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _selectedValue, // Отображаем выбранное значение
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_drop_down,
                  color: Colors.white,
                ),
              ],
            ),
            if (_isExpanded) // Показываем список только если состояние активно
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Запись 1',
                          style: TextStyle(color: Colors.white)),
                      onTap: () {
                        setState(() {
                          _selectedValue =
                              'Запись 1'; // Обновляем выбранное значение
                          _isExpanded = false; // Закрываем список
                        });
                      },
                    ),
                    ListTile(
                      title: const Text('Запись 2',
                          style: TextStyle(color: Colors.white)),
                      onTap: () {
                        setState(() {
                          _selectedValue =
                              'Запись 2'; // Обновляем выбранное значение
                          _isExpanded = false; // Закрываем список
                        });
                      },
                    ),
                    ListTile(
                      title: const Text('Запись 3',
                          style: TextStyle(color: Colors.white)),
                      onTap: () {
                        setState(() {
                          _selectedValue =
                              'Запись 3'; // Обновляем выбранное значение
                          _isExpanded = false; // Закрываем список
                        });
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
