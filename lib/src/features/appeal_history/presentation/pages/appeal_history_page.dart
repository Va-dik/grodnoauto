import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/appeal_history/presentation/widgets/ask_question_bottom_sheet.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';

part '../widgets/_message_card.dart';

class AppealHistoryPage extends StatefulWidget {
  const AppealHistoryPage({super.key, required this.order});

  final Order order;

  @override
  State<AppealHistoryPage> createState() => _AppealHistoryPageState();
}

class _AppealHistoryPageState extends State<AppealHistoryPage> {
  final _lastCommentKey = GlobalKey();

  @override
  void didUpdateWidget(AppealHistoryPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Новое сообщение пришло вживую (Pusher перечитал чат) —
    // прокручиваем к последнему сообщению.
    if (widget.order.comments.length > oldWidget.order.comments.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final lastContext = _lastCommentKey.currentContext;
        if (lastContext != null) {
          Scrollable.ensureVisible(
            lastContext,
            duration: const Duration(milliseconds: 300),
            alignment: 0.1,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final textTheme = Theme.of(context).textTheme;
    final description = order.description;
    const problemLabel = 'Описание проблемы:';
    final problemLabelStart = description?.indexOf(problemLabel) ?? -1;
    final createdDate = order.createdAt == null
        ? null
        : _formatDate(order.createdAt!);

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: AdaptiveContent(
        child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 4),
              child: Text('История обращения', style: textTheme.headlineLarge),
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text:
                        'к заявке №${order.number ?? order.id}${createdDate == null ? '' : ' от '}',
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
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF295EFF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => showModalBottomSheet<void>(
                  backgroundColor: Colors.white,
                  isScrollControlled: true,
                  constraints: AdaptiveLayout.sheetConstraints,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),
                  context: context,
                  builder: (_) => BlocProvider.value(
                    value: context.read<OrdersBloc>(),
                    child: AskQuestionBottomSheet(order: order),
                  ),
                ),
                child: Text(
                  'Задать вопрос',
                  style: textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            if (order.comments.isNotEmpty) ...[
              for (final (i, comment) in order.comments.indexed) ...[
                const SizedBox(height: 16),
                _MessageCard(
                  key: i == order.comments.length - 1 ? _lastCommentKey : null,
                  message: _MessageModel(
                    sender: comment.type.toUpperCase() == 'ADMIN'
                        ? comment.title?.trim().isNotEmpty == true
                              ? comment.title!.trim()
                              : 'Оператор ГродноАвтоСервис'
                        : comment.title?.trim().isNotEmpty == true
                        ? comment.title!.trim()
                        : 'ФИО КЛИЕНТА',
                    messageText: comment.message,
                    date: comment.createdAt == null
                        ? ''
                        : _formatDateTime(comment.createdAt!),
                    isOperator: comment.type.toUpperCase() == 'ADMIN',
                  ),
                ),
              ],
            ],
            const SizedBox(height: 32),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '№${order.number ?? order.id}',
                    style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  ),
                  if (createdDate != null)
                    TextSpan(
                      text: ' от ',
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (createdDate != null)
                    TextSpan(
                      text: '$createdDate г.',
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
            ),
            if (description?.isNotEmpty == true) ...[
              const SizedBox(height: 8),
              Text.rich(
                TextSpan(
                  children: [
                    if (problemLabelStart < 0)
                      TextSpan(
                        text: description,
                        style: textTheme.titleSmall?.copyWith(height: 1.2),
                      )
                    else ...[
                      TextSpan(
                        text: description!.substring(0, problemLabelStart),
                        style: textTheme.titleSmall?.copyWith(height: 1.2),
                      ),
                      TextSpan(
                        text: '$problemLabel\n',
                        style: textTheme.titleSmall?.copyWith(
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text: description
                            .substring(problemLabelStart + problemLabel.length)
                            .trimLeft(),
                        style: textTheme.titleSmall?.copyWith(height: 1.2),
                      ),
                    ],
                  ],
                ),
              ),
            ],
            if (order.media.isNotEmpty) ...[
              const SizedBox(height: 24),
              AspectRatio(
                aspectRatio: 1.85,
                child: PhotoCarouselWidget(
                  images: order.media.map(_mediaUrl).toList(),
                  enableFullscreen: true,
                ),
              ),
              if (order.createdAt?.isNotEmpty == true) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    _formatDateTime(order.createdAt!),
                    style: textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF989AAB),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
      )),
    );
  }

  String _formatDate(String value) {
    final date = DateTime.tryParse(value)?.toLocal();
    if (date == null) return value;
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  String _formatDateTime(String value) {
    final date = DateTime.tryParse(value)?.toLocal();
    if (date == null) return value;
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.${date.year} '
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  String _mediaUrl(String path) {
    final uri = Uri.tryParse(path.trim());
    if (uri == null) return path;
    if (uri.hasScheme) return uri.toString();

    final siteRoot = Uri.parse(ApiUrlsConstant.baseApiUrl).resolve('/');
    return siteRoot.resolveUri(uri).toString();
  }
}

class _MessageModel {
  const _MessageModel({
    required this.sender,
    required this.messageText,
    required this.date,
    required this.isOperator,
  });

  final String sender;
  final String messageText;
  final String date;
  final bool isOperator;
}
