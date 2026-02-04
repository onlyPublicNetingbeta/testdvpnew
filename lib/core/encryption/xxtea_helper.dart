import 'package:xxtea/xxtea.dart';

class XXTeaHelper {
  static const _key = '123456';

  static String? encrypt(String value) {
    return xxtea.encryptToString(value, _key);
  }

  static String? decrypt(String value) {
    return xxtea.decryptToString(value, _key);
  }
}
