# ColorCal — CRS ColorCal-II 색 측정기 항목

`PsychHardware`에서 Cambridge Research Systems(CRS)의 ColorCal-II 색도계를 가리키는 장치 항목으로, 실제 제어는 `ColorCal2` 인터페이스를 통해 수행합니다.

## 자주 쓰는 예시

```matlab
colorMatrix = ColorCal2('ReadColorMatrix');  % 장치 보정 행렬 읽기
rawXYZ = ColorCal2('MeasureXYZ');            % 현재 빛의 삼자극값 측정
xyz = colorMatrix(1:3, :) * [rawXYZ.x; rawXYZ.y; rawXYZ.z];
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(별도 함수 아님)* | ColorCal-II 제어 시 `ColorCal2(command, ...)` 또는 `CMCheckInit(7)`을 사용 | — |

## 주의할 점

- 공식 문서 목록에서 장치 이름은 ColorCal-II, 실제 MATLAB 인터페이스 함수 이름은 `ColorCal2`로 구분됩니다.
- 상위 호환 측정 유틸리티(`CMCheckInit`, `MeasXYZ`, `CMClose`)와 함께 사용하거나 `ColorCal2` 하위 명령을 직접 호출해 제어합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [ColorCal2](ColorCal2.md), [CRS](CRS.md), [CMCheckInit](CMCheckInit.md), [CMClose](CMClose.md)</sub>
