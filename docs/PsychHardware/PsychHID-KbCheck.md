# PsychHID('KbCheck') — 저수준 HID 키 상태 스캔

> 📘 원문 번역본: [PsychHID('KbCheck') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbCheck.md)

키보드, 키패드, 버튼이 있는 USB HID 장치의 키 상태를 저수준에서 스캔해 논리값 벡터로 반환합니다.

## 자주 쓰는 예시

```matlab
% 일반 실험에서는 고수준 KbCheck 사용 권장
[keyIsDown, secs, keyCode] = KbCheck;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 스캔할 키보드 또는 HID 장치 번호 | OS 휴리스틱으로 기본 키보드·키패드·마우스 선택 |
| `scanList` | 스캔할 키를 제한하는 길이 256 `double` 벡터(`0`=무시, 양수=스캔) | 최대 256개 전체 키 스캔 |
| `keyIsDown`, `secs`, `keyCode` *(반환)* | 키 눌림 여부 / 스캔 시각(`GetSecs`) / 키별 논리값 벡터 | — |

## 주의할 점

- 특별한 저수준 제어 목적이 없다면 `PsychHID('KbCheck')`를 직접 호출하지 말고 표준 래퍼인 `KbCheck`를 사용합니다.
- 256개 키 전체를 스캔하면 최신 하드웨어에서도 최대 약 1ms가 걸릴 수 있으므로, 속도가 중요하면 `scanList`로 검사 대상 키를 좁힙니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbCheck](https://psychtoolbox.org/docs/PsychHID-KbCheck) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [KbCheck](../PsychBasic/KbCheck.md), [PsychHID('KbQueueCheck')](PsychHID-KbQueueCheck.md)</sub>
