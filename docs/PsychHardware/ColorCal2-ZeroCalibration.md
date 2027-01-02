# ColorCal2('ZeroCalibration') — 어두운 상태에서 영점 오차 보정

ColorCal2 전자 회로의 미세한 영점 오차를 측정해 저장하고, 이후 모든 빛 측정값에서 자동으로 차감하도록 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
if ColorCal2('NeedZeroCalibration')
    isCalibrated = ColorCal2('ZeroCalibration');  % 센서를 완전히 가린 상태에서 실행
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'ZeroCalibration'`만 전달 | — |

## 주의할 점

- 반드시 센서에 빛이 들어오지 않는 완전한 암실(차광) 상태에서 실행하며, 성공 시 `1`, 실패 시 `0`을 반환합니다.
- 영점 보정값은 장치 전원을 껐다 켤 때마다 초기화되므로, 공장 보정이 없는 구형 펌웨어에서는 전원을 켤 때마다 다시 실행합니다.
- 모든 운영체제(Windows·macOS·Linux)에서 사용할 수 있는 공통 명령입니다.

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('NeedZeroCalibration')](ColorCal2-NeedZeroCalibration.md), [ColorCal2('MeasureXYZ')](ColorCal2-MeasureXYZ.md)</sub>
