import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/problem_description_field.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/add_order_comment_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';

class AskQuestionBottomSheet extends StatefulWidget {
  const AskQuestionBottomSheet({super.key, required this.order});

  final Order order;

  @override
  State<AskQuestionBottomSheet> createState() => _AskQuestionBottomSheetState();
}

class _AskQuestionBottomSheetState extends State<AskQuestionBottomSheet> {
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final createdDate = widget.order.createdAt == null
        ? null
        : _formatDate(widget.order.createdAt!);

    return BlocListener<OrdersBloc, OrdersState>(
      listenWhen: (previous, current) => current.maybeWhen(
        commentAdded: (ticketId) => ticketId == widget.order.id,
        orElse: () => false,
      ),
      listener: (context, state) {
        final ordersBloc = context.read<OrdersBloc>();
        final scaffoldMessenger = ScaffoldMessenger.of(context);
        Navigator.pop(context);
        ordersBloc.add(OrdersEvent.loadOrder(widget.order.id));
        scaffoldMessenger.showSnackBar(
          AppSnackBar.success('Сообщение отправлено.'),
        );
      },
      child: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          final isSubmitting = state.maybeWhen(
            submitting: () => true,
            orElse: () => false,
          );
          final error = state.maybeWhen(
            error: (message) => message,
            orElse: () => null,
          );

          return SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.viewInsetsOf(context).bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    children: [
                      Text('Задать вопрос', style: textTheme.headlineSmall),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  'к заявке №${widget.order.number ?? widget.order.id}${createdDate == null ? '' : ' от '}',
                              style: textTheme.bodyMedium?.copyWith(
                                color: const Color(0xFF989AAB),
                              ),
                            ),
                            if (createdDate != null)
                              TextSpan(
                                text: '$createdDate г.',
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF989AAB),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ProblemDescriptionField(
                    hintText: 'Напишите свой вопрос',
                    useBorder: false,
                    controller: _messageController,
                  ),
                  if (error != null) ...[
                    Text(
                      error,
                      style: textTheme.bodyMedium?.copyWith(color: Colors.red),
                    ),
                  ],
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(12),
                          ),
                          onPressed: isSubmitting ? null : _submit,
                          child: isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  'Отправить',
                                  style: textTheme.headlineSmall?.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(12),
                        ),
                        onPressed: null,
                        child: const Icon(
                          Icons.add_photo_alternate_outlined,
                          size: 25,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _submit() {
    final message = _messageController.text.trim();
    if (message.isEmpty) return;

    context.read<OrdersBloc>().add(
      OrdersEvent.addComment(
        AddOrderCommentInput(ticketId: widget.order.id, message: message),
      ),
    );
  }

  String _formatDate(String value) {
    final date = DateTime.tryParse(value)?.toLocal();
    if (date == null) return value;
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.${date.year}';
  }
}
