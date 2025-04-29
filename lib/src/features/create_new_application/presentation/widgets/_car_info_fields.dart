part of '../pages/create_new_application_page.dart';

class _CarInfoFields extends StatelessWidget {
  const _CarInfoFields();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          'Введите данные об автомобиле',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        CustomTextField(
          label: 'Марка*',
          useDebounce: false,
          onChanged: (value) {},
        ),
        CustomTextField(
          label: 'Модель*',
          useDebounce: false,
          onChanged: (value) {},
        ),
        CustomTextField(
          label: 'Год выпуска*',
          useDebounce: false,
          onChanged: (value) {},
        ),
        CustomTextField(
          label: 'Пробег*',
          useDebounce: false,
          onChanged: (value) {},
        ),
        CustomTextField(
          label: 'Привод',
          useDebounce: false,
          onChanged: (value) {},
        ),
        CustomTextField(
          label: 'Тип двигателя',
          useDebounce: false,
          onChanged: (value) {},
        ),
        CustomTextField(
          label: 'Объём двигателя',
          useDebounce: false,
          onChanged: (value) {},
        ),
        CustomTextField(
          label: 'КПП',
          useDebounce: false,
          onChanged: (value) {},
        ),
      ],
    );
  }
}
