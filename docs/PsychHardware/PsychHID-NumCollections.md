# PsychHID('NumCollections') — HID 컬렉션 개수 조회

> 📘 원문 번역본: [PsychHID('NumCollections') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-NumCollections.md)

지정한 USB HID 장치에 포함된 컬렉션(요소 그룹)의 총 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
nCollections = PsychHID('NumCollections', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `numberOfCollections` *(반환)* | 해당 장치의 HID 컬렉션 총 개수 | — |

## 주의할 점

- 각 컬렉션의 상세 속성과 계층 구조(`memberCollectionIndices`)는 `PsychHID('Collections', deviceNumber)`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-NumCollections](https://psychtoolbox.org/docs/PsychHID-NumCollections) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('Collections')](PsychHID-Collections.md), [PsychHID('NumElements')](PsychHID-NumElements.md), [PsychHID('NumDevices')](PsychHID-NumDevices.md)</sub>
