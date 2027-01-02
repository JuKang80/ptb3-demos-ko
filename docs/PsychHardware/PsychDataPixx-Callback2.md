# PsychDataPixx(2) — 버퍼 스왑 완료 뒤 내부 콜백

Psychtoolbox 이미징 파이프라인이 버퍼 스왑(buffer swap)을 성공적으로 마친 뒤 스왑 카운터를 증가시키고 타임스탬프를 기록하기 위해 호출하는 내부 콜백입니다.

## 자주 쓰는 예시

```matlab
% 내부 전용 콜백: Flip 완료 후 Flip 일련번호는 아래 명령으로 조회
flipCount = PsychDataPixx('FlipCount');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `2` | 버퍼 스왑 완료 후처리 내부 콜백 식별자 | 필수 |

## 주의할 점

- 이미징 파이프라인 내부에서 자동 실행되는 콜백이므로 사용자 스크립트에서 직접 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('FlipCount')](PsychDataPixx-FlipCount.md), [PsychDataPixx(0)](PsychDataPixx-Callback0.md), [PsychDataPixx(3)](PsychDataPixx-Callback3.md)</sub>
