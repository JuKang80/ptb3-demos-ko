# FORPWait — fORP 버튼 누름을 지정 시간 동안 대기

> 📘 원문 번역본: [FORPWait — 원문 충실 번역](../../docs-full-ko/PsychHardware/FORPWait.md)

Current Designs fORP 장치(HH-5-CYL 기준)에서 버튼이 눌리거나 제한 시간이 지날 때까지 대기합니다.

## 자주 쓰는 예시

```matlab
[keyPressed, eventTime] = FORPWait(3.0);   % 최대 3초 대기
if ~isempty(keyPressed)
    reactionTime = eventTime - stimOnset;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `seconds` | 버튼 입력을 기다릴 최대 시간(초) | 버튼이 눌릴 때까지 무한 대기 |
| `keyPressed` *(반환)* | 눌린 버튼 값(제한 시간 내 입력이 없으면 빈 값) | — |
| `eventTime` *(반환)* | 입력 확인 시각(`GetSecs` 기준 초 단위) | — |

## 주의할 점

- HH-5-CYL 장비는 제조사·제품명 문자열을 반환하지 않아 내부적으로 `PsychHID('Devices')`의 `VendorID`로 장치를 식별합니다.
- 다른 HID 장치에 `GetReport`를 호출하기 전에 기존 장치의 콜백 핸들러를 `ReceiveReportsStop`으로 먼저 닫아야 충돌을 피할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/FORPWait](https://psychtoolbox.org/docs/FORPWait) · 확인: 2026-12-25 · 관련: [FORP](FORP.md), [FORPCheck](FORPCheck.md), [FORPQueueClear](FORPQueueClear.md), [PsychHID](PsychHID.md), [KbWait](../PsychBasic/KbWait.md)</sub>
