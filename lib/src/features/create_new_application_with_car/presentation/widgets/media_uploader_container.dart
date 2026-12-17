import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';

class MediaUploaderContainer extends StatefulWidget {
  const MediaUploaderContainer({super.key, required this.onMediaChanged});

  final ValueChanged<List<XFile>> onMediaChanged;

  @override
  State<MediaUploaderContainer> createState() => _MediaUploaderContainerState();
}

class _MediaUploaderContainerState extends State<MediaUploaderContainer> {
  final ImagePicker _picker = ImagePicker();
  List<XFile> _media = [];

  Future<void> _pickMedia() async {
    try {
      final selected = await _picker.pickMultipleMedia();
      if (!mounted || selected.isEmpty) return;

      setState(() => _media = [..._media, ...selected]);
      widget.onMediaChanged(List.unmodifiable(_media));
    } on PlatformException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        AppSnackBar.error('Не удалось выбрать файлы: ${error.message}'),
      );
    }
  }

  void _removeMedia(XFile file) {
    setState(
      () => _media = _media.where((item) => item.path != file.path).toList(),
    );
    widget.onMediaChanged(List.unmodifiable(_media));
  }

  bool _isVideo(XFile file) {
    final mimeType = file.mimeType;
    if (mimeType != null) return mimeType.startsWith('video/');
    final extension = file.path.split('.').last.toLowerCase();
    return const {'mp4', 'mov', 'm4v', 'avi', 'mkv', '3gp'}.contains(extension);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _pickMedia,
            child: const DottedBorder(
              options: RoundedRectDottedBorderOptions(
                padding: EdgeInsets.all(32),
                radius: Radius.circular(8),
                color: Color(0xFF989AAB),
              ),
              child: Icon(
                Icons.add_photo_alternate_outlined,
                size: 40,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Добавьте фото и/или видео повреждений.',
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(fontWeight: FontWeight.w400),
          ),
          if (_media.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _media
                  .map(
                    (file) => _MediaPreview(
                      file: file,
                      isVideo: _isVideo(file),
                      onRemove: () => _removeMedia(file),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _MediaPreview extends StatelessWidget {
  const _MediaPreview({
    required this.file,
    required this.isVideo,
    required this.onRemove,
  });

  final XFile file;
  final bool isVideo;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 76,
                  height: 76,
                  child: isVideo
                      ? Container(
                          color: Colors.black87,
                          child: const Icon(
                            Icons.play_circle_outline,
                            color: Colors.white,
                            size: 36,
                          ),
                        )
                      : Image.file(
                          File(file.path),
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => const ColoredBox(
                            color: Color(0xFFE0E0E0),
                            child: Icon(Icons.image_not_supported_outlined),
                          ),
                        ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 28,
                    minHeight: 28,
                  ),
                  onPressed: onRemove,
                  icon: const Icon(Icons.cancel, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
          Text(
            file.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
