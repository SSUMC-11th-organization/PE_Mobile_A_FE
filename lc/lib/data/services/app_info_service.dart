import 'package:package_info_plus/package_info_plus.dart';

/// 설치된 앱의 버전 정보를 읽는다. `pubspec.yaml`의 `version: 1.0.0+1`에서
/// 만들어진 버전 이름(1.0.0)과 빌드 번호(1)를 앱 실행 중에 가져온다.
class AppInfoService {
  Future<String> getVersionLabel() async {
    final info = await PackageInfo.fromPlatform();
    return '${info.version} (${info.buildNumber})';
  }
}
