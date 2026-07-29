import 'package:flutter/material.dart';
import '../i18n/translations.dart';
import '../providers/language_manager.dart';

class DatePickerSheet extends StatefulWidget {
  final Function(DateTime start, DateTime end) onConfirm;

  const DatePickerSheet({super.key, required this.onConfirm});

  @override
  State<DatePickerSheet> createState() => _DatePickerSheetState();
}

class _DatePickerSheetState extends State<DatePickerSheet> {
  String get _lang => LanguageManager.instance.lang;
  DateTime _focusedMonth = DateTime(2026, 7, 1);
  DateTime? _startDate;
  DateTime? _endDate;
  bool _flexibleDays = false;

  String t(String key) => AppTranslations.get(key, _lang);

  String _getMonthText(DateTime date) {
    final monthKeys = [
      'jan',
      'feb',
      'mar',
      'apr',
      'may',
      'jun',
      'jul',
      'aug',
      'sep',
      'oct',
      'nov',
      'dec',
    ];
    final monthKey = monthKeys[date.month - 1];
    return '${date.year} ${t(monthKey)}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 拖拽手柄
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          // 标题栏
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  t('date_picker_title'),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Microsoft YaHei',
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // 时区信息
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              t('timezone_info'),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade500,
                fontFamily: 'Microsoft YaHei',
              ),
            ),
          ),
          const SizedBox(height: 16),
          // 日历
          _buildCalendar(),
          const SizedBox(height: 20),
          // 确定按钮
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _startDate != null && _endDate != null
                    ? () {
                        widget.onConfirm(_startDate!, _endDate!);
                        Navigator.pop(context);
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Text(
                  t('confirm'),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontFamily: 'Microsoft YaHei',
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  /// 构建中间日期方块（修复 -1 导致 RangeError 的 bug）
  List<Widget> _buildMiddleDates() {
    final totalDays = _endDate!.difference(_startDate!).inDays + 1;
    if (totalDays <= 2) return []; // 只有起止两天，没有中间日期

    final widgets = <Widget>[];
    for (int i = 1; i < totalDays - 1; i++) {
      widgets.add(
        Container(
          width: 36,
          height: 44,
          margin: const EdgeInsets.only(right: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF444444),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              '${_startDate!.add(Duration(days: i)).day}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'Microsoft YaHei',
              ),
            ),
          ),
        ),
      );
    }
    return widgets;
  }

  Widget _buildDateBadge(
    DateTime date, {
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Container(
      width: 36,
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.only(
          topLeft: isFirst ? const Radius.circular(8) : Radius.zero,
          bottomLeft: isFirst ? const Radius.circular(8) : Radius.zero,
          topRight: isLast ? const Radius.circular(8) : Radius.zero,
          bottomRight: isLast ? const Radius.circular(8) : Radius.zero,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${date.day}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              fontFamily: 'Microsoft YaHei',
            ),
          ),
          if (_isWeekend(date))
            Text(
              t('weekend'),
              style: const TextStyle(
                color: Color(0xFF4CAF50),
                fontSize: 10,
                fontFamily: 'Microsoft YaHei',
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    return Column(
      children: [
        // 月份导航
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _focusedMonth = DateTime(
                      _focusedMonth.year,
                      _focusedMonth.month - 1,
                      1,
                    );
                  });
                },
                icon: const Icon(Icons.chevron_left),
              ),
              Text(
                _getMonthText(_focusedMonth),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Microsoft YaHei',
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _focusedMonth = DateTime(
                      _focusedMonth.year,
                      _focusedMonth.month + 1,
                      1,
                    );
                  });
                },
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // 星期标题
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              _weekdayHeader(t('sun')),
              _weekdayHeader(t('mon')),
              _weekdayHeader(t('tue')),
              _weekdayHeader(t('wed')),
              _weekdayHeader(t('thu')),
              _weekdayHeader(t('fri')),
              _weekdayHeader(t('sat')),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // 日期网格
        _buildDaysGrid(),
      ],
    );
  }

  Widget _weekdayHeader(String day) {
    return Expanded(
      child: Center(
        child: Text(
          day,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade500,
            fontFamily: 'Microsoft YaHei',
          ),
        ),
      ),
    );
  }

  Widget _buildDaysGrid() {
    final firstDay = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final lastDay = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0);
    final daysInMonth = lastDay.day;
    final startOffset = firstDay.weekday % 7;

    final rows = <Widget>[];
    int dayCounter = 1;

    for (int row = 0; row < 6 && dayCounter <= daysInMonth; row++) {
      final cells = <Widget>[];
      for (int col = 0; col < 7; col++) {
        if (row == 0 && col < startOffset) {
          cells.add(const Expanded(child: SizedBox(height: 44)));
          continue;
        }
        if (dayCounter > daysInMonth) {
          cells.add(const Expanded(child: SizedBox(height: 44)));
          continue;
        }

        final date = DateTime(
          _focusedMonth.year,
          _focusedMonth.month,
          dayCounter,
        );
        final isInRange = _isDateInRange(date);
        final isStart = _startDate != null && _isSameDay(date, _startDate!);
        final isEnd = _endDate != null && _isSameDay(date, _endDate!);
        final isToday = _isSameDay(date, DateTime.now());
        final isWeekend = _isWeekend(date);

        cells.add(
          Expanded(
            child: GestureDetector(
              onTap: () => _onDateTap(date),
              child: SizedBox(
                height: 44,
                child: Stack(
                  children: [
                    // 范围背景
                    if (isInRange)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF444444),
                            borderRadius: BorderRadius.only(
                              topLeft: isStart
                                  ? const Radius.circular(8)
                                  : Radius.zero,
                              bottomLeft: isStart
                                  ? const Radius.circular(8)
                                  : Radius.zero,
                              topRight: isEnd
                                  ? const Radius.circular(8)
                                  : Radius.zero,
                              bottomRight: isEnd
                                  ? const Radius.circular(8)
                                  : Radius.zero,
                            ),
                          ),
                        ),
                      ),
                    // 灰色半透明圆圈（选中但未确认范围时）
                    if (_startDate != null &&
                        _endDate == null &&
                        _isSameDay(date, _startDate!))
                      Center(
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.3),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    // 今天圆圈
                    if (isToday && !isInRange)
                      Center(
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE3F2FD),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    // 日期数字
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$dayCounter',
                            style: TextStyle(
                              fontSize: 14,
                              color: isInRange
                                  ? Colors.white
                                  : (isToday
                                        ? const Color(0xFF1976D2)
                                        : Colors.black),
                              fontWeight: (isStart || isEnd)
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontFamily: 'Microsoft YaHei',
                            ),
                          ),
                          if (isWeekend && !isInRange)
                            Text(
                              t('weekend'),
                              style: const TextStyle(
                                fontSize: 8,
                                color: Color(0xFF4CAF50),
                                fontFamily: 'Microsoft YaHei',
                              ),
                            ),
                          if (isToday)
                            Text(
                              t('today'),
                              style: const TextStyle(
                                fontSize: 8,
                                color: Color(0xFF2196F3),
                                fontFamily: 'Microsoft YaHei',
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
        dayCounter++;
      }
      rows.add(Row(children: cells));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(children: rows),
    );
  }

  void _onDateTap(DateTime date) {
    setState(() {
      if (_startDate == null) {
        // 第一次点击：选中该日期，显示灰色圆圈
        _startDate = date;
        _endDate = null;
      } else if (_endDate == null) {
        // 第二次点击
        if (_isSameDay(date, _startDate!)) {
          // 点击同一个日期 → 取消选择
          _startDate = null;
          _endDate = null;
        } else if (date.isBefore(_startDate!)) {
          // 点击更早的日期 → 交换
          _endDate = _startDate;
          _startDate = date;
        } else {
          // 点击更晚的日期 → 设为结束日期
          _endDate = date;
        }
      } else {
        // 已有完整范围，重新开始选择
        _startDate = date;
        _endDate = null;
      }
    });
  }

  bool _isDateInRange(DateTime date) {
    if (_startDate == null || _endDate == null) return false;
    return !date.isBefore(_startDate!) && !date.isAfter(_endDate!);
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _isWeekend(DateTime date) {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }
}
