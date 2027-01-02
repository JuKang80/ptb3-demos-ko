# ProceduralSmoothedDiscsDemo — 절차적 부드러운 원판 다수 일괄 그리기

> 📘 원문 번역본: [ProceduralSmoothedDiscsDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ProceduralSmoothedDiscsDemo.md)

`Screen('DrawTextures')`와 절차적 셰이더를 사용해 가장자리가 부드러운 원판 여러 개를 화면 가득 빠르게 그리는 데모입니다.

## 자주 쓰는 예시

```matlab
ProceduralSmoothedDiscsDemo;       % 기본 200개 부드러운 원판 일괄 그리기
ProceduralSmoothedDiscsDemo(500);  % 원판 개수를 500개로 늘려 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ndiscs` | 한 화면에 일괄로 그릴 부드러운 원판 개수 | `200` |

## 주의할 점

- 비슷한 자극을 대량으로 그릴 때 `Screen('DrawTextures')` 일괄 호출로 렌더링 성능을 높이는 패턴을 시연합니다.
- 원판들에 추가 마스크를 씌우는 예제는 `ProceduralSmoothedDiscMaskDemo`를 참고하며, 파일 위치는 `Psychtoolbox/PsychDemos/ProceduralSmoothedDiscsDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ProceduralSmoothedDiscsDemo](https://psychtoolbox.org/docs/ProceduralSmoothedDiscsDemo) · 확인: 2026-12-26 · 관련: [CreateProceduralSmoothedDisc](../PsychGLImageProcessing/CreateProceduralSmoothedDisc.md), [ProceduralSmoothedDiscMaskDemo](ProceduralSmoothedDiscMaskDemo.md), [DrawTextures](../Screen/DrawTextures.md)</sub>
