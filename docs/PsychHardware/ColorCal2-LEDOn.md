# ColorCal2('LEDOn') — ColorCal2 본체 LED 켜기

ColorCal2 장치 본체의 LED 표시등을 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
ColorCal2('LEDOn');   % 장치 연결·동작 상태 확인용 LED 켜기
WaitSecs(0.5);
ColorCal2('LEDOff');  % LED 끄기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'LEDOn'`만 전달 | — |

## 주의할 점

- Windows에서는 지원하지 않으며 Linux와 macOS에서만 동작합니다(macOS는 서드파티 `libusb-1.0.dylib` 필요).
- 암실에서 디스플레이 휘도를 측정할 때는 LED 불빛이 측정에 간섭하지 않도록 `LEDOff`로 꺼 둡니다.

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('LEDOff')](ColorCal2-LEDOff.md), [ColorCal2('SetLEDFunction')](ColorCal2-SetLEDFunction.md)</sub>
