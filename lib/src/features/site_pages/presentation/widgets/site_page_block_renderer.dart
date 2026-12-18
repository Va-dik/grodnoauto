import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
import 'package:grodno_sto/src/features/services/presentation/pages/service_appointment_page.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_html.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_utils.dart';

class SitePageBlockRenderer extends StatelessWidget {
  const SitePageBlockRenderer({super.key, required this.block});

  final SitePageBlock block;

  @override
  Widget build(BuildContext context) {
    final data = block.data;
    final type = _normalizeType(block.type);

    switch (type) {
      case 'hero':
      case 'hero_section':
        return _hero(context, data);
      case 'services_list':
        return _servicesList(context, data);
      case 'contact_card':
        return _contactCard(context, data);
      case 'brand_strip':
        return _brandStrip(context, data);
      case 'photo_counter':
        return _photoCounter(context, data);
      case 'photo_cards':
        return _photoCards(context, data);
      case 'photo_list':
        return _photoList(context, data);
      case 'text_phone':
        return _textPhone(context, data);
      case 'links_list':
        return _linksList(context, data);
      case 'links_accordion':
        return _linksAccordion(context, data);
      case 'title_text':
        return _titleText(context, data);
      case 'icon_cards':
        return _iconCards(context, data);
      case 'why_us':
        return _itemList(context, data, type);
      case 'steps':
        return _itemList(context, data, type);
      case 'text':
      case 'html':
      case 'rich_text':
      case 'content':
      case 'text_block':
      case 'rich_text_block':
      case 'richtext':
      case 'text_content':
        return _text(context, data);
      case 'image':
      case 'image_block':
      case 'photo':
        return _image(context, data);
      case 'gallery':
      case 'image_gallery':
      case 'photo_gallery':
      case 'gallery_block':
        return _gallery(context, data);
      case 'cards':
      case 'cards_grid':
      case 'features':
      case 'features_grid':
      case 'services':
      case 'service_cards':
      case 'services_grid':
      case 'advantages':
      case 'advantages_grid':
      case 'steps_list':
      case 'numbers':
      case 'counters':
      case 'statistics':
      case 'statistics_block':
      case 'counter':
        return _itemList(context, data, type);
      case 'quote':
      case 'testimonial':
      case 'testimonials':
        return _quote(context, data);
      case 'faq':
      case 'faq_block':
      case 'accordion':
      case 'accordion_block':
        return _expandableItems(context, data);
      case 'video':
      case 'video_block':
        return _video(context, data);
      case 'cta':
      case 'cta_block':
      case 'call_to_action':
      case 'button':
      case 'button_block':
        return _callToAction(context, data);
      case 'contacts':
      case 'contacts_block':
      case 'contact':
        return _contacts(context, data);
      case 'table':
      case 'table_block':
        return _table(context, data);
      case 'map':
      case 'map_block':
        return _map(context, data);
      case 'banner':
        return _callToAction(context, data);
      case 'promo':
        return _promo(context, data);
      // Фактические типы блоков конструктора сайта (landing):
      // рендерим теми же виджетами, что и близкие по смыслу типы,
      // чтобы блок не терял заголовок/элементы в fallback.
      case 'intro':
      case 'bg_text':
      case 'photo_text':
      case 'info_photo':
      case 'info_accent':
        return _hero(context, data);
      case 'title_desc':
        return _titleText(context, data);
      case 'bg_text_counter':
        return _photoCounter(context, data);
      case 'tiles':
      case 'steps_new':
      case 'photo_desc_row':
      case 'tabs':
      case 'color_slider':
        return _itemList(context, data, type);
      case 'services_pro':
        return _servicesPro(context, data);
      case 'two_photos':
      case 'logos':
        return _gallery(context, data);
      case 'ext_int_slider':
        return _gallery(context, {
          'title': data['title'],
          'text': data['text'],
          'images': [
            ..._rawItems(data, const ['exterior']),
            ..._rawItems(data, const ['interior']),
          ],
        });
      case 'accent':
        return _textList(context, data);
      case 'full_photo':
        return _image(context, data);
      case 'faq_new':
        return _expandableItems(context, data);
      case 'contacts_map':
      case 'contacts_photo':
        return _contacts(context, data);
      case 'form':
        return _formBlock(context, data);
      default:
        return _fallback(context, data);
    }
  }

  Widget renderHtml(BuildContext context, String html, {Color? color}) =>
      SitePageHtml(
        html: html,
        color: color,
        onTapUrl: (url) => const AppLinkHandler().open(context, url),
      );

  /// Тип нативной заявки из данных блока. На сайте поле называется
  /// `ticket_type_id`; принимаем также camelCase-вариант и строковое
  /// число. Пустое/невалидное значение означает «тип блоком не задан»:
  /// форма тогда работает как раньше (тип по умолчанию в самой форме).
  int? _ticketTypeId(Map<String, dynamic> data) {
    final value = data['ticket_type_id'] ?? data['ticketTypeId'];
    final parsed = switch (value) {
      int value => value,
      num value => value.toInt(),
      String value => int.tryParse(value.trim()),
      _ => null,
    };
    return parsed != null && parsed > 0 ? parsed : null;
  }

