# WhiteIndex

- **원문 URL**: https://psychtoolbox.org/docs/WhiteIndex
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 흰색 강도값 반환, 사용 예시 및 오프스크린 창·텍스처 제한사항)

## 개요

`WhiteIndex`는 현재 화면 색 깊이(screen depth)의 표준 색상 룩업 테이블(CLUT)을 가정했을 때 **흰색**을 만들어 내는 강도값(intensity value)을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/WhiteIndex.m`)

```matlab
color = WhiteIndex(windowPtrOrScreenNumber)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | 입력 | 화면 번호(`screenNumber`) 또는 **온스크린 창** 핸들(`windowPtr`) |
| `color` | 반환 | 해당 화면 또는 온스크린 창에서 흰색을 나타내는 색상 값(예: 일반 8비트 모드에서는 `255`, `PsychDefaultSetup(2)` 등 정규화 범위에서는 `1`) |

## 사용 예시 및 주의사항

```matlab
white = WhiteIndex(w);
Screen('FillRect', w, white);
```

- `windowPtrOrScreenNumber`에는 반드시 **화면 번호** 또는 **온스크린 창 핸들**만 전달해야 하며, **오프스크린 창(offscreen window)이나 텍스처(texture) 핸들에서는 동작하지 않습니다.**
- **[역주]** 원문 예시 코드는 구버전 문법인 `Screen(w, 'FillRect', white);`로 적혀 있으며, 현대 PTB-3에서는 명령 문자열을 첫 번째 인자로 두는 `Screen('FillRect', w, white);` 형태가 표준입니다.

## 관련 함수

- `BlackIndex`, `GrayIndex`, `PsychDefaultSetup`, `Screen('OpenWindow')`
