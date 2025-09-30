import 'package:flutter/material.dart';

/// Модель для елементу з прогресом перегляду
class ProgressItem {
  final String title;
  final String? imageUrl;
  final Color? color;
  final IconData? icon;
  final int currentEpisode;
  final int totalEpisodes;

  const ProgressItem({
    required this.title,
    required this.currentEpisode,
    required this.totalEpisodes,
    this.imageUrl,
    this.color,
    this.icon,
  });

  /// Прогрес у відсотках (0.0 - 1.0)
  double get progress =>
      totalEpisodes > 0 ? currentEpisode / totalEpisodes : 0.0;

  /// Чи завершений перегляд
  bool get isCompleted => currentEpisode >= totalEpisodes;

  /// Створити копію з оновленими значеннями
  ProgressItem copyWith({
    String? title,
    String? imageUrl,
    Color? color,
    IconData? icon,
    int? currentEpisode,
    int? totalEpisodes,
  }) {
    return ProgressItem(
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      currentEpisode: currentEpisode ?? this.currentEpisode,
      totalEpisodes: totalEpisodes ?? this.totalEpisodes,
    );
  }
}

/// Віджет для відображення одного елементу з прогресом
class ProgressItemWidget extends StatelessWidget {
  final ProgressItem item;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final VoidCallback? onTap;

  const ProgressItemWidget({
    super.key,
    required this.item,
    this.onIncrement,
    this.onDecrement,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            // Картинка
            _buildImage(),
            const SizedBox(width: 8),

            // Основна інформація
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Назва
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Прогрес бар
                  _buildProgressBar(context),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Поточний епізод та кнопки керування
            _buildEpisodeControls(),
          ],
        ),
      ),
    );
  }

  /// Картинка або заглушка
  Widget _buildImage() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: item.color ?? Colors.grey[200],
      ),
      child: item.imageUrl != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildPlaceholder(),
              ),
            )
          : _buildPlaceholder(),
    );
  }

  /// Заглушка для картинки
  Widget _buildPlaceholder() {
    return Icon(item.icon ?? Icons.movie, size: 30, color: Colors.grey[400]);
  }

  /// Прогрес бар
  Widget _buildProgressBar(BuildContext context) {
    return Container(
      height: 9,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(4.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4.5),
        child: LinearProgressIndicator(
          value: item.progress,
          backgroundColor: Colors.transparent,
          valueColor: AlwaysStoppedAnimation<Color>(
            item.isCompleted ? Colors.green : Theme.of(context).primaryColor,
          ),
          minHeight: 9,
        ),
      ),
    );
  }

  /// Епізоди та кнопки керування
  Widget _buildEpisodeControls() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Номер епізоду
        Text(
          '${item.currentEpisode}/${item.totalEpisodes}',
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),

        // Кнопки керування або кнопка завершити
        item.isCompleted
            ? _buildCompleteButton()
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Кнопка -
                  GestureDetector(
                    onTap: item.currentEpisode > 0 ? onDecrement : null,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(
                        Icons.remove,
                        size: 14,
                        color: item.currentEpisode > 0
                            ? Colors.grey[700]
                            : Colors.grey[400],
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),

                  // Кнопка +
                  GestureDetector(
                    onTap: item.currentEpisode < item.totalEpisodes
                        ? onIncrement
                        : null,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(
                        Icons.add,
                        size: 14,
                        color: item.currentEpisode < item.totalEpisodes
                            ? Colors.grey[700]
                            : Colors.grey[400],
                      ),
                    ),
                  ),
                ],
              ),
      ],
    );
  }

  /// Кнопка завершити для повністю переглянутого тайтлу
  Widget _buildCompleteButton() {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.green[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green[300]!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, size: 16, color: Colors.green[700]),
            const SizedBox(width: 4),
            Text(
              'Завершено',
              style: TextStyle(
                fontSize: 11,
                color: Colors.green[700],
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
