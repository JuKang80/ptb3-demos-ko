# Datapixx('DisableDoutDinLoopback') — DOUT-DIN 내부 루프백 끄기

> 📘 원문 번역본: [Datapixx('DisableDoutDinLoopback') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableDoutDinLoopback.md)

디지털 출력(DOUT)에서 디지털 입력(DIN)으로 이어지는 내부 루프백을 끄고, DIN이 외부 DB-25 커넥터의 실제 신호를 읽도록 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableDoutDinLoopback');  % DOUT→DIN 내부 루프백 해제
Datapixx('RegWrRd');                 % 외부 DB-25 DIN 입력 읽기 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableDoutDinLoopback'`만 전달 | — |

## 주의할 점

- `EnableDoutDinLoopback`으로 디지털 출력 파형·트리거를 자체 테스트한 뒤 실제 버튼 박스나 외부 트리거를 읽으려면 반드시 해제합니다.
- 설정 변경 후 `RegWrRd`를 호출해야 장치에 반영되며, 관련 예제는 `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableDoutDinLoopback](https://psychtoolbox.org/docs/Datapixx-DisableDoutDinLoopback) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableDoutDinLoopback')](Datapixx-EnableDoutDinLoopback.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
