---
name: kivi-mvc
description: "Flutter 화면 하나를 MVC 구조(model, service, controller, page)로 생성한다. 사용법: /kivi-mvc <화면이름>"
argument-hint: "<화면이름> (예: home, user_profile)"
disable-model-invocation: true
---

# kivi-mvc: Flutter MVC 화면 생성

인자로 받은 화면 이름 `$ARGUMENTS`로 `templates/` 폴더의 템플릿 4개를 채워 `lib/` 아래에 파일을 만든다.

## 1. 이름 변환

`$ARGUMENTS`에서 두 가지 이름을 만든다.

| 자리 표시자 | 규칙 | `home` | `user_profile` / `UserProfile` / `user-profile` |
|---|---|---|---|
| `{{snake_name}}` | 소문자, 단어 사이 `_` | `home` | `user_profile` |
| `{{PascalName}}` | 단어마다 첫 글자 대문자, 구분자 없음 | `Home` | `UserProfile` |

- 입력이 snake_case, PascalCase, camelCase, kebab-case 중 무엇이든 위 두 형태로 바꾼다.
- 영문자, 숫자, `_`, `-` 외의 문자가 있거나 숫자로 시작하면 만들지 말고 사용자에게 다시 묻는다.
- 인자가 비어 있으면 화면 이름을 묻는다.

## 2. 생성할 파일

| 템플릿 | 생성 위치 |
|---|---|
| `templates/model.dart.tmpl` | `lib/{{snake_name}}/models/{{snake_name}}_model.dart` |
| `templates/service.dart.tmpl` | `lib/{{snake_name}}/services/{{snake_name}}_service.dart` |
| `templates/controller.dart.tmpl` | `lib/{{snake_name}}/controllers/{{snake_name}}_controller.dart` |
| `templates/page.dart.tmpl` | `lib/{{snake_name}}/pages/{{snake_name}}_page.dart` |

화면마다 `lib/{{snake_name}}/` 폴더를 만들고, 그 안에 `models`, `services`, `controllers`, `pages` 네 폴더를 둔다. 템플릿 안의 import가 `../models/`, `../services/`, `../controllers/` 상대 경로를 쓰므로 네 폴더는 반드시 같은 `lib/{{snake_name}}/` 폴더 바로 아래에 있어야 한다.

```
lib/
└── home/
    ├── models/home_model.dart
    ├── services/home_service.dart
    ├── controllers/home_controller.dart
    └── pages/home_page.dart
```

## 3. 실행 순서

1. 템플릿 4개를 읽는다. 템플릿이 없거나 비어 있으면 중단하고 알린다.
2. 생성할 파일 4개 중 이미 있는 파일이 있는지 확인한다.
3. 각 템플릿의 `{{PascalName}}`, `{{snake_name}}`을 1단계에서 만든 이름으로 모두 바꿔 위 위치에 저장한다. 템플릿 내용은 바꾸지 않는다.
4. 결과 파일에 `{{`로 시작하는 자리 표시자가 남아 있지 않은지 확인한다.
5. `flutter analyze lib/{{snake_name}}`를 실행한다.
6. 결과를 보고한다.

## 4. 필수 규칙 (MUST)

1. **MUST** 이미 있는 파일은 덮어쓰지 않는다. 하나라도 있으면 아무 파일도 만들지 말고, 겹치는 파일 목록을 보여 준 뒤 사용자에게 묻는다.
2. **MUST** 템플릿에 없는 코드를 덧붙이지 않는다. 템플릿을 고쳐야 할 것 같으면 파일을 만든 뒤 따로 제안만 한다.
3. **MUST** `lib/main.dart`, 라우팅, 기존 테스트는 사용자가 요청하지 않으면 수정하지 않는다.
4. **MUST** `templates/` 폴더의 파일은 수정하지 않는다.
5. **MUST** `flutter analyze`에서 error가 나오면 숨기지 말고 내용 그대로 보고한다.

## 5. 결과 보고

한국어로 다음을 한 번에 알려 준다.

- 사용한 이름 (`{{snake_name}}`, `{{PascalName}}`)
- 생성한 파일 4개의 경로
- `flutter analyze` 결과
- 화면을 앱에서 쓰는 방법 한 줄. 예: `lib/main.dart`에서 `import '{{snake_name}}/pages/{{snake_name}}_page.dart';` 후 `home: const {{PascalName}}Page()`
