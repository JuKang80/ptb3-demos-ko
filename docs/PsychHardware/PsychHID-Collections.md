# PsychHID('Collections') — HID 컬렉션 목록 조회

> 📘 원문 번역본: [PsychHID('Collections') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-Collections.md)

지정한 USB HID 장치에 포함된 모든 컬렉션(collection) 정보를 평평한(flat) 구조체 배열로 반환합니다.

## 자주 쓰는 예시

```matlab
collections = PsychHID('Collections', deviceIndex);
childIds = collections(1).memberCollectionIndices;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `collections` *(반환)* | 장치의 모든 컬렉션을 담은 구조체 배열 | — |

## 주의할 점

- 컬렉션은 요소(element)들의 계층적 그룹이며, 평평하게 반환된 배열에서 각 항목의 `memberCollectionIndices` 필드를 통해 하위 컬렉션 계층 구조를 파악할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-Collections](https://psychtoolbox.org/docs/PsychHID-Collections) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('NumCollections')](PsychHID-NumCollections.md), [PsychHID('Elements')](PsychHID-Elements.md), [PsychHID('Devices')](PsychHID-Devices.md)</sub>
