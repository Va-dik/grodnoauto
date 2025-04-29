import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/extensions/date_format_extension.dart';
import 'package:grodno_sto/src/core/data/models/sign_up_model/sign_up_model.dart';
import 'package:grodno_sto/src/core/presentation/widgets/text_fields/custom_text_field.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final ValidatorRepository validator = const ValidatorRepository();

  final TextEditingController phoneController =
      TextEditingController(text: '+375');

  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();

  MaskTextInputFormatter getMaskFormatter(String country) {
    switch (country) {
      case "Беларусь":
        return MaskTextInputFormatter(
            mask: '+375#########', filter: {"#": RegExp(r'[0-9]')});
      default:
        return MaskTextInputFormatter();
    }
  }

  void datePicker(BuildContext context) async {
    DateTime nowDate = DateTime.now();
    DateTime minDate = DateTime(1900);
    DateTime maxDate = DateTime.now();

    await showModalBottomSheet(
      context: context,
      builder: (context) => Localizations.override(
        context: context,
        locale: const Locale('ru', 'RU'),
        child: Container(
          color: Colors.white,
          height: MediaQuery.of(context).size.height / 2,
          child: Column(
            children: [
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: nowDate,
                  minimumDate: minDate,
                  maximumDate: maxDate,
                  onDateTimeChanged: (DateTime newDate) {
                    signUpModel = signUpModel.copyWith(
                        birthDate: newDate.toNormalizedDate());

                    setState(() {});
                  },
                  dateOrder: DatePickerDateOrder.dmy,
                ),
              ),
              CupertinoButton(
                child: const Text('Закрыть'),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getInitialPhoneNumber(String country) {
    switch (country) {
      case "Беларусь":
        return '+375';
      default:
        return '';
    }
  }

  SignUpModel signUpModel = const SignUpModel(
    birthDate: '',
    email: '',
    password: '',
    phone: '',
    lastName: '',
    name: '',
    country: '',
    gender: '',
    patronymic: '',
  );

  @override
  Widget build(BuildContext context) {
    return Form(
      key: signUpFormKey,
      child: Column(
        spacing: 12,
        children: [
          CustomTextField(
            label: 'Имя',
            prefixIcon: const Icon(Iconsax.user),
            onChanged: (value) {
              if (value != null) {
                signUpModel = signUpModel.copyWith(name: value);
              }
            },
            validator: (value) => validator.validateEmptyText('Имя', value),
          ),
          CustomTextField(
            label: 'Фамилия',
            prefixIcon: const Icon(Iconsax.user),
            onChanged: (value) {
              if (value != null) {
                signUpModel = signUpModel.copyWith(lastName: value);
              }
            },
            validator: (value) => validator.validateEmptyText('Фамилия', value),
          ),
          CustomTextField(
            label: 'Отчество',
            prefixIcon: const Icon(Iconsax.user),
            onChanged: (value) {
              if (value != null) {
                signUpModel = signUpModel.copyWith(patronymic: value);
              }
            },
          ),
          CustomTextField.date(
            label: 'Дата',
            onTap: () => datePicker(context),
            controller: TextEditingController(text: signUpModel.birthDate),
          ),
          CustomTextField.dropdown(
            label: 'Пол',
            prefixIcon: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(width: 6),
                Icon(Icons.male, size: 20),
                Icon(Icons.female, size: 22),
              ],
            ),
            onChanged: (value) {
              if (value != null) {
                signUpModel = signUpModel.copyWith(gender: value);
              }
            },
            items: const [
              DropdownMenuItem<String>(
                value: 'Мужской',
                child: Text('Мужской'),
              ),
              DropdownMenuItem<String>(
                value: 'Женский',
                child: Text('Женский'),
              ),
            ],
          ),
          // CustomTextField.dropdown(
          //   label: 'Страна',
          //   prefixIcon: const Icon(Iconsax.user_edit),
          //   onChanged: (value) {
          //     if (value != null) {
          //       phoneController.text = getInitialPhoneNumber(value);
          //       signUpModel = signUpModel.copyWith(country: value);
          //     }
          //   },
          //   items: const [
          //     DropdownMenuItem<String>(
          //       value: 'Беларусь',
          //       child: Text('Беларусь'),
          //     ),
          //   ],
          // ),

          CustomTextField.phone(
            controller: phoneController,
            inputFormatters: [
              getMaskFormatter('Беларусь'),
            ],
          ),

          ///Email
          CustomTextField(
            label: 'E-mail',
            prefixIcon: const Icon(Iconsax.direct),
            onChanged: (value) {
              if (value != null) {
                signUpModel = signUpModel.copyWith(email: value);
              }
            },
            validator: (value) => validator.validateEmail(value),
          ),

          CustomTextField.password(
            label: 'Пароль',
            onChanged: (value) {
              if (value != null) {
                signUpModel = signUpModel.copyWith(password: value);
              }
            },
            validator: (value) => validator.validateEmptyText('Пароль', value),
          ),

          ///Sign UP Button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(MediaQuery.of(context).size.width, 0),
            ),
            onPressed: () {
              if (signUpFormKey.currentState!.validate()) {
                signUpModel = signUpModel.copyWith(
                    phone: phoneController.text, country: 'Беларусь');
                context
                    .read<AuthBloc>()
                    .add(AuthEvent.signUpSubmit(signUpModel: signUpModel));
              }
            },
            child: const Text('Зарегистрироваться'),
          )
        ],
      ),
    );
  }
}
