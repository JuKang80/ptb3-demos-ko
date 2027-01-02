# PR670Toolbox — PR670 색도계 통신 툴박스

모든 지원 플랫폼에서 Photo Research PR670 색도계·분광복사계와 통신하기 위한 Psychtoolbox 하드웨어 툴박스입니다.

## 자주 쓰는 예시

```matlab
[spectrum, qual] = MeasSpd([380 5 81], 5);   % meterType=5 (PR670)
[XYZ, qual] = MeasXYZ(5);                    % PR670으로 XYZ 삼자극값 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(툴박스 개요)* | PR670 장치 제어 루틴 모음(`MeasSpd`·`MeasXYZ`의 `meterType = 5`에 대응) | — |

## 주의할 점

- `MeasSpd`나 `MeasXYZ`를 호출할 때 `meterType` 인자에 `5`를 지정해 PR670을 선택합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-25 · 관련: [MeasSpd](MeasSpd.md), [MeasXYZ](MeasXYZ.md), [PR650Toolbox](PR650Toolbox.md), [PR655Toolbox](PR655Toolbox.md)</sub>
