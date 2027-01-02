# DriftDemo5 — 알파 블렌딩과 색 버퍼 마스킹 이중 격자 데모

> 📘 원문 번역본: [DriftDemo5 — 원문 충실 번역](../../docs-full-ko/PsychDemos/DriftDemo5.md)

`Screen('DrawTexture')`와 알파 블렌딩, 색 버퍼 마스킹을 결합해 원형 조리개 안의 이동 격자와 그 바깥 고리(annulus)에 방향이 다른 두 번째 이동 격자를 함께 그리는 데모입니다. 셰이더 없이도 구형 하드웨어에서 중심-주변(center-surround) 이중 격자를 구현하는 방법을 보여 줍니다.

## 자주 쓰는 예시

```matlab
DriftDemo5;                 % 기본값(30도, 1 cyc/s, 0.05 cyc/px, 마스크 적용)으로 실행
DriftDemo5(45, 2, 0.04, 1); % 45도, 초당 2사이클, 공간 주파수 0.04 cyc/px
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `angle` | 수직 방향 기준 첫 번째 격자 각도(도) | `30` |
| `cyclespersecond` | 격자 이동 속도(초당 사이클 수) | `1` |
| `f` | 격자 공간 주파수(픽셀당 사이클 수) | `0.05` |
| `drawmask` | 가우시안 조리개 마스크 적용 여부 (`1`: 적용, `0`: 미적용) | `1` |

## 주의할 점

- 20초가 지나거나 아무 키나 누르면 종료합니다.
- GLSL 셰이더를 지원하는 최신 GPU에서는 단일 패스로 더 빠르고 간결하게 처리하는 `DriftDemo6` 방식을 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo5.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftDemo5](https://psychtoolbox.org/docs/DriftDemo5) · 확인: 2026-12-26 · 관련: [DriftDemo](DriftDemo.md), [DriftDemo2](DriftDemo2.md), [DriftDemo6](DriftDemo6.md), [DrawTexture](../Screen/DrawTexture.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
