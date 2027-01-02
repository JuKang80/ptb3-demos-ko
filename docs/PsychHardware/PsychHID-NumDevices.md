# PsychHID('NumDevices') — 연결된 USB HID 장치 수 조회

> 📘 원문 번역본: [PsychHID('NumDevices') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-NumDevices.md)

현재 컴퓨터에 연결된 USB HID 장치의 총 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
nDevices = PsychHID('NumDevices');
devices = PsychHID('Devices');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numberOfDevices` *(반환)* | 시스템에 연결된 USB HID 장치의 개수 | — |

## 주의할 점

- 각 장치의 이름·제조사·제품 ID·시리얼 번호 등 상세 정보는 `PsychHID('Devices')`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID](https://psychtoolbox.org/docs/PsychHID) · 확인: 2026-12-25 · 관련: [PsychHID](PsychHID.md), [PsychHID('Devices')](PsychHID-Devices.md), [PsychHID('NumElements')](PsychHID-NumElements.md), [PsychHID('NumCollections')](PsychHID-NumCollections.md)</sub>
