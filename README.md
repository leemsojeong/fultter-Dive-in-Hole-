# 다이브 인 홀 (Dive in Hole)

구멍이 물건을 삼키며 커지는 캐주얼 게임. 지금은 아이폰 15 프로에 맞춘 헬로 월드 시작 화면까지 있다.

- Flutter 3.50.3 (Dart 3.14.3) 이상
- 결정 기록: [docs/decisions.md](docs/decisions.md)

## 맥북(M1)에서 아이폰 15 프로에 띄우기

### 1. 준비 (처음 한 번)

1. App Store에서 Xcode를 설치하고 한 번 실행해 추가 구성 요소 설치를 마친다.
2. 터미널에서:

```bash
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
xcodebuild -downloadPlatform iOS
flutter --version      # 3.50.3 이상이 아니면: flutter upgrade
flutter doctor         # Xcode 항목에 ✓ 가 떠야 한다
```

`flutter doctor`가 CocoaPods를 설치하라고 하면 `brew install cocoapods`를 실행한다.

### 2. 코드 받기

```bash
git clone https://github.com/leemsojeong/fultter-Dive-in-Hole-.git dive-in-hole
cd dive-in-hole
flutter pub get
```

### 3. 아이폰 연결과 개발자 모드

1. USB-C 케이블로 아이폰을 맥북에 연결하고, 폰에 뜨는 "이 컴퓨터를 신뢰하겠습니까?"에서 **신뢰**를 누른다.
2. 맥에서 `open ios/Runner.xcworkspace` 로 Xcode를 연다. (Xcode가 폰을 한 번 인식해야 다음 메뉴가 나타난다)
3. 아이폰 **설정 > 개인정보 보호 및 보안 > 개발자 모드**를 켜고, 폰이 재시동되면 **켜기**를 한 번 더 누른다.

### 4. 서명 (무료 Apple ID)

1. Xcode 왼쪽에서 **Runner**(파란 아이콘) > TARGETS의 **Runner** > **Signing & Capabilities** 탭.
2. **Automatically manage signing** 체크.
3. **Team**에서 **Add an Account…** 로 Apple ID를 추가한 뒤 **(Personal Team)** 을 고른다.
4. Bundle Identifier는 `com.leemsojeong.diveinhole` 로 들어가 있다. "is not available" 오류가 나면 끝에 숫자를 붙인다(예: `com.leemsojeong.diveinhole2`).

### 5. 실행

```bash
flutter devices                 # 목록에서 아이폰의 ID 확인
flutter run -d <아이폰 ID>       # 개발용(핫 리로드 됨)
flutter run --release -d <아이폰 ID>   # 케이블을 뽑아도 홈 화면에서 다시 열 수 있음
```

처음 실행할 때 폰에 "신뢰하지 않는 개발자"가 뜨면 **설정 > 일반 > VPN 및 기기 관리 > Apple Development: (내 Apple ID) > 신뢰** 후 다시 실행한다.

무료 Apple ID로 설치한 앱은 7일 뒤 실행이 막힌다. 그때는 5단계를 다시 하면 된다.

## 테스트

```bash
flutter analyze
flutter test     # 아이폰 15 프로 크기(393×852pt, 안전 영역 포함)에서 화면을 검사한다
```