  void _openNativeForm(BuildContext context, {int? ticketTypeId}) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ServiceAppointmentPage(ticketTypeId: ticketTypeId),
      ),
    );
  }

  /// Ключ размещения формы, если блок его несёт
  /// (`form_placement` / `placement_key`). Живые блоки ключа пока
  /// не несут — тогда форма нативная, как раньше.
  String? _placementKey(Map<String, dynamic> data) {
    final value = data['form_placement'] ?? data['placement_key'];
    final key = value?.toString().trim();
    return key == null || key.isEmpty ? null : key;
  }

  Widget _hero(BuildContext context, Map<String, dynamic> data) {
    final image = const SitePageUrlResolver().resolveImage(_imageFrom(data));
    final title = _firstString(data, ['title', 'heading', 'name']);
    final subtitle = _firstString(data, ['subtitle', 'description', 'text']);
    final modalText = _firstString(data, ['modal_button_text']);
    final promoText = _firstString(data, ['promo_text']);
    final importantText = _firstString(data, ['important_text']);
    final tiles = _rawItems(data, const ['tiles']);
    final buttons = _rawItems(data, const ['buttons']);
    final hasButtonText = _firstString(data, ['button_text']) != null;
    final hasTicketButton =
        modalText == null && !hasButtonText && _ticketTypeId(data) != null;
    if (image == null &&
        title == null &&
        subtitle == null &&
        promoText == null &&
        importantText == null &&
        tiles.isEmpty &&
        buttons.isEmpty &&
        !hasButtonText &&
        modalText == null &&
        !hasTicketButton) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          // Если фоновая картинка не загрузится, под белым текстом
          // останется тёмный фон, а не светлый surface.
          color: image == null
              ? Theme.of(context).colorScheme.surfaceContainerHighest
              : const Color(0xFF333333),
          borderRadius: BorderRadius.circular(16),
          image: image == null || _isSvgUrl(image)
              ? null
              : DecorationImage(
                  image: CachedNetworkImageProvider(image),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withValues(alpha: 0.4),
                    BlendMode.darken,
                  ),
                ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null)
              renderHtml(
                context,
                title,
                color: image == null ? null : Colors.white,
              ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              renderHtml(
                context,
                subtitle,
                color: image == null ? null : Colors.white,
              ),
            ],
            for (final button in buttons)
              if (button is Map<String, dynamic>) _heroButton(context, button),
            if (_firstString(data, ['button_text']) != null)
              _heroButton(context, {
                ...data,
                'text': data['button_text'],
                'link': data['button_link'],
              }),
            if (promoText != null) ...[
              const SizedBox(height: 12),
              renderHtml(
                context,
                promoText,
                color: image == null ? null : Colors.white,
              ),
            ],
            for (final tile in tiles)
              if (tile is Map<String, dynamic> &&
                  _firstString(tile, const ['text', 'title']) != null) ...[
                const SizedBox(height: 8),
                renderHtml(
                  context,
                  _firstString(tile, const ['text', 'title'])!,
                  color: image == null ? null : Colors.white,
                ),
              ],
            if (importantText != null) ...[
              const SizedBox(height: 12),
              renderHtml(
                context,
                importantText,
                color: image == null ? null : Colors.white,
              ),
            ],
            if (modalText != null || hasTicketButton)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: FilledButton(
                  style: DialogActionButtonStyle.primaryFilled,
                  onPressed: () => _openNativeForm(
                    context,
                    ticketTypeId: _ticketTypeId(data),
                  ),
                  child: Text(modalText ?? 'Записаться'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _heroButton(BuildContext context, Map<String, dynamic> data) {
    final label = _firstString(data, const ['text', 'title', 'label']);
    final link = _firstString(data, const ['link', 'url', 'href']);
    if (label == null) return const SizedBox.shrink();
    // Кнопка-модалка (kind modal/form/ticket) или кнопка без ссылки, но
    // с типом заявки открывает нативную форму, а не остаётся disabled.
    final kind = _firstString(data, const ['kind', 'type'])?.toLowerCase();
    final ticketTypeId = _ticketTypeId(data);
    final isModal =
        kind != null &&
        (kind.contains('modal') ||
            kind.contains('form') ||
            kind.contains('ticket'));
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: FilledButton(
        style: DialogActionButtonStyle.primaryFilled,
        onPressed: isModal || (link == null && ticketTypeId != null)
            ? () => _openNativeForm(context, ticketTypeId: ticketTypeId)
            : link == null
            ? null
            : () => const AppLinkHandler().open(context, link),
        child: Text(label),
      ),
    );
  }

  Widget _servicesList(BuildContext context, Map<String, dynamic> data) {
    final items = _rawItems(data, const ['items']);
    final title = _firstString(data, const ['title']);
    final intro = _firstString(data, const ['intro']);
    final afterText = _firstString(data, const ['after_text', 'afterText']);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          if (intro != null) renderHtml(context, intro),
          for (final item in items) _itemCard(context, item, compact: false),
          if (afterText != null) renderHtml(context, afterText),
        ],
      ),
    );
  }

  Widget _contactCard(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'head_title']);
    final headText = _firstString(data, const ['head_text']);
    final logo = const SitePageUrlResolver().resolveImage(
      _firstString(data, const ['logo', 'contact_logo']),
    );
    final address = _firstString(data, const ['address']);
    final phone = _firstString(data, const ['phone']);
    final email = _firstString(data, const ['email']);
    final items = _rawItems(data, const ['items']);
    final photos = _rawItems(data, const ['photos']);
    final note = _firstString(data, const ['note']);
    final ctaText = _firstString(data, const ['cta_text']);
    final ctaLink = _firstString(data, const ['cta_link']);
    final ctaKind = _firstString(data, const ['cta_kind'])?.toLowerCase();
    final mapUm = _firstString(data, const ['map_um']);
    final mapUrl = _firstString(data, const ['map_url']);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        color: const Color(0xFFFAFAFA),
        surfaceTintColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (logo != null)
                _blockNetworkImage(
                  imageUrl: logo,
                  height: 72,
                  fit: BoxFit.contain,
                  errorWidget: (_, _, _) => const SizedBox.shrink(),
                ),
              if (title != null) renderHtml(context, title),
              if (headText != null) renderHtml(context, headText),
              if (address != null) _contactLine(context, address, 'pin'),
              if (phone != null) _contactLine(context, phone, 'phone'),
              if (email != null) _contactLine(context, email, 'email'),
              for (final item in items)
                if (item is Map<String, dynamic>)
                  for (final line in _rawItems(item, const ['lines']))
                    if (line is String)
                      _contactLine(
                        context,
                        line,
                        _firstString(item, const ['icon']),
                      ),
              if (note != null) renderHtml(context, note),
              if (photos.isNotEmpty) _gallery(context, {'photos': photos}),
              if (ctaText != null)
                FilledButton(
                  style: DialogActionButtonStyle.primaryFilled,
                  onPressed:
                      ctaLink == null ||
                          ctaLink.isEmpty ||
                          ctaKind?.contains('modal') == true
                      ? () => _openNativeForm(
                          context,
                          ticketTypeId: _ticketTypeId(data),
                        )
                      : () => const AppLinkHandler().open(context, ctaLink),
                  child: Text(ctaText),
                ),
              if ((mapUm?.isNotEmpty ?? false) || mapUrl != null)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.map_outlined),
                  title: const Text('Открыть карту'),
                  onTap: () => const AppLinkHandler().open(
                    context,
                    mapUrl ??
                        'https://yandex.com/map-widget/v1/?um=constructor%3A$mapUm&source=constructor',
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactLine(BuildContext context, String line, String? iconName) {
    final icon = switch (iconName?.toLowerCase()) {
      'phone' => Icons.phone_outlined,
      'email' => Icons.email_outlined,
      'pin' || 'map' => Icons.location_on_outlined,
      'clock' => Icons.schedule_outlined,
      _ => Icons.info_outline,
    };
    final phone = RegExp(r'\+?[\d][\d\s().-]{5,}').firstMatch(line)?.group(0);
    final email = RegExp(r'[\w.+-]+@[\w.-]+\.[A-Za-z]{2,}')
        .firstMatch(line)
        ?.group(0);
    final uri = email != null
        ? Uri(scheme: 'mailto', path: email).toString()
        : phone != null
        ? Uri(scheme: 'tel', path: phone).toString()
        : null;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(line),
      onTap: uri == null
          ? null
          : () => const AppLinkHandler().open(context, uri),
    );
  }

  Widget _brandStrip(BuildContext context, Map<String, dynamic> data) {
    final items = _rawItems(data, const ['items', 'brands', 'logos']);
    if (items.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 92,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          for (final item in items)
            if (item is String)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: _blockNetworkImage(
                  imageUrl:
                      const SitePageUrlResolver().resolveImage(item) ?? item,
                  width: 120,
                  fit: BoxFit.contain,
                  errorWidget: (_, _, _) => const SizedBox(width: 120),
                ),
              )
            else if (item is Map<String, dynamic>)
              _brandLogo(context, item),
        ],
      ),
    );
  }

  Widget _brandLogo(BuildContext context, Map<String, dynamic> data) {
    final image = const SitePageUrlResolver().resolveImage(_imageFrom(data));
    final name = _firstString(data, const ['name', 'title', 'text']);
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: SizedBox(
        width: 120,
        child: image == null
            ? Center(child: Text(name ?? ''))
            : _blockNetworkImage(
                imageUrl: image,
                fit: BoxFit.contain,
                errorWidget: (_, _, _) => Center(child: Text(name ?? '')),
              ),
      ),
    );
  }

  Widget _photoCounter(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading']);
    final subtitle = _firstString(data, const ['subtitle', 'text']);
    final image = _imageFrom(data);
    final counters = _rawItems(data, const ['counters', 'items', 'statistics']);
    final imageWidget = image == null
        ? const SizedBox.shrink()
        : _image(context, {'image': image});
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null || subtitle != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) renderHtml(context, title),
                if (subtitle != null) renderHtml(context, subtitle),
              ],
            ),
          ),
        imageWidget,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final counter in counters)
                if (counter is Map<String, dynamic>)
                  _counterCard(context, counter),
            ],
          ),
        ),
      ],
    );
  }

  Widget _counterCard(BuildContext context, Map<String, dynamic> data) {
    final value = _firstString(data, const ['count', 'value', 'number']);
    final label = _firstString(data, const ['title', 'label', 'text', 'name', 'caption']);
    return SizedBox(
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (value != null)
            Text(value, style: Theme.of(context).textTheme.headlineSmall),
          if (label != null) renderHtml(context, label),
        ],
      ),
    );
  }

  Widget _photoCards(BuildContext context, Map<String, dynamic> data) {
    final items = _rawItems(data, const ['items']);
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final item in items)
            if (item is Map<String, dynamic>)
              SizedBox(width: 160, child: _itemCard(context, item)),
        ],
      ),
    );
  }

  Widget _photoList(BuildContext context, Map<String, dynamic> data) {
    final items = _rawItems(data, const ['items']);
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [for (final item in items) _itemCard(context, item)],
      ),
    );
  }

  Widget _textPhone(BuildContext context, Map<String, dynamic> data) {
    final text = _firstString(data, const ['text']);
    final phone = _firstString(data, const ['phone_href', 'phone']);
    final label = _firstString(data, const ['phone_label']) ?? phone;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (text != null) renderHtml(context, text),
          if (phone != null && label != null)
            TextButton.icon(
              onPressed: () => const AppLinkHandler().open(
                context,
                phone.startsWith('tel:') ? phone : 'tel:$phone',
              ),
              icon: const Icon(Icons.phone_outlined),
              label: Text(label),
            ),
        ],
      ),
    );
  }

  Widget _linkTile(BuildContext context, Map<String, dynamic> item) {
    final label = _firstString(item, const ['text', 'title', 'name']);
    final link = _firstString(item, const ['link', 'url', 'href']);
    final download = _firstString(item, const ['download']);
    if (label == null && link == null) return const SizedBox.shrink();
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: renderHtml(context, label ?? link ?? ''),
      subtitle: download == null || download == label
          ? null
          : Text(download),
      trailing: link == null ? null : const Icon(Icons.chevron_right),
      onTap: link == null
          ? null
          : () => const AppLinkHandler().open(context, link),
    );
  }

  Widget _linksList(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading']);
    final items = _rawItems(data, const ['items', 'links'])
        .whereType<Map<String, dynamic>>()
        .where(
          (item) =>
              _firstString(item, const ['text', 'title', 'name']) != null ||
              _firstString(item, const ['link', 'url', 'href']) != null,
        )
        .toList();
    if (title == null && items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          for (final item in items) _linkTile(context, item),
        ],
      ),
    );
  }

  Widget _linksAccordion(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading', 'name']);
    final groups = _rawItems(data, const ['groups'])
        .whereType<Map<String, dynamic>>()
        .toList();
    if (title == null && groups.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          for (final group in groups)
            ExpansionTile(
              title: renderHtml(
                context,
                _firstString(group, const ['title', 'name', 'text']) ?? '',
              ),
              children: [
                for (final link in _rawItems(group, const ['items', 'links']))
                  if (link is Map<String, dynamic>) _linkTile(context, link),
                for (final subgroup in _rawItems(group, const ['subgroups']))
                  if (subgroup is Map<String, dynamic>) ...[
                    if (_firstString(subgroup, const [
                          'title',
                          'name',
                          'text',
                        ]) !=
                        null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: renderHtml(
                            context,
                            _firstString(subgroup, const [
                              'title',
                              'name',
                              'text',
                            ])!,
                          ),
                        ),
                      ),
                    for (final link in _rawItems(subgroup, const [
                      'items',
                      'links',
                    ]))
                      if (link is Map<String, dynamic>)
                        Padding(
                          padding: const EdgeInsets.only(left: 16),
                          child: _linkTile(context, link),
                        ),
                  ],
              ],
            ),
        ],
      ),
    );
  }

  Widget _titleText(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title']);
    final text = _firstString(data, const ['text', 'html']);
    if (title == null && text == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          if (text != null) renderHtml(context, text),
        ],
      ),
    );
  }

  Widget _iconCards(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading']);
    final items = _rawItems(data, const ['items']);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final item in items)
                if (item is Map<String, dynamic> && !_isEmptyItem(item))
                  SizedBox(
                    width: 160,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(_iconFor(_firstString(item, const ['icon']))),
                            if (_firstString(item, const ['title', 'name']) !=
                                null)
                              renderHtml(
                                context,
                                _firstString(item, const ['title', 'name'])!,
                              ),
                            if (_firstString(item, const [
                                  'text',
                                  'description',
                                ]) !=
                                null)
                              renderHtml(
                                context,
                                _firstString(item, const [
                                  'text',
                                  'description',
                                ])!,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _text(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading']);
    final value = _firstString(data, [
      'html',
      'content',
      'text',
      'description',
      'body',
      'value',
    ]);
    if (value == null) return _fallback(context, data);
    if (title == null) return renderHtml(context, value);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: renderHtml(context, title),
        ),
        renderHtml(context, value),
      ],
    );
  }

  Widget _image(BuildContext context, Map<String, dynamic> data) {
    final imageUrl = const SitePageUrlResolver().resolveImage(_imageFrom(data));
    final title = _firstString(data, const ['title', 'heading', 'caption']);
    if (imageUrl == null) {
      return title == null
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: renderHtml(context, title),
            );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            renderHtml(context, title),
            const SizedBox(height: 8),
          ],
          _maybeFullscreenImage(
        imageUrl,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: _blockNetworkImage(
            imageUrl: imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (_, _) => const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (_, _, _) => const SizedBox(
              height: 120,
              child: Center(child: Icon(Icons.image_not_supported_outlined)),
            ),
          ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gallery(BuildContext context, Map<String, dynamic> data) {
    final images =
        _rawItems(data, const [
              'images',
              'photos',
              'gallery',
              'gallery_images',
              'slides',
              'items',
            ])
            .map((item) {
              if (item is String) return item;
              if (item is Map<String, dynamic>) {
                return _imageFrom(item);
              }
              return null;
            })
            .whereType<String>()
            .map(const SitePageUrlResolver().resolveImage)
            .whereType<String>()
            .toList();
    final title = _firstString(data, const ['title', 'heading', 'name']);
    final text = _firstString(data, const ['text', 'description']);
    if (images.isEmpty && title == null && text == null) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null || text != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) renderHtml(context, title),
                if (text != null) renderHtml(context, text),
              ],
            ),
          ),
        if (images.isNotEmpty)
          SizedBox(
            height: 280,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: PhotoCarouselWidget(
                images: images,
                enableFullscreen: true,
              ),
            ),
          ),
      ],
    );
  }

  Widget _itemList(
    BuildContext context,
    Map<String, dynamic> data,
    String type,
  ) {
    final title = _firstString(data, ['title', 'heading', 'name']);
    // Вводный текст блока (services/tiles/steps_new): раньше терялся.
    final introText = _firstString(data, const ['text']);
    final showPhotos = _boolValue(data['show_photos']) != false;
    // tiles: нумерация только при show_numbers; steps_new — всегда.
    final numbered =
        type == 'steps_new' || _boolValue(data['show_numbers']) == true;
    final items = _rawItems(data, const [
          'items',
          'cards',
          'features',
          'services',
          'advantages',
          'steps',
          'numbers',
          'statistics',
          'counters',
          'benefits',
          'contacts',
          'list',
        ])
        .where((item) => !_isEmptyItem(item, showImage: showPhotos))
        .toList();
    if (items.isEmpty && introText != null && title == null) {
      return _text(context, data);
    }
    final promoTitle = _firstString(data, const ['promo_title']);
    final promoText = _firstString(data, const ['promo_text']);
    final finalText = _firstString(data, const ['final_text']);
    // steps_new: картинка самого блока, если задана.
    final blockImage = type == 'steps_new' ? _imageFrom(data) : null;

    if (items.isEmpty &&
        title == null &&
        introText == null &&
        promoTitle == null &&
        promoText == null &&
        finalText == null &&
        blockImage == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            renderHtml(context, title),
            const SizedBox(height: 8),
          ],
          if (introText != null) ...[
            renderHtml(context, introText),
            const SizedBox(height: 8),
          ],
          if (blockImage != null) _image(context, {'image': blockImage}),
          for (var index = 0; index < items.length; index++)
            _itemCard(
              context,
              items[index],
              compact: type == 'numbers',
              showImage: showPhotos,
              number: numbered ? index + 1 : null,
            ),
          if (promoTitle != null) renderHtml(context, promoTitle),
          if (promoText != null) renderHtml(context, promoText),
          if (finalText != null) renderHtml(context, finalText),
        ],
      ),
    );
  }

  bool _isEmptyItem(Object? rawItem, {bool showImage = true}) {
    if (rawItem is String) return rawItem.trim().isEmpty;
    if (rawItem is! Map<String, dynamic>) return rawItem == null;
    return _firstString(rawItem, const [
              'title',
              'name',
              'heading',
              'question',
              'color_name',
            ]) ==
            null &&
        _firstString(rawItem, const [
              'text',
              'description',
              'content',
              'answer',
              'value',
              'caption',
            ]) ==
            null &&
        (!showImage || _imageFrom(rawItem) == null) &&
        _firstString(rawItem, const ['url', 'link', 'href']) == null;
  }

  Widget _itemCard(
    BuildContext context,
    Object? rawItem, {
    bool compact = false,
    bool showImage = true,
    int? number,
  }) {
    final item = rawItem is Map<String, dynamic>
        ? rawItem
        : <String, dynamic>{'text': rawItem?.toString() ?? ''};
    final title = _firstString(item, [
      'title',
      'name',
      'heading',
      'question',
      'color_name',
    ]);
    final text = _firstString(item, [
      'text',
      'description',
      'content',
      'answer',
      'value',
      'caption',
    ]);
    final image = showImage
        ? const SitePageUrlResolver().resolveImage(_imageFrom(item))
        : null;
    final link = _firstString(item, ['url', 'link', 'href']);
    if (title == null && text == null && image == null && link == null) {
      return const SizedBox.shrink();
    }

    final child = Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: const Color(0xFFFAFAFA),
      surfaceTintColor: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: link == null
            ? null
            : () => const AppLinkHandler().open(context, link),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (number != null) ...[
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE5E9FF),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$number',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              if (!compact && image != null) ...[
                _maybeFullscreenImage(
                  image,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: _blockNetworkImage(
                      imageUrl: image,
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) =>
                          const SizedBox(width: 72, height: 72),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title != null) renderHtml(context, title),
                    if (text != null) ...[
                      if (title != null) const SizedBox(height: 4),
                      renderHtml(context, text),
                    ],
                  ],
                ),
              ),
              if (link != null) const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );

    return child;
  }

  Widget _quote(BuildContext context, Map<String, dynamic> data) {
    final quote = _firstString(data, [
      'quote',
      'text',
      'content',
      'description',
    ]);
    final author = _firstString(data, ['author', 'name', 'caption']);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (quote != null) renderHtml(context, quote),
              if (author != null) ...[
                const SizedBox(height: 8),
                Text(author, style: Theme.of(context).textTheme.bodySmall),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _expandableItems(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, ['title', 'heading', 'name']);
    final items = _rawItems(data, const [
      'items',
      'questions',
      'faqs',
      'accordion',
      'rows',
    ]).where((item) => !_isEmptyItem(item)).toList();
    if (items.isEmpty && title == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: renderHtml(context, title),
            ),
          for (final rawItem in items)
            Builder(
              builder: (context) {
                final item = rawItem is Map<String, dynamic>
                    ? rawItem
                    : <String, dynamic>{'title': rawItem.toString()};
                final question = _firstString(item, [
                  'question',
                  'title',
                  'name',
                  'label',
                ]);
                final answer = _firstString(item, [
                  'answer',
                  'text',
                  'content',
                  'description',
                ]);
                return ExpansionTile(
                  title: question == null
                      ? const SizedBox.shrink()
                      : renderHtml(context, question),
                  children: [
                    if (answer != null)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: renderHtml(context, answer),
                      ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _video(BuildContext context, Map<String, dynamic> data) {
    final link = _firstString(data, [
      'url',
      'video_url',
      'youtube_url',
      'src',
      'link',
    ]);
    final title = _firstString(data, ['title', 'heading', 'name']);
    if (link == null) return _fallback(context, data);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: OutlinedButton.icon(
        onPressed: () => const AppLinkHandler().open(context, link),
        icon: const Icon(Icons.play_circle_outline),
        label: Text(title ?? 'Смотреть видео'),
      ),
    );
  }

  Widget _callToAction(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, ['title', 'heading', 'text', 'content']);
    final label = _firstString(data, ['button_text', 'label', 'button']);
    final link = _firstString(data, ['url', 'link', 'href', 'button_url']);
    if (title == null && label == null) return _fallback(context, data);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          if (label != null)
            FilledButton(
              style: DialogActionButtonStyle.primaryFilled,
              onPressed: link != null
                  ? () => const AppLinkHandler().open(context, link)
                  : _ticketTypeId(data) != null
                  ? () => _openNativeForm(
                      context,
                      ticketTypeId: _ticketTypeId(data),
                    )
                  : null,
              child: Text(label),
            ),
        ],
      ),
    );
  }

  /// promo: title + text + image/images + links кнопками.
  /// Живые поля блока: text, image, images[],
  /// links[{name, link_type, link_target}] — раньше рендерился
  /// только заголовок.
  Widget _promo(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading', 'name']);
    final text = _firstString(data, const ['text', 'description']);
    final images = <String>[
      if (_imageFrom(data) != null) _imageFrom(data)!,
      for (final item in _rawItems(data, const ['images']))
        if (item is String && item.trim().isNotEmpty)
          item
        else if (item is Map<String, dynamic> && _imageFrom(item) != null)
          _imageFrom(item)!,
    ];
    final links = _rawItems(data, const ['links', 'buttons'])
        .whereType<Map<String, dynamic>>()
        .toList();
    if (title == null && text == null && images.isEmpty && links.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          if (text != null) ...[
            const SizedBox(height: 8),
            renderHtml(context, text),
          ],
          if (images.length == 1)
            _image(context, {'image': images.first})
          else if (images.length > 1)
            _gallery(context, {'images': images}),
          if (links.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final link in links)
                  _promoLinkButton(
                    context,
                    link,
                    fallbackTicketTypeId: _ticketTypeId(data),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _promoLinkButton(
    BuildContext context,
    Map<String, dynamic> link, {
    int? fallbackTicketTypeId,
  }) {
    final label = _firstString(link, const ['name', 'text', 'title', 'label']);
    final target = _firstString(link, const [
      'link_target',
      'link',
      'url',
      'href',
    ]);
    final linkType = _firstString(link, const ['link_type', 'type'])
        ?.toLowerCase();
    if (label == null && target == null) return const SizedBox.shrink();
    final isModal =
        linkType != null &&
        (linkType.contains('modal') ||
            linkType.contains('form') ||
            linkType.contains('ticket'));
    final resolvedTarget = target == null
        ? null
        : linkType != null &&
                (linkType.contains('phone') || linkType.contains('tel')) &&
                !target.startsWith('tel:')
            ? 'tel:$target'
            : linkType != null &&
                    (linkType.contains('mail') ||
                        linkType.contains('email')) &&
                    !target.startsWith('mailto:')
                ? 'mailto:$target'
                : target;
    return FilledButton(
      style: DialogActionButtonStyle.primaryFilled,
      onPressed: isModal
          ? () => _openNativeForm(
              context,
              // Тип может быть закодирован числом в link_target.
              ticketTypeId:
                  _ticketTypeId(link) ??
                  int.tryParse(target?.trim() ?? '') ??
                  fallbackTicketTypeId,
            )
          : resolvedTarget == null
              ? null
              : () => const AppLinkHandler().open(context, resolvedTarget),
      child: Text(label ?? 'Подробнее'),
    );
  }

  Widget _contacts(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading', 'name']);
    final subtitle = _firstString(data, const ['subtitle']);
    final text = _firstString(data, const ['text', 'note']);
    final image = const SitePageUrlResolver().resolveImage(
      _firstString(data, const ['photo', 'image']),
    );
    final logo = const SitePageUrlResolver().resolveImage(
      _firstString(data, const ['logo']),
    );
    final mapLink = _mapFrameSrc(data['map_frame']);
    final ticketTypeId = _ticketTypeId(data);

    String? phoneLink(String value) {
      final match = RegExp(r'\+?\d[\d\s()\-]{2,}\d').firstMatch(value);
      if (match == null) return null;
      final number = match.group(0)!.replaceAll(RegExp(r'[^\d+]'), '');
      return number.isEmpty ? null : 'tel:$number';
    }

    String? emailLink(String value) {
      final match = RegExp(
        r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}',
      ).firstMatch(value);
      return match == null ? null : 'mailto:${match.group(0)}';
    }

    final rows = <Widget>[];
    void addRow(String label, String? value, {String? link}) {
      if (value == null) return;
      rows.add(
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(label),
          subtitle: Text(value),
          onTap: link == null
              ? null
              : () => const AppLinkHandler().open(context, link),
        ),
      );
    }

    addRow('Адрес', _firstString(data, const ['address']));
    final phoneValues = <String>[
      for (final phone in _rawItems(data, const ['phones']))
        if (phone?.toString().trim().isNotEmpty == true)
          phone.toString().trim(),
    ];
    for (final value in phoneValues) {
      addRow('Телефон', value, link: phoneLink(value));
    }
    final contact = _firstString(data, const ['contact', 'phone']);
    addRow('Контакты', contact, link: contact == null ? null : phoneLink(contact));
    final shortNumber = _firstString(data, const ['short_number']);
    // Не дублируем короткий номер, если он уже есть среди phones
    // (например, строкой «Короткий номер: 7791»).
    final shortDigits = shortNumber?.replaceAll(RegExp(r'\D'), '');
    final shortAlreadyListed =
        shortDigits != null &&
        shortDigits.isNotEmpty &&
        phoneValues.any(
          (value) => value.replaceAll(RegExp(r'\D'), '').contains(shortDigits),
        );
    if (!shortAlreadyListed) {
      // В short_number на живых страницах бывает и полный телефон.
      addRow(
        (shortDigits?.length ?? 0) > 5 ? 'Телефон' : 'Короткий номер',
        shortNumber,
        link: shortNumber == null ? null : phoneLink(shortNumber),
      );
    }
    for (final email in _rawItems(data, const ['emails'])) {
      final value = email?.toString().trim();
      if (value != null && value.isNotEmpty) {
        addRow('Email', value, link: emailLink(value));
      }
    }
    final email = _firstString(data, const ['email']);
    addRow('Email', email, link: email == null ? null : emailLink(email));
    addRow(
      'Время работы',
      _firstString(data, const ['work_time', 'working_hours']),
    );

    if (title == null &&
        subtitle == null &&
        text == null &&
        rows.isEmpty &&
        image == null &&
        logo == null &&
        mapLink == null &&
        ticketTypeId == null) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Text(title, style: Theme.of(context).textTheme.titleLarge),
          if (subtitle != null)
            Text(subtitle, style: Theme.of(context).textTheme.titleMedium),
          if (logo != null) ...[
            const SizedBox(height: 12),
            _blockNetworkImage(
              imageUrl: logo,
              height: 72,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
              errorWidget: (_, _, _) => const SizedBox.shrink(),
            ),
          ],
          if (image != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: _blockNetworkImage(
                imageUrl: image,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          ],
          if (text != null) ...[
            const SizedBox(height: 12),
            renderHtml(context, text),
          ],
          ...rows,
          if (ticketTypeId != null) ...[
            const SizedBox(height: 12),
            FilledButton(
              style: DialogActionButtonStyle.primaryFilled,
              onPressed: () =>
                  _openNativeForm(context, ticketTypeId: ticketTypeId),
              child: const Text('Оставить заявку'),
            ),
          ],
          if (mapLink != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.map_outlined),
              title: const Text('Открыть карту'),
              trailing: const Icon(Icons.open_in_new),
              onTap: () => const AppLinkHandler().open(context, mapLink),
            ),
        ],
      ),
    );
  }

  Widget _table(BuildContext context, Map<String, dynamic> data) {
    final rows = _rawItems(data, const ['rows', 'items', 'data']);
    if (rows.isEmpty) return _text(context, data);
    final title = _firstString(data, const ['title', 'heading', 'name']);
    // Table требует одинаковое число ячеек: неровные строки дополняем
    // пустыми, null не печатаем текстом «null».
    final parsedRows = rows.map((row) {
      final values = row is List
          ? row
          : row is Map<String, dynamic>
          ? row.values.toList()
          : [row];
      return values.map((value) => value?.toString() ?? '').toList();
    }).toList();
    final columnCount = parsedRows.fold<int>(
      0,
      (max, row) => row.length > max ? row.length : max,
    );
    if (columnCount == 0) return _text(context, data);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          Table(
            border: TableBorder.all(color: Theme.of(context).dividerColor),
            children: parsedRows.map((values) {
              final padded = [
                ...values,
                for (var i = values.length; i < columnCount; i++) '',
              ];
              return TableRow(
                children: padded
                    .map(
                      (value) => Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(value),
                      ),
                    )
                    .toList(),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _map(BuildContext context, Map<String, dynamic> data) {
    final address = _firstString(data, [
      'address',
      'title',
      'text',
      'description',
    ]);
    final link =
        _firstString(data, ['url', 'map_url', 'link', 'href']) ??
        _mapFrameSrc(data['map_frame']);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.location_on_outlined),
          title: Text(address ?? 'На карте'),
          trailing: link == null ? null : const Icon(Icons.open_in_new),
          onTap: link == null
              ? null
              : () => const AppLinkHandler().open(context, link),
        ),
      ),
    );
  }

  IconData _iconFor(String? value) => switch (value?.toLowerCase()) {
    'phone' || 'call' => Icons.phone_outlined,
    'email' || 'mail' => Icons.email_outlined,
    'pin' || 'location' || 'map' => Icons.location_on_outlined,
    'clock' || 'time' => Icons.schedule_outlined,
    'car' || 'auto' => Icons.directions_car_outlined,
    'check' || 'done' => Icons.check_circle_outline,
    'star' => Icons.star_outline,
    _ => Icons.info_outline,
  };

  /// services_pro: rows[].cards[] — плоский список карточек.
  Widget _servicesPro(BuildContext context, Map<String, dynamic> data) {
    final cards = <Object?>[
      for (final row in _rawItems(data, const ['rows']))
        if (row is Map<String, dynamic>)
          ..._rawItems(row, const ['cards']),
    ];
    if (cards.isEmpty) return _fallback(context, data);
    return _itemList(context, {...data, 'items': cards}, 'services_pro');
  }

  /// accent: texts[] — абзацы акцентного блока.
  Widget _textList(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading']);
    final texts = _rawItems(data, const ['texts'])
        .whereType<String>()
        .where((text) => text.trim().isNotEmpty)
        .toList();
    if (texts.isEmpty) return _fallback(context, data);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          for (final text in texts) renderHtml(context, text),
        ],
      ),
    );
  }

  /// form: нативная форма приложения, как кнопка формы на сайте.
  /// `ticket_type_id` блока пробрасываем в форму: при отправке он
  /// уйдёт в API полем `type` создания заявки. Если типа в блоке нет,
  /// форма сохраняет прежнее поведение (тип по умолчанию).
  Widget _formBlock(BuildContext context, Map<String, dynamic> data) {
    final title = _firstString(data, const ['title', 'heading']);
    final text = _firstString(data, const [
      'text',
      'subtitle',
      'description',
    ]);
    final label =
        _firstString(data, const ['button_text', 'button_label', 'label']) ??
        'Оставить заявку';
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) renderHtml(context, title),
          if (text != null) ...[
            const SizedBox(height: 8),
            renderHtml(context, text),
          ],
          const SizedBox(height: 12),
          if (_placementKey(data) case final placementKey?)
            FormPlacementVisibility(
              placementKey: placementKey,
              child: FilledButton(
                style: DialogActionButtonStyle.primaryFilled,
                onPressed: () => openFormPlacement(
                  context,
                  key: placementKey,
                  nativeBuilder: (_) => ServiceAppointmentPage(
                    ticketTypeId: _ticketTypeId(data),
                    placementKey: placementKey,
                  ),
                ),
                child: Text(label),
              ),
            )
          else
            FilledButton(
              style: DialogActionButtonStyle.primaryFilled,
              onPressed: () => _openNativeForm(
                context,
                ticketTypeId: _ticketTypeId(data),
              ),
              child: Text(label),
            ),
        ],
      ),
    );
  }

  Widget _fallback(BuildContext context, Map<String, dynamic> data) {
    final text = _firstString(data, [
      'html',
      'content',
      'text',
      'description',
      'body',
      'html_content',
      'body_html',
      'description_html',
    ]);
    final image = _imageFrom(data);
    final fallbackTitle = _firstString(data, const [
      'title',
      'heading',
      'name',
    ]);
    if (image != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (fallbackTitle != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: renderHtml(context, fallbackTitle),
            ),
          _image(context, {'image': image, 'alt': data['alt']}),
          if (text != null) renderHtml(context, text),
        ],
      );
    }
    if (text != null) {
      if (fallbackTitle == null) return renderHtml(context, text);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: renderHtml(context, fallbackTitle),
          ),
          renderHtml(context, text),
        ],
      );
    }
    final items = _rawItems(data, const [
      'items',
      'cards',
      'list',
      'features',
      'services',
      'advantages',
      'benefits',
      'questions',
      'rows',
    ]);
    if (items.isNotEmpty) return _itemList(context, data, 'cards');
    final title = _firstString(data, const ['title', 'heading', 'name']);
    if (title != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: renderHtml(context, title),
      );
    }
    if (_firstString(data, ['button_text', 'button_label']) != null) {
      return _callToAction(context, data);
    }
    if (_firstString(data, ['video_url', 'youtube_url']) != null) {
      return _video(context, data);
    }
    if (_firstString(data, ['question']) != null) {
      return _expandableItems(context, data);
    }
    return const SizedBox.shrink();
  }

  /// Толерантный bool из данных блока: true/1/'1'/'true' (любой
  /// регистр) -> true, false/0/'0'/'false' -> false, иначе null.
  bool? _boolValue(Object? value) => switch (value) {
    bool flag => flag,
    num number => number != 0,
    String text => switch (text.trim().toLowerCase()) {
      'true' || '1' => true,
      'false' || '0' => false,
      _ => null,
    },
    _ => null,
  };

  /// Ссылка карты из map_frame: поле может быть голым URL или
  /// iframe-разметкой вида <iframe src="...">. Достаём src аккуратно,
  /// без исполнения разметки; открываем во встроенном WebView.
  String? _mapFrameSrc(Object? raw) {
    if (raw is! String) return null;
    final value = raw.trim();
    if (value.isEmpty) return null;
    String? src;
    if (!value.contains('<')) {
      src = value;
    } else {
      src =
          RegExp(r'''src\s*=\s*"([^"]+)"''').firstMatch(value)?.group(1) ??
          RegExp(r"src\s*=\s*'([^']+)'").firstMatch(value)?.group(1);
    }
    if (src == null || src.trim().isEmpty) return null;
    var link = src.trim().replaceAll('&amp;', '&');
    if (link.startsWith('//')) link = 'https:$link';
    // Только http(s): javascript:/data: и относительные пути не открываем.
    final uri = Uri.tryParse(link);
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      return null;
    }
    return link;
  }

  String _normalizeType(String type) =>
      type.trim().toLowerCase().replaceAll(RegExp(r'[\s-]+'), '_');

  String? _firstString(Map<String, dynamic> data, List<String> keys) {
    for (final key in keys) {
      final value = data[key];
      if (value is String && value.trim().isNotEmpty) return value;
      if (value is num) return value.toString();
    }
    return null;
  }

  String? _imageFrom(Map<String, dynamic> data) {
    for (final key in const [
      'image',
      'image_url',
      'image_desktop',
      'image_mobile',
      'photo',
      'img',
      'cover',
      'background',
      'file',
      'src',
      'url',
    ]) {
      final value = data[key];
      if (value is String && value.trim().isNotEmpty) return value;
      if (value is Map<String, dynamic>) {
        final nested = _firstString(value, const ['url', 'src', 'path']);
        if (nested != null) return nested;
      }
    }
    return null;
  }

  List<Object?> _rawItems(Map<String, dynamic> data, List<String> keys) {
    for (final key in keys) {
      final value = data[key];
      if (value is List) return value.cast<Object?>();
      // Laravel иногда отдаёт коллекцию объектом с числовыми ключами.
      if (value is Map) {
        final entries = value.entries.toList()
          ..sort(
            (a, b) => (int.tryParse('${a.key}') ?? 0).compareTo(
              int.tryParse('${b.key}') ?? 0,
            ),
          );
        return entries.map((entry) => entry.value).toList();
      }
    }
    return const [];
  }
}

