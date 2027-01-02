# PsychHID('Devices') — 연결된 USB HID 장치 목록 조회

> 📘 원문 번역본: [PsychHID('Devices') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-Devices.md)

시스템에 연결된 USB HID 장치들의 속성 정보를 구조체 배열로 반환합니다.

## 자주 쓰는 예시

```matlab
devices = PsychHID('Devices');
defaultKbIndex = PsychHID('Devices', -1);   % 기본 키보드 큐용 장치 인덱스
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceClass` | 장치 클래스 필터(Linux: `1`=MasterPointer, `2`=MasterKeyboard, `3`=SlavePointer, `4`=SlaveKeyboard, `5`=Floating slave; `-1`=키보드 큐용 기본 키보드 `deviceIndex` 반환) | 모든 HID 장치 조회 |
| `devices` *(반환)* | 장치 정보 구조체 배열(`deviceClass=-1`일 때는 숫자 인덱스) | — |

## 주의할 점

- `deviceClass` 옵션은 모든 OS에서 지원되지 않으며, 미지원 OS에서는 오류 없이 무시됩니다.
- 반환된 구조체의 특정 속성값이 `0`, 빈 값, `-1`이면 현재 운영체제가 해당 장치 정보를 제공하지 못했음을 뜻합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-Devices](https://psychtoolbox.org/docs/PsychHID-Devices) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('NumDevices')](PsychHID-NumDevices.md), [PsychHID('Elements')](PsychHID-Elements.md), [GetKeyboardIndices](GetKeyboardIndices.md)</sub>
