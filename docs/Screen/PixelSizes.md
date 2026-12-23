# Screen('PixelSizes')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-PixelSizes
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('PixelSizes')` 문서 전체 요약·재구성 (현재 해상도에서 지원 가능한 픽셀 색 깊이 목록 조회, `bpp` 의미, 해상도 변경 시 지원 색 깊이 변동 가능성 및 관련 명령). 단, 반환 벡터의 형태·정렬 순서, 오프스크린 창·텍스처 핸들 전달 시 동작, OS별 대표 지원값 목록은 원문 미기재(`미확인`).

## 개요

`Screen('PixelSizes')`는 지정한 화면의 **현재 너비와 높이 설정**에서 사용할 수 있는 모든 픽셀 색 깊이(`pixelSizes`) 목록을 반환합니다.

```matlab
pixelSizes=Screen('PixelSizes', windowPtrOrScreenNumber)
```

- **[역주]** 시그니처 끝 세미콜론(`;`)이 생략되어 있으며, 인자 이름은 `windowPtrOrScreenNumber`로 표기되었지만 본문은 화면(`"for this screen"`) 기준 동작만 설명하고 창 핸들 전달 시 세부 동작은 언급하지 않습니다.

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | (필수) | 사용 가능한 색 깊이 목록을 조회할 창 핸들 또는 화면 번호 |
| `pixelSizes` | — | 현재 화면 너비·높이 설정에서 지원되는 픽셀당 색 깊이(`bpp`, bits per pixel) 목록 |

## 동작 및 주의사항

- **색 깊이(`bpp`) 기준**: `pixelSizes`는 단일 픽셀의 색 깊이를 비트 단위(`bpp`, bits per pixel)로 나타냅니다.
  - **[역주]** 원문 두 번째 문장이 식별자 소문자 그대로 `"pixelSizes refer to ..."`로 시작합니다.
- **해상도 의존성**: 현재 화면의 높이와 너비 설정을 기준으로 지원 목록을 조회하므로, 원문 그대로 높이와 너비 설정을 변경하면 사용 가능한 색 깊이 목록도 달라질 수 있습니다(`"If you change height and with settings the avaialable depths might change."`).
  - **[역주]** 원문 문장에 철자 오류가 두 군데 있습니다: `"with"`는 `"width"`의 오타, `"avaialable"`은 `"available"`의 오타입니다.

## 원문 미확인 사항

- 반환 배열 `pixelSizes`의 형태(행 벡터/열 벡터 여부), 정렬 순서, 중복 포함 여부: `미확인`
- `windowPtrOrScreenNumber`에 **온스크린 창**, 오프스크린 창, 또는 **텍스처** 핸들을 전달했을 때의 동작: `미확인`
- 운영체제별(macOS, Windows, Linux)로 반환되는 구체적인 지원 `bpp` 수치 목록(원문에 숫자 미기재): `미확인`

## 관련 함수

- `Resolutions`
- `Resolution`
