# ProceduralSmoothedDiscMaskDemo — 부드러운 원판 마스크 안의 원판 일괄 그리기

> 📘 원문 번역본: [ProceduralSmoothedDiscMaskDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ProceduralSmoothedDiscMaskDemo.md)

`Screen('DrawTextures')`와 절차적 셰이더를 결합해 가장자리가 부드러운 원판 수백 개를 가운데 원판 마스크 영역 안에 일괄 렌더링하는 데모입니다.

## 자주 쓰는 예시

```matlab
ProceduralSmoothedDiscMaskDemo;       % 기본 700개 원판을 마스크 안에 그리기
ProceduralSmoothedDiscMaskDemo(300);  % 원판 개수를 300개로 지정해 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ndiscs` | 마스크 안에 일괄로 그릴 부드러운 원판 개수 | `700` |

## 주의할 점

- 비슷한 절차적 자극 다수를 `Screen('DrawTextures')`로 한 번에 제출하고 부드러운 원판 마스크를 씌우는 기법을 확인할 수 있습니다.
- GLSL 셰이더를 지원하는 그래픽 하드웨어가 필요하며, 파일 위치는 `Psychtoolbox/PsychDemos/ProceduralSmoothedDiscMaskDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ProceduralSmoothedDiscMaskDemo](https://psychtoolbox.org/docs/ProceduralSmoothedDiscMaskDemo) · 확인: 2026-12-26 · 관련: [CreateProceduralSmoothedDisc](../PsychGLImageProcessing/CreateProceduralSmoothedDisc.md), [ProceduralSmoothedDiscsDemo](ProceduralSmoothedDiscsDemo.md), [DrawTextures](../Screen/DrawTextures.md)</sub>
