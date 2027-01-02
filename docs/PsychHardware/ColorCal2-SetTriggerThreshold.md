# ColorCal2('SetTriggerThreshold') — 광 트리거 감지 임계값 설정

ColorCal2가 트리거 펄스를 생성하기 위해 트리거 ADC의 1차 미분값이 넘어야 하는 임계값을 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
triggerThreshold = 500;
ColorCal2('SetTriggerThreshold', triggerThreshold);  % 트리거 임계값 저장
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `threshold` | 트리거 ADC 1차 미분이 넘어야 할 트리거 임계값 | 필수 |

## 주의할 점

- 설정된 임계값은 장치의 비휘발성 메모리에 저장되어 전원을 껐다 켜도 유지됩니다.
- Windows에서는 지원하지 않으며 Linux와 macOS에서만 동작합니다(macOS는 서드파티 `libusb-1.0.dylib` 필요).

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('GetRawData')](ColorCal2-GetRawData.md), [ColorCal2('SetLEDFunction')](ColorCal2-SetLEDFunction.md)</sub>
