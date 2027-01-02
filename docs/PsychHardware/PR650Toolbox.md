# PR650Toolbox — PR650 색도계 통신 툴박스

모든 지원 플랫폼에서 Photo Research PR650 색도계·분광복사계와 통신하기 위한 Psychtoolbox 하드웨어 툴박스입니다.

## 자주 쓰는 예시

```matlab
[spectrum, qual] = MeasSpd([380 5 81], 1);   % meterType=1 (PR650 기본값)
[XYZ, qual] = MeasXYZ(1);                    % PR650으로 XYZ 삼자극값 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(툴박스 개요)* | PR650 장치 제어 루틴 모음(`MeasSpd`·`MeasXYZ`의 `meterType = 1`에 대응) | — |

## 주의할 점

- `MeasSpd`와 `MeasXYZ`에서 `meterType`을 생략하면 기본값인 `1`(PR650)이 선택됩니다.
- 상위 수준 측정 함수(`MeasSpd`, `MeasXYZ`)를 통하면 분광 전력 분포와 XYZ 값을 표준 규약으로 바로 얻을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-25 · 관련: [MeasSpd](MeasSpd.md), [MeasXYZ](MeasXYZ.md), [PR655Toolbox](PR655Toolbox.md), [PR670Toolbox](PR670Toolbox.md)</sub>
