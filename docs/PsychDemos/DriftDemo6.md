# DriftDemo6 — GLSL 셰이더로 두 이동 격자 합치기 데모

> 📘 원문 번역본: [DriftDemo6 — 원문 충실 번역](../../docs-full-ko/PsychDemos/DriftDemo6.md)

`Screen('DrawTexture')`와 `MakeTextureDrawShader()`로 만든 GLSL 텍스처 그리기 셰이더를 조합해 원형 조리개 격자와 외곽 고리(annulus) 격자를 단일 패스로 빠르게 합성하는 데모입니다. 격자 패턴을 휘도 채널에, 조리개 마스크를 같은 텍스처의 알파 채널에 저장해 알파 채널은 고정한 채 휘도 채널만 이동시킵니다.

## 자주 쓰는 예시

```matlab
DriftDemo6;              % 기본값(30도, 1 cyc/s, 0.05 cyc/px)으로 실행
DriftDemo6(45, 2, 0.04); % 45도, 초당 2사이클, 공간 주파수 0.04 cyc/px
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `angle` | 수직 방향 기준 격자 각도(도) | `30` |
| `cyclespersecond` | 격자 이동 속도(초당 사이클 수) | `1` |
| `f` | 격자 공간 주파수(픽셀당 사이클 수) | `0.05` |

## 주의할 점

- GLSL 셰이더를 지원하는 최신 그래픽 하드웨어가 필요하며, 미지원 환경에서는 중단됩니다. 구형 하드웨어에서는 알파 블렌딩을 쓰는 `DriftDemo5`를 사용합니다.
- 60초가 지나거나 아무 키나 누르면 종료합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo6.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftDemo6](https://psychtoolbox.org/docs/DriftDemo6) · 확인: 2026-12-26 · 관련: [DriftDemo5](DriftDemo5.md), [DrawTexture](../Screen/DrawTexture.md), [MakeTextureDrawShader](../PsychGLImageProcessing/MakeTextureDrawShader.md)</sub>
