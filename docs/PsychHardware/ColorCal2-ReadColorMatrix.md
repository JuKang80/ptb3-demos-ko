# ColorCal2('ReadColorMatrix') — 장치 내장 색 보정 행렬 읽기

ColorCal2 내부 메모리에 저장된 3개의 `3×3` 색 보정 행렬을 읽어 `9×3` 부동소수점 행렬로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
colorMatrix = ColorCal2('ReadColorMatrix');                % 9×3 보정 행렬 읽기
rawXYZ = ColorCal2('MeasureXYZ');
calibratedXYZ = colorMatrix(1:3, :) * [rawXYZ.x; rawXYZ.y; rawXYZ.z];
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'ReadColorMatrix'`(또는 `'ReadColourMatrix'`) 전달 | — |

## 주의할 점

- 반환된 `9×3` 행렬에서 3행씩(`1:3`, `4:6`, `7:9`)이 각각 하나의 `3×3` 보정 행렬이며, 일반적으로 첫 번째 행렬(`colorMatrix(1:3, :)`)을 `MeasureXYZ` 결과에 곱합니다.
- 영국식 철자인 `'ReadColourMatrix'`도 동일하게 인식하며, 모든 운영체제(Windows·macOS·Linux)에서 지원합니다.

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('MeasureXYZ')](ColorCal2-MeasureXYZ.md), [ColorCal2('DeviceInfo')](ColorCal2-DeviceInfo.md)</sub>
