# PsychRTBox('SerialTrigger') — 시리얼 포트 소프트웨어 트리거 전송

시리얼 포트 연결을 통해 RTBox로 소프트웨어 트리거 신호를 전송해 `'serial'` 이벤트로 기록하는 명령입니다.

## 자주 쓰는 예시

```matlab
sendTime = PsychRTBox('SerialTrigger', boxHandle);
[relTime, events] = PsychRTBox('serial', boxHandle);  % 첫 serial 트리거 기준 상대 시간 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |

## 주의할 점

- 전송된 소프트웨어 트리거는 박스 버퍼에 `'serial'` 이벤트로 저장되며, 이후 `PsychRTBox('serial', ...)`로 해당 트리거 기준 상대 타임스탬프를 조회할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('GetSecs')](PsychRTBox-GetSecs.md), [PsychRTBox('BoxSecs')](PsychRTBox-BoxSecs.md)</sub>
