# ColorCal2('StartBootloader') — 펌웨어 업그레이드용 부트로더 실행

ColorCal2 펌웨어 업그레이드를 준비하기 위해 장치 내부 부트로더를 시작하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
ColorCal2('StartBootloader');  % 펌웨어 업그레이드 준비를 위해 부트로더 진입
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'StartBootloader'`만 전달 | — |

## 주의할 점

- 펌웨어 업그레이드 목적일 때만 호출하며, 일반 측정 실험 스크립트에서는 사용하지 않습니다.
- Windows에서는 지원하지 않으며 Linux와 macOS에서만 동작합니다(macOS는 서드파티 `libusb-1.0.dylib` 필요).

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('DeviceInfo')](ColorCal2-DeviceInfo.md), [ColorCal2('Close')](ColorCal2-Close.md)</sub>
