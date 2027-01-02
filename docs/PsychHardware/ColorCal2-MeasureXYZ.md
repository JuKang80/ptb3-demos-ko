# ColorCal2('MeasureXYZ') — 현재 빛의 XYZ 삼자극값 측정

ColorCal2 센서로 현재 빛의 삼자극값(`x`, `y`, `z`)을 측정해 부동소수점 구조체로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
colorMatrix = ColorCal2('ReadColorMatrix');                % 장치 보정 행렬 읽기
rawXYZ = ColorCal2('MeasureXYZ');                          % 미보정 삼자극값 측정
calibratedXYZ = colorMatrix(1:3, :) * [rawXYZ.x; rawXYZ.y; rawXYZ.z];
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'MeasureXYZ'`만 전달 | — |

## 주의할 점

- 반환값(`rawXYZ.x`, `rawXYZ.y`, `rawXYZ.z`)은 미보정 상태이므로 `ReadColorMatrix`로 읽은 첫 번째 `3×3` 보정 행렬(`colorMatrix(1:3, :)`)을 곱해 사용합니다.
- 모든 운영체제(Windows·macOS·Linux)에서 사용할 수 있는 공통 명령입니다.

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('ReadColorMatrix')](ColorCal2-ReadColorMatrix.md), [ColorCal2('ZeroCalibration')](ColorCal2-ZeroCalibration.md)</sub>
