/// 全局语言管理器 - 单例模式，所有页面共享同一语言状态
class LanguageManager {
  LanguageManager._();
  static final LanguageManager instance = LanguageManager._();

  String _lang = 'cn';

  String get lang => _lang;

  void setLang(String lang) {
    _lang = lang;
  }
}
