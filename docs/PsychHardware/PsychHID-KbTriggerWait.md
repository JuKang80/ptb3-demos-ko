# PsychHID('KbTriggerWait') — 저수준 트리거 키 대기(직접 호출 금지)

> 📘 원문 번역본: [PsychHID('KbTriggerWait') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbTriggerWait.md)

키보드·키패드·버튼 HID 장치에서 지정한 트리거 키가 눌릴 때까지 기다리는 저수준 내부 명령입니다.

## 자주 쓰는 예시

```matlab
% 직접 호출 금지: 항상 고수준 KbTriggerWait 사용
triggerTime = KbTriggerWait(KbName('5%'));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `KeysUsage` | 대기할 트리거 키 코드(Linux·Windows에서는 키 코드 벡터 지정 가능) | 필수 |
| `deviceNumber` | 스캔할 HID 장치 번호(Windows에서는 키보드·마우스 개별 구분 불가) | 번호가 가장 낮은 첫 키보드·키패드·마우스 |
| `secs` *(반환)* | 트리거 키가 감지된 시각(`GetSecs`) | — |

## 주의할 점

- 공식 문서에서 직접 호출을 금지하며, macOS에서는 아예 지원되지 않으므로 항상 상위 래퍼 함수인 `KbTriggerWait()`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbTriggerWait](https://psychtoolbox.org/docs/PsychHID-KbTriggerWait) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [KbTriggerWait](../PsychBasic/KbTriggerWait.md)</sub>
