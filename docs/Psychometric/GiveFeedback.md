# GiveFeedback — 정오답 청각 비프 피드백 재생

> 📘 원문 번역본: [GiveFeedback — 원문 충실 번역](../../docs-full-ko/Psychometric/GiveFeedback.md)

참가자 응답의 정오 여부에 따라 `Snd`로 짧은 비프음을 재생합니다. 정답(`true` / 0이 아닌 값)이면 1회, 오답(`false` / `0`)이면 0.1초 간격으로 2회 울리고 재생이 끝날 때까지 대기합니다.

## 자주 쓰는 예시

```matlab
% 정답이면 비프 1회, 오답이면 비프 2회 재생
isCorrect = (responseKey == targetKey);
GiveFeedback(isCorrect);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `correct` | 응답 정오 여부 (`1`/`true`: 비프 1회, `0`/`false`: 비프 2회) | 생략 불가 |

## 주의할 점

- 내부에서 8192 Hz 샘플레이트로 `Snd('Play', ...)`를 호출한 뒤 `Snd('Wait')`로 재생 완료를 기다립니다. 호출 중 실행이 잠시 블로킹되므로 정밀한 시각 자극 타이밍 구간에서는 피드백 시점에 주의합니다.
- `PsychPortAudio`와 `Snd`를 같은 실험에서 혼용하면 오디오 장치 충돌이 날 수 있습니다. 정밀 오디오 타이밍이나 동시 재생이 필요하면 `PsychPortAudio`를 직접 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/GiveFeedback](https://psychtoolbox.org/docs/GiveFeedback) · 확인: 2026-12-26 · 관련: [Snd](../PsychBasic/Snd.md), [WaitSecs](../PsychBasic/WaitSecs.md)</sub>
