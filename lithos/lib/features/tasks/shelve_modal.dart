import 'package:flutter/material.dart';
import '../../core/constants.dart';

class ShelveModal extends StatefulWidget {
  final String taskTitle;
  const ShelveModal({super.key, required this.taskTitle});

  static Future<DateTime?> show(
    BuildContext context, {
    required String taskTitle,
  }) {
    return showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => ShelveModal(taskTitle: taskTitle),
    );
  }

  @override
  State<ShelveModal> createState() => _ShelveModalState();
}

class _ShelveModalState extends State<ShelveModal> {
  double _days = kDefaultShelfDays.toDouble();

  String get _label {
    final d = _days.round();
    if (d == 1) return '1 day';
    if (d < 7) return '$d days';
    if (d == 7) return '1 week';
    if (d < 14) return '$d days';
    if (d == 14) return '2 weeks';
    if (d < 21) return '$d days';
    if (d == 21) return '3 weeks';
    if (d < 30) return '$d days';
    if (d == 30) return '1 month';
    if (d < 60) return '${(d / 7).round()} weeks';
    if (d < 90) return '${(d / 30).round()} months';
    if (d < 180) return '${(d / 30).round()} months';
    return '6 months';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        top: 24,
        left: 24,
        right: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: cs.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Shelve this for how long?',
            style: TextStyle(
              color: cs.onSurface,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.taskTitle,
            style: TextStyle(
              color: cs.onSurface.withAlpha(160),
              fontSize: 14,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              _label,
              style: TextStyle(
                color: cs.primary,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Slider(
            value: _days,
            min: kMinShelfDays.toDouble(),
            max: kMaxShelfDays.toDouble(),
            divisions: kMaxShelfDays - kMinShelfDays,
            activeColor: cs.primary,
            inactiveColor: cs.outline,
            onChanged: (v) => setState(() => _days = v),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '1 day',
                style: TextStyle(color: cs.onSurface.withAlpha(120), fontSize: 12),
              ),
              Text(
                '6 months',
                style: TextStyle(color: cs.onSurface.withAlpha(120), fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final until = DateTime.now().add(
                  Duration(days: _days.round()),
                );
                Navigator.of(context).pop(until);
              },
              child: const Text('Shelve'),
            ),
          ),
        ],
      ),
    );
  }
}
