# PsychRTBox('TTL') — DB-25 포트로 TTL 이벤트 코드 전송

RTBox의 DB-25 포트를 통해 EEG·외부 장비용 TTL 이벤트 코드를 출력하고 전송 시각과 불확실성 상한을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[timeSent, confidence] = PsychRTBox('TTL', boxHandle, 12);      % 정수 코드 전송
[timeSent, confidence] = PsychRTBox('TTL', boxHandle, '0011');  % 이진 문자열 전송
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `eventCode` | 출력할 이벤트 코드(v5 미만 4비트 `0`~`15`, v5+ 8비트 `0`~`255`, 또는 이진 문자열) | `1` |

## 주의할 점

- EEG 이벤트 코드를 지원하는 v3.0 이후 RTBox에서만 동작하며, DB-25 8번 핀이 최하위 비트(비트 0)에 해당합니다.
- 펄스 지속 시간은 `PsychRTBox('TTLWidth')`, 휴지 극성은 `PsychRTBox('TTLResting')`으로 제어합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('TTLWidth')](PsychRTBox-TTLWidth.md), [PsychRTBox('TTLResting')](PsychRTBox-TTLResting.md)</sub>
