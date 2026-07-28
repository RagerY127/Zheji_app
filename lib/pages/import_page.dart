import 'package:flutter/material.dart';
import '../i18n/translations.dart';
import '../providers/language_manager.dart';

class ImportPage extends StatefulWidget {
  const ImportPage({super.key});

  @override
  State<ImportPage> createState() => _ImportPageState();
}

class _ImportPageState extends State<ImportPage> {
  final TextEditingController _textController = TextEditingController();

  String get _lang => LanguageManager.instance.lang;
  String t(String key) => AppTranslations.get(key, _lang);

  /// 表单验证：输入框有内容才可确认
  bool get _isFormValid => _textController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _textController.addListener(_onFormChanged);
  }

  @override
  void dispose() {
    _textController.removeListener(_onFormChanged);
    _textController.dispose();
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
                    t('import_title'),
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
              const SizedBox(height: 24),
              // 说明文字
              Text(
                t('import_desc'),
                style: const TextStyle(
                  fontSize: 15,
                  fontFamily: 'SimHei',
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              // 输入框
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue.shade200, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: _textController,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      hintText: 'ex: 9012494235',
                      hintStyle: TextStyle(
                        color: Colors.blue.shade300,
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                    ),
                    style: const TextStyle(fontSize: 15, fontFamily: 'SimHei'),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // 确认按钮
              GestureDetector(
                onTap: _isFormValid
                    ? () {
                        // TODO: 处理导入逻辑
                      }
                    : () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              t('please_fill_input'),
                              style: const TextStyle(fontFamily: 'SimHei'),
                            ),
                            duration: const Duration(seconds: 2),
                            backgroundColor: Colors.orange.shade700,
                          ),
                        );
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
            ],
          ),
        ),
      ),
    );
  }
}
