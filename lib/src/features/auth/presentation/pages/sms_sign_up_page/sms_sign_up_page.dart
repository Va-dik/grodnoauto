import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/text_fields/custom_text_field.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/app_logo/app_logo.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_request_dto.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class SmsSignUpPage extends StatefulWidget {
  const SmsSignUpPage({super.key});

  @override
  State<SmsSignUpPage> createState() => _SmsSignUpPageState();
}

class _SmsSignUpPageState extends State<SmsSignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _validator = const ValidatorRepository();
  final _phoneController = TextEditingController(text: '+375');
  // final _birthDateController = TextEditingController();
  final _phoneFormatter = MaskTextInputFormatter(
    mask: '+375#########',
    filter: {'#': RegExp(r'[0-9]')},
  );

  String _lastName = '';
  String _firstName = '';
  String _middleName = '';
  String _email = '';
  bool _consent1 = false;
  bool _consent2 = false;
  bool _consent3 = false;

  // Future<void> _pickBirthDate() async {
  //   final now = DateTime.now();
  //   final selectedDate = await showModalBottomSheet<DateTime>(
  //     context: context,
  //     builder: (context) {
  //       var date = DateTime(1990);
  //       return SizedBox(
  //         height: MediaQuery.of(context).size.height / 2,
  //         child: Column(
  //           children: [
  //             Expanded(
  //               child: CupertinoDatePicker(
  //                 mode: CupertinoDatePickerMode.date,
  //                 initialDateTime: date,
  //                 minimumDate: DateTime(1900),
  //                 maximumDate: now,
  //                 dateOrder: DatePickerDateOrder.dmy,
  //                 onDateTimeChanged: (value) => date = value,
  //               ),
  //             ),
  //             CupertinoButton(
  //               child: const Text('Готово'),
  //               onPressed: () => Navigator.pop(context, date),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  //   if (selectedDate != null) {
  //     _birthDateController.text = selectedDate.toNormalizedDate();
  //   }
  // }

  // @override
  // void dispose() {
  //   _phoneController.dispose();
  //   _birthDateController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () =>
              context.read<SmsAuthBloc>().add(const SmsAuthEvent.showLogin()),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: AdaptiveContent(
          maxWidth: AdaptiveLayout.formMaxWidth,
          child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [
                const AppLogo(),
                const SizedBox(height: 24),
                Text(
                  'Регистрация',
                  style: Theme.of(context).textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                CustomTextField(
                  label: 'Имя',
                  prefixIcon: const Icon(Iconsax.user),
                  onChanged: (value) => _firstName = value ?? '',
                  validator: (value) =>
                      _validator.validateEmptyText('Имя', value),
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  label: 'Фамилия',
                  prefixIcon: const Icon(Iconsax.user),
                  onChanged: (value) => _lastName = value ?? '',
                  validator: (value) =>
                      _validator.validateEmptyText('Фамилия', value),
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  label: 'Отчество',
                  prefixIcon: const Icon(Iconsax.user),
                  onChanged: (value) => _middleName = value ?? '',
                ),
                // const SizedBox(height: 12),
                // CustomTextField.date(
                //   label: 'Дата рождения',
                //   onTap: _pickBirthDate,
                //   controller: _birthDateController,
                // ),
                const SizedBox(height: 12),
                CustomTextField(
                  label: 'Телефон',
                  prefixIcon: const Icon(Iconsax.call),
                  controller: _phoneController,
                  inputFormatters: [_phoneFormatter],
                  onChanged: (_) {},
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return _validator.validateEmptyText('Телефон', value);
                    }
                    if (!RegExp(r'^\+375\d{9}$').hasMatch(value)) {
                      return 'Введите полный номер телефона.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  label: 'E-mail',
                  prefixIcon: const Icon(Iconsax.direct),
                  onChanged: (value) => _email = value?.trim() ?? '',
                  validator: (value) => _validator.validateEmail(value),
                ),
                ConsentCheckboxField(
                  title: const Text(
                    'Получать рассылку о важных изменениях на сайте.',
                  ),
                  isRequired: false,
                  onChanged: (value) => _consent1 = value,
                ),
                ConsentCheckboxField(
                  title: const Text(
                    'Я даю свое согласие ОАО «ГродноАвтоСервис» на '
                    'обработку моих персональных данных для создания, '
                    'администрирования аккаунта и формирования базы с '
                    'предоставлением.',
                  ),
                  isRequired: true,
                  onChanged: (value) => _consent2 = value,
                ),
                ConsentCheckboxField(
                  title: const ConsentPolicyText(),
                  isRequired: true,
                  onChanged: (value) => _consent3 = value,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<SmsAuthBloc>().add(
                        SmsAuthEvent.requestRegistrationCode(
                          request: RegisterRequestDto(
                            phone: _phoneController.text,
                            lastName: _lastName,
                            firstName: _firstName,
                            middleName: _middleName.isEmpty
                                ? null
                                : _middleName,
                            // birthDate: _birthDateController.text.isEmpty
                            //     ? null
                            //     : _birthDateController.text,
                            email: _email.isEmpty ? null : _email,
                            consent1: _consent1,
                            consent2: _consent2,
                            consent3: _consent3,
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text('Получить код'),
                ),
              ],
            ),
          ),
        )),
      ),
    );
  }
}

