import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';
import 'package:grodno_sto/src/features/info/domain/repositories/info_repository.dart';
import 'package:grodno_sto/src/features/info/presentation/bloc/info_bloc.dart';
import 'package:grodno_sto/src/features/info/presentation/pages/info_item_details_page.dart';

void main() {
  testWidgets('opens images in the description in a full-screen viewer', (
    tester,
  ) async {
    final bloc = InfoBloc(
      repository: _FakeInfoRepository(
        InfoItem(
          id: 1,
          name: 'Новость',
          slug: 'news',
          type: InfoItemType.blog,
          description: '<p><img src="https://example.com/news.png"></p>',
        ),
      ),
    )..add(const InfoEvent.loadInfoItem('news'));

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => bloc,
          child: const InfoItemDetailsPage(slug: 'news'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final image = find.byType(Image);
    expect(image, findsOneWidget);

    await tester.tap(image);
    await tester.pump();

    expect(find.byType(InteractiveViewer), findsOneWidget);
  });

  testWidgets('renders escaped API markup as formatted HTML', (tester) async {
    final bloc = InfoBloc(
      repository: _FakeInfoRepository(
        InfoItem(
          id: 1,
          name: 'Новость',
          slug: 'news',
          type: InfoItemType.blog,
          description:
              '&lt;h5&gt;&lt;b&gt;Заголовок&lt;/b&gt;&lt;/h5&gt;'
              '&lt;p&gt;Текст новости&lt;/p&gt;',
        ),
      ),
    )..add(const InfoEvent.loadInfoItem('news'));

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => bloc,
          child: const InfoItemDetailsPage(slug: 'news'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(HtmlWidget), findsOneWidget);
    final renderedText = tester
        .widgetList<RichText>(find.byType(RichText))
        .map((widget) => widget.text.toPlainText())
        .join();
    expect(renderedText, contains('Заголовок'));
    expect(renderedText, contains('Текст новости'));
    expect(renderedText, isNot(contains('<h5>')));
  });
}

final class _FakeInfoRepository implements InfoRepository {
  _FakeInfoRepository(this.item);

  final InfoItem item;

  @override
  Future<Result<List<InfoItem>>> getInfo() async =>
      Result.success(data: [item]);

  @override
  Future<Result<InfoItem>> getInfoItem({required String slug}) async =>
      Result.success(data: item);
}
