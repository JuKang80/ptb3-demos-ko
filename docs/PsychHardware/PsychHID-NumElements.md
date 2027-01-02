# PsychHID('NumElements') — HID 요소 개수 조회

> 📘 원문 번역본: [PsychHID('NumElements') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-NumElements.md)

지정한 USB HID 장치에 포함된 입력·출력 요소(element)의 총 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
nElements = PsychHID('NumElements', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `numberOfElements` *(반환)* | 해당 장치의 HID 요소 총 개수 | — |

## 주의할 점

- 개별 요소의 타입·범위·보정값(`calMin`, `calMax`)은 `PsychHID('Elements', deviceNumber)`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-NumElements](https://psychtoolbox.org/docs/PsychHID-NumElements) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('Elements')](PsychHID-Elements.md), [PsychHID('NumCollections')](PsychHID-NumCollections.md), [PsychHID('NumDevices')](PsychHID-NumDevices.md)</sub>
