# ColorCal2 — CRS ColorCal-II USB 색 측정기 제어 인터페이스

> 📘 원문 번역본: [ColorCal2 — 원문 충실 번역](../../docs-full-ko/PsychHardware/ColorCal2.md)

Cambridge Research Systems(CRS) ColorCal-II USB 색도계와 통신해 휘도·색도(XYZ) 측정, 색 보정 행렬 조회, 영점 보정, LED·트리거 제어를 수행하는 함수입니다.

## 자주 쓰는 예시

```matlab
colorMatrix = ColorCal2('ReadColorMatrix');
rawXYZ = ColorCal2('MeasureXYZ');
xyz = colorMatrix(1:3, :) * [rawXYZ.x; rawXYZ.y; rawXYZ.z];
ColorCal2('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 하위 명령 문자열(대소문자 무시; 공통: `'DeviceInfo'`, `'MeasureXYZ'`, `'ReadColorMatrix'`, `'ZeroCalibration'`, `'NeedZeroCalibration'`, `'Close'`, Linux·macOS 전용: `'GetRawData'`, `'LEDOn'`, `'LEDOff'`, `'SetLEDFunction'`, `'SetTriggerThreshold'`, `'StartBootloader'`) | 필수 |
| `varargin` | `'SetLEDFunction'`, `'SetTriggerThreshold'` 등에 전달하는 추가 설정 인자 | 명령별 없음 |

## 주의할 점

- Windows에서는 가상 COM 포트(시리얼) 방식만 지원하므로 공통 명령 6개만 사용할 수 있으며, 자동 포트 탐지가 불안정할 때는 `ColorCal2Config.txt` 첫 줄에 포트 이름(예: `COM3`)을 지정합니다.
- macOS(10.12 이상)에서 전체 명령을 쓰려면 `libusb-1.0.dylib`가 필요하고, Linux에서 일반 사용자 권한으로 접근하려면 `PsychLinuxConfiguration`을 실행하거나 `60-cambridgeresearch-permissions.rules`를 `/etc/udev/rules.d/`에 복사합니다.

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-23 · 관련: [ColorCal2('MeasureXYZ')](ColorCal2-MeasureXYZ.md), [ColorCal2('ReadColorMatrix')](ColorCal2-ReadColorMatrix.md), [ColorCal2('ZeroCalibration')](ColorCal2-ZeroCalibration.md), [ColorCal2('DeviceInfo')](ColorCal2-DeviceInfo.md), [ColorCal2('Close')](ColorCal2-Close.md), [ColorCal](ColorCal.md)</sub>
