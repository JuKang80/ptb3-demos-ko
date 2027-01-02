# PsychHID('Elements') — HID 장치 요소 목록 조회

> 📘 원문 번역본: [PsychHID('Elements') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-Elements.md)

지정한 USB HID 장치가 가진 개별 입력·출력 요소(element)들의 정보를 구조체 배열로 반환합니다.

## 자주 쓰는 예시

```matlab
elements = PsychHID('Elements', deviceIndex);
fprintf('요소 개수: %d\n', numel(elements));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `elements` *(반환)* | 장치의 각 요소 속성을 담은 구조체 배열 | — |

## 주의할 점

- `PsychHID('CalibratedState')`가 사용하는 요소별 관측 극값(`calMin`, `calMax`)도 이 구조체 배열의 필드에 저장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-Elements](https://psychtoolbox.org/docs/PsychHID-Elements) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('NumElements')](PsychHID-NumElements.md), [PsychHID('Collections')](PsychHID-Collections.md), [PsychHID('CalibratedState')](PsychHID-CalibratedState.md)</sub>
