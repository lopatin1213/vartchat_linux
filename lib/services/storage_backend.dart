import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;

/// Выбор хранилища токена/черновиков.
///
/// На Linux используется обычный SharedPreferences: flutter_secure_storage
/// тянет libsecret/glib, которые на целевых Linux-сборках недоступны и дают
/// несовместимость glibc при запуске.
bool get useSecureStorage =>
    defaultTargetPlatform != TargetPlatform.linux;
