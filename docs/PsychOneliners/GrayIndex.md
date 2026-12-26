# GrayIndex

- **원문 URL**: https://psychtoolbox.org/docs/GrayIndex
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, `0`–`1` 반사율 비율 기반 회색 값 반환, 감마 보정 미적용 주의사항)

## 개요

`GrayIndex`는 `0`(검은색)부터 `1`(흰색) 사이의 비율(`reflectance`)을 지정해 현재 화면 색 깊이의 표준 CLUT 기준 회색 값을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/GrayIndex.m`)

```matlab
color = GrayIndex(windowPtrOrScreenNumber, [reflectance])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | 입력 | 화면 번호(`screenNumber`) 또는 온스크린 창 핸들(`windowPtr`) |
| `reflectance` | 선택 입력 | `0`(검은색)에서 `1`(흰색) 사이의 회색 수준(예: `0.3`, 중간 회색은 `0.5`) |
| `color` | 반환 | 지정한 비율에 해당하는 회색 색상 값 |

## 사용 예시 및 주의사항

```matlab
gray = GrayIndex(w, 0.3);
Screen('FillRect', w, gray);
```

- **감마(gamma) 보정이 적용되지 않습니다**: `GrayIndex`는 간단한 텍스트나 기본 도형용 회색을 손쉽게 고르기 위한 편의 함수일 뿐, 디스플레이 감마 곡선 보정이 필요한 정밀 휘도·시지각 자극 이미지에는 적합하지 않습니다.
- 원문은 구형 Macintosh OS의 1–8비트 모드와 16/32비트 모드 간 CLUT 순서 차이 및 `Screen('SetClut')`을 통한 재정의 가능성을 함께 언급합니다.
- **[역주]** (1) 원문 예시의 `Screen(w, 'FillRect', gray);`는 구버전 문법이며, 현대 PTB-3에서는 `Screen('FillRect', w, gray);`를 사용합니다. (2) `reflectance`를 생략했을 때의 기본값(통상 `0.5`)은 공식 온라인 문서 본문에 숫자로 명시되어 있지 않습니다. (3) 1–8비트 Macintosh CLUT 및 `Screen('SetClut')` 설명은 구버전 환경 기준입니다.

## 관련 함수

- `BlackIndex`, `WhiteIndex`, `PsychDefaultSetup`, `Screen('LoadNormalizedGammaTable')`
