import 'package:flutter/material.dart';
import '../i18n/translations.dart';
import '../widgets/date_picker_sheet.dart';
import '../providers/language_manager.dart';
import '../models/attraction.dart';
import 'city_picker_page.dart';
import 'trip_confirmation_page.dart';

class CreateTripPage extends StatefulWidget {
  const CreateTripPage({super.key});

  @override
  State<CreateTripPage> createState() => _CreateTripPageState();
}

class _CreateTripPageState extends State<CreateTripPage> {
  final TextEditingController _nameController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  List<Attraction> _attractions = [];

  String get _lang => LanguageManager.instance.lang;
  String t(String key) => AppTranslations.get(key, _lang);

  bool get _isFormValid =>
      _nameController.text.trim().isNotEmpty &&
      _startDate != null &&
      _endDate != null &&
      _attractions.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onFormChanged);
  }

  @override
  void dispose() {
    _nameController.removeListener(_onFormChanged);
    _nameController.dispose();
    super.dispose();
  }

  void _onFormChanged() {
    setState(() {}); // 触发重建以更新按钮状态
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 顶部标题栏
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 40),
                  Text(
                    t('create_title'),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'SimHei',
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset(
                      'images/icon/return.png',
                      width: 32,
                      height: 32,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // 行程名称
              Text(
                t('create_name_label'),
                style: const TextStyle(fontSize: 15, fontFamily: 'SimHei'),
              ),
              const SizedBox(height: 8),
              _buildInputField(t('create_name_hint')),
              const SizedBox(height: 24),
              // 时长
              Text(
                t('create_duration_label'),
                style: const TextStyle(fontSize: 15, fontFamily: 'SimHei'),
              ),
              const SizedBox(height: 8),
              _buildDurationField(),
              const SizedBox(height: 24),
              // 目的地
              Text(
                t('create_dest_label'),
                style: const TextStyle(fontSize: 15, fontFamily: 'SimHei'),
              ),
              const SizedBox(height: 8),
              _buildArrowField(t('create_dest_hint')),
              const Spacer(),
              // 确认按钮
              GestureDetector(
                onTap: _isFormValid
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (ctx) => TripConfirmationPage(
                              tripName: _nameController.text.trim(),
                              startDate: _startDate!,
                              endDate: _endDate!,
                              attractions: _attractions,
                            ),
                          ),
                        );
                      }
                    : () {
                        _showValidationHint();
                      },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: _isFormValid
                        ? const Color(0xFFB8E6C8)
                        : const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      t('confirm'),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'SimHei',
                        color: _isFormValid
                            ? const Color(0xFF333333)
                            : const Color(0xFF999999),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(String hint) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue.shade200, width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: TextField(
        controller: _nameController,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.blue.shade300, fontSize: 14),
          border: InputBorder.none,
        ),
        style: const TextStyle(fontSize: 15, fontFamily: 'SimHei'),
      ),
    );
  }

  Widget _buildDurationField() {
    final String displayText;
    if (_startDate != null && _endDate != null) {
      final days = _endDate!.difference(_startDate!).inDays + 1;
      final startStr =
          '${_startDate!.year}.${_startDate!.month.toString().padLeft(2, '0')}.${_startDate!.day.toString().padLeft(2, '0')}';
      final endStr =
          '${_endDate!.year}.${_endDate!.month.toString().padLeft(2, '0')}.${_endDate!.day.toString().padLeft(2, '0')}';
      displayText = '$startStr - $endStr（$days${t('days_unit')}）';
    } else {
      displayText = t('create_duration_hint');
    }

    return GestureDetector(
      onTap: () => _showDatePicker(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue.shade200, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                displayText,
                style: TextStyle(
                  color: (_startDate != null)
                      ? const Color(0xFF333333)
                      : Colors.blue.shade300,
                  fontSize: 14,
                  fontFamily: 'SimHei',
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.blue.shade300),
          ],
        ),
      ),
    );
  }

  Widget _buildArrowField(String hint) {
    final hasAttractions = _attractions.isNotEmpty;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => CityPickerPage(
              existingAttractions: _attractions,
              onAttractionsSelected: (city, attractions) {
                setState(() {
                  _attractions = attractions;
                });
              },
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(
            color: hasAttractions
                ? const Color(0xFF333333)
                : Colors.blue.shade200,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: hasAttractions
                  ? SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _attractions
                            .map((a) => _buildAttractionChip(a))
                            .toList(),
                      ),
                    )
                  : Text(
                      hint,
                      style: TextStyle(
                        color: Colors.blue.shade300,
                        fontSize: 14,
                        fontFamily: 'SimHei',
                      ),
                    ),
            ),
            Icon(
              Icons.chevron_right,
              color: hasAttractions
                  ? const Color(0xFF333333)
                  : Colors.blue.shade300,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttractionChip(Attraction attraction) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            attraction.name,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: 'SimHei',
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () {
              setState(() {
                _attractions.remove(attraction);
              });
            },
            child: Icon(Icons.close, size: 16, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  void _showDatePicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => DatePickerSheet(
        onConfirm: (start, end) {
          setState(() {
            _startDate = start;
            _endDate = end;
          });
        },
      ),
    );
  }

  /// 显示验证提示
  void _showValidationHint() {
    final missingFields = <String>[];
    if (_nameController.text.trim().isEmpty) {
      missingFields.add(t('create_name_label'));
    }
    if (_startDate == null || _endDate == null) {
      missingFields.add(t('create_duration_label'));
    }
    if (_attractions.isEmpty) {
      missingFields.add(t('create_dest_label'));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${t('please_fill')}${missingFields.join('、')}',
          style: const TextStyle(fontFamily: 'SimHei'),
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.orange.shade700,
      ),
    );
  }
}