/// SVG по расширению пути, query/fragment не мешают
/// (`logo.svg?v=2` тоже SVG).
bool _isSvgUrl(String url) {
  final path = Uri.tryParse(url)?.path ?? url;
  return path.toLowerCase().endsWith('.svg');
}

/// Картинка блока конструктора: SVG рисуется через flutter_svg
/// (CachedNetworkImage его не декодирует и показывал пустое место),
/// растр — как раньше. Размеры, fit и поведение при ошибке те же.
Widget _blockNetworkImage({
  required String imageUrl,
  double? width,
  double? height,
  BoxFit? fit,
  Alignment alignment = Alignment.center,
  Widget Function(BuildContext, String)? placeholder,
  Widget Function(BuildContext, String, Object)? errorWidget,
}) {
  if (_isSvgUrl(imageUrl)) {
    return SvgPicture.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit ?? BoxFit.contain,
      alignment: alignment,
      placeholderBuilder: placeholder == null
          ? null
          : (context) => placeholder(context, imageUrl),
      errorBuilder: (context, error, stackTrace) =>
          errorWidget?.call(context, imageUrl, error) ??
          const SizedBox.shrink(),
    );
  }
  return CachedNetworkImage(
    imageUrl: imageUrl,
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    placeholder: placeholder,
    errorWidget: errorWidget,
  );
}

/// Полноэкранный просмотр по тапу; для SVG провайдер картинки не
/// работает, поэтому SVG показывается без полноэкранного просмотра.
Widget _maybeFullscreenImage(String imageUrl, {required Widget child}) {
  if (_isSvgUrl(imageUrl)) return child;
  return FullscreenImageTap(
    imageProvider: CachedNetworkImageProvider(imageUrl),
    child: child,
  );
}
