# FORPCheck — fORP 버튼 눌림 상태 즉시 확인

> 📘 원문 번역본: [FORPCheck — 원문 충실 번역](../../docs-full-ko/PsychHardware/FORPCheck.md)

Current Designs fORP 장치(HH-5-CYL 기준)에서 현재 눌려 있는 버튼과 확인 시각을 `KbCheck`처럼 즉시 조회합니다.

## 자주 쓰는 예시

```matlab
[keyPressed, eventTime] = FORPCheck();
if ~isempty(keyPressed)
    reactionTime = eventTime - stimOnset;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `keyPressed` *(반환)* | 눌린 버튼의 키 이름(아무 버튼도 눌리지 않으면 빈 문자열) | — |
| `eventTime` *(반환)* | 버튼 상태를 확인한 시각(`GetSecs` 기준 초 단위) | — |

## 주의할 점

- 연결된 HID 장치를 순회하는 데 시간이 걸릴 수 있으므로, 실험 중에는 불필요한 USB 장치를 분리해 조회 대상을 줄이는 편이 유리합니다.
- 시간 제한을 두고 버튼 입력을 기다릴 때는 `FORPWait`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/FORPCheck](https://psychtoolbox.org/docs/FORPCheck) · 확인: 2026-12-25 · 관련: [FORP](FORP.md), [FORPWait](FORPWait.md), [FORPQueueClear](FORPQueueClear.md), [GetSecs](../PsychBasic/GetSecs.md)</sub>
