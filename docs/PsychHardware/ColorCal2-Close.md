# ColorCal2('Close') — ColorCal2 장치 연결 닫기

열려 있는 ColorCal2 색 측정기와의 USB 또는 시리얼 연결을 명시적으로 닫는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
devInfo = ColorCal2('DeviceInfo');
rawXYZ = ColorCal2('MeasureXYZ');
ColorCal2('Close');  % 측정 완료 후 장치 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'Close'`만 전달 | — |

## 주의할 점

- 모든 운영체제(Windows·macOS·Linux)에서 사용할 수 있는 공통 명령입니다.
- `clear all`, `clear ColorCal2`, 또는 MATLAB/Octave 종료 시에도 연결이 자동으로 닫히므로 필수는 아니지만, 스크립트 종료 시 명시적으로 호출하면 포트 정리가 깔끔합니다.

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('DeviceInfo')](ColorCal2-DeviceInfo.md), [ColorCal2('MeasureXYZ')](ColorCal2-MeasureXYZ.md)</sub>