class ConsentCheckboxField extends FormField<bool> {
  ConsentCheckboxField({
    super.key,
    required Widget title,
    required bool isRequired,
    required ValueChanged<bool> onChanged,
  }) : super(
         initialValue: false,
         validator: isRequired
             ? (value) => value == true ? null : 'Необходимо дать согласие.'
             : null,
         builder: (field) => Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             CheckboxListTile(
               contentPadding: EdgeInsets.zero,
               controlAffinity: ListTileControlAffinity.leading,
               value: field.value ?? false,
               onChanged: (value) {
                 final checked = value ?? false;
                 field.didChange(checked);
                 onChanged(checked);
               },
               title: title,
             ),
             if (field.errorText != null)
               Padding(
                 padding: const EdgeInsets.only(left: 12, bottom: 8),
                 child: Text(
                   field.errorText!,
                   style: TextStyle(
                     color: Theme.of(field.context).colorScheme.error,
                     fontSize: 12,
                   ),
                 ),
               ),
           ],
         ),
       );
}

class ConsentPolicyText extends StatefulWidget {
  const ConsentPolicyText({super.key});

  @override
  State<ConsentPolicyText> createState() => _ConsentPolicyTextState();
}

class _ConsentPolicyTextState extends State<ConsentPolicyText> {
  static final Uri _policyUri = Uri.parse(
    'https://grodnoauto.by/politika-obrabotki-personalnyh-dannyh',
  );

  late final TapGestureRecognizer _linkRecognizer = TapGestureRecognizer()
    ..onTap = _openPolicy;

  Future<void> _openPolicy() async {
    await const AppLinkHandler().open(context, _policyUri.toString());
  }

  @override
  void dispose() {
    _linkRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = DefaultTextStyle.of(context).style;
    final linkStyle = textStyle.copyWith(
      color: Theme.of(context).colorScheme.primary,
      decoration: TextDecoration.underline,
    );

    return RichText(
      text: TextSpan(
        style: textStyle,
        children: [
          const TextSpan(text: 'Мне разъяснены '),
          TextSpan(
            text: 'Порядок обработки персональных данных',
            style: linkStyle,
            recognizer: _linkRecognizer,
          ),
          const TextSpan(
            text:
                ' посредством ОАО «ГродноАвтоСервис», права, связанные с '
                'обработкой персональных данных, механизм их реализации, '
                'а также последствия дачи мной согласия или отказа в даче '
                'такого.',
          ),
        ],
      ),
    );
  }
}
