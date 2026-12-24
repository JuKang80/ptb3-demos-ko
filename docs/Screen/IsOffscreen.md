# Screen('IsOffscreen')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-IsOffscreen
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('IsOffscreen')` 문서 전체 요약·재구성 (오프스크린 창 여부 판별 및 반환값 `1`/`0`). 단, 현대 호출 순서 지원 여부·텍스처 등 비창 핸들 입력 시 동작·반환 자료형은 원문 미기재(`미확인`).

## 개요

`Screen('IsOffscreen')`은 지정한 창 `windowPtr`가 오프스크린 창인지 여부를 확인합니다.

```matlab
isOffscreen=Screen(windowPtr,'IsOffscreen');
```

- 원문 그대로: 시그니처가 `isOffscreen=Screen(windowPtr,'IsOffscreen');`로 기재되어 있으며, 설명 문장에 `"offscreen.  Responses: 1=yes; 0=no"`처럼 마침표 뒤 공백이 두 칸 들어가 있습니다.
- **[역주]** 공식 원문 시그니처는 `windowPtr`를 첫 번째 인자로 두고 하위 명령 문자열 `'IsOffscreen'`을 두 번째 인자로 두는 구형 호출 순서로 표기되어 있으며 쉼표 뒤 공백이 없습니다. 다른 `Screen` 하위 명령처럼 명령 문자열을 먼저 쓰는 `Screen('IsOffscreen', windowPtr)` 형식의 지원 여부는 본 원문에 명시되어 있지 않습니다.

## 반환값

| `isOffscreen` | 의미 |
|---|---|
| `1` | 예 (오프스크린 창임) |
| `0` | 아니오 (오프스크린 창이 아님) |

## 원문 미확인 사항

- 하위 명령 문자열을 먼저 전달하는 `Screen('IsOffscreen', windowPtr)` 호출 형식의 지원 여부: `미확인`
- **텍스처** 핸들, 프록시 핸들, 닫힌 핸들 또는 잘못된 핸들을 `windowPtr`로 전달했을 때의 반환값/오류 동작: `미확인`
- 반환값 `isOffscreen`의 정확한 자료형(`double` vs `logical`): `미확인`

## 관련 함수

- `WindowKind`
