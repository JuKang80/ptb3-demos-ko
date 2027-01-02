# ColorCal2('SetLEDFunction') — 트리거 시 LED 자동 점등 설정

ColorCal2에 트리거 신호가 발생할 때 본체 LED를 자동으로 켤지 여부를 비휘발성 메모리에 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
ColorCal2('SetLEDFunction', 0);  % 트리거 발생 시 LED 동작 끄기(암실 측정용)
ColorCal2('SetLEDFunction', 1);  % 트리거 발생 시 LED 동작 켜기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ledFunction` | `0`=트리거 시 LED 동작 안 함, `1`=트리거 시 LED 동작함 | 필수 |

## 주의할 점

- 설정값은 장치의 비휘발성 메모리에 저장되어 전원을 껐다 켜도 유지됩니다.
- Windows에서는 지원하지 않으며 Linux와 macOS에서만 동작합니다(macOS는 서드파티 `libusb-1.0.dylib` 필요).

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('LEDOn')](ColorCal2-LEDOn.md), [ColorCal2('LEDOff')](ColorCal2-LEDOff.md), [ColorCal2('SetTriggerThreshold')](ColorCal2-SetTriggerThreshold.md)</sub>
