# ColorCal2('GetRawData') — ColorCal2 원시 센서·트리거 값 읽기

세 빛 채널의 가공되지 않은 원시 측정값, 영점 보정 배열, 트리거 ADC 현재값을 구조체로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
rawData = ColorCal2('GetRawData');
fprintf('X원시=%d, 영점=%d, 트리거=%d\n', rawData.Xdata, rawData.Xzero, rawData.Trigger);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'GetRawData'`만 전달 | — |

## 주의할 점

- 반환 구조체 필드는 `Xdata`, `Xzero`, `Ydata`, `Yzero`, `Zdata`, `Zzero`, `Trigger`이며 모든 값은 가공 전 원시 형식입니다.
- Windows에서는 지원하지 않으며 Linux와 macOS에서만 동작합니다(macOS는 서드파티 `libusb-1.0.dylib` 설치 필요).

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('MeasureXYZ')](ColorCal2-MeasureXYZ.md), [ColorCal2('SetTriggerThreshold')](ColorCal2-SetTriggerThreshold.md)</sub>
