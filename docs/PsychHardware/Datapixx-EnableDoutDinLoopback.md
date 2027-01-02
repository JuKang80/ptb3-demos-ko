# Datapixx('EnableDoutDinLoopback') — DOUT-DIN 내부 루프백 켜기

> 📘 원문 번역본: [Datapixx('EnableDoutDinLoopback') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableDoutDinLoopback.md)

디지털 출력(DOUT)에 설정한 비트 값을 대응하는 디지털 입력(DIN) 비트로 내부 연결해 복잡한 트리거나 디지털 파형을 DIN 로깅 시스템으로 검증할 수 있게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableDoutDinLoopback');  % DOUT→DIN 내부 루프백 켜기
Datapixx('RegWrRd');                % 설정 반영 후 DIN 로그로 파형 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableDoutDinLoopback'`만 전달 | — |

## 주의할 점

- 외부 배선 없이 디지털 출력 트리거 타이밍과 파형을 디버깅할 때 유용하며, 관련 예제는 `DatapixxDin*Demo`를 참고합니다.
- 실제 DB-25 커넥터의 외부 입력을 읽기 전에는 반드시 `DisableDoutDinLoopback`으로 해제해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableDoutDinLoopback](https://psychtoolbox.org/docs/Datapixx-EnableDoutDinLoopback) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableDoutDinLoopback')](Datapixx-DisableDoutDinLoopback.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
