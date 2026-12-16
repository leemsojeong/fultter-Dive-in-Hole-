# 다이브 인 홀 (Dive in Hole)

구멍이 물건을 삼키며 커지는 캐주얼 게임. 난이도 없이 유저끼리 누가 더 빨리 다 삼키는지 겨룬다.

## 화면 동선

```
오프닝 ──홈──▶ 홈 ──게임 시작──▶ 스테이지 ──(모두 흡수하면 자동)──▶ 순위 ──홈으로──▶ 홈
               홈 ──채팅──▶ 채팅 ──홈으로──▶ 홈
```

| 화면 | 폴더 | 하는 일 |
|---|---|---|
| 오프닝 | `lib/opening/` | 앱을 열면 처음 뜨는 화면. 홈 버튼 |
| 홈 | `lib/home/` | 게임 시작, 채팅 버튼 |
| 채팅 | `lib/chat/` | 지금은 빈 페이지 |
| 스테이지 | `lib/stage/` | 손가락으로 구멍을 끌어 물건을 모두 흡수 |
| 순위 | `lib/ranking/` | 걸린 시간이 짧은 순으로 1등부터 마지막 등수까지 |

![화면 5개 미리보기](docs/images/game-flow-preview.png)

화면마다 폴더 안에 `models`(데이터), `services`(규칙), `controllers`(상태 관리), `pages`(화면 그림) 네 폴더를 둔다(MVC). 여러 화면이 같이 쓰는 색·배경·버튼은 `lib/common/`에 있다.

화면 이름과 연결은 `lib/app_routes.dart` 한 곳에 모여 있다. 스테이지를 늘리려면 화면 폴더를 만들고 이 목록에 한 줄을 추가한다.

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
flutter test     # 아이폰 15 프로 크기에서 화면 모양, 버튼 이동, 자동 전환, 순위 정렬을 검사한다
```
