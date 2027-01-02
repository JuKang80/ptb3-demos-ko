# DriftingMaskedGratingTutorial — 마스킹된 이동 격자 튜토리얼

> 📘 원문 번역본: [DriftingMaskedGratingTutorial — 원문 충실 번역](../../docs-full-ko/PsychDemos/DriftingMaskedGratingTutorial.md)

정적 사인 격자 `Texture` 하나의 부분 영역(`srcRect`)을 매 프레임 이동시켜 애니메이션 격자를 그리는 입문 튜토리얼입니다. 알파 블렌딩 기반 가우시안 투명도 마스크, 회전 그리기, `Screen('Flip')` 프레임 타이밍 제어를 단계별로 시연합니다.

## 자주 쓰는 예시

```matlab
DriftingMaskedGratingTutorial;                 % 기본값(30도, 1 cyc/s, 0.05 cyc/px, 마스크 적용)
DriftingMaskedGratingTutorial(45, 2, 0.04, 1); % 45도, 초당 2사이클, 가우시안 마스크 적용
DriftingMaskedGratingTutorial(0, 1, 0.05, 0);  % 마스크 없이 사각형 격자만 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `angle` | 수직 방향 기준 격자 각도(도) | `30` |
| `cyclespersecond` | 격자 이동 속도(초당 사이클 수) | `1` |
| `f` | 공간 주파수(픽셀당 사이클 수) | `0.05` |
| `drawmask` | 가우시안 조리개 마스크 적용 여부 (`1`: 적용, `0`: 미적용) | `1` |

## 주의할 점

- 약 20초가 지나거나 아무 키나 누르면 종료하며, 같은 원리에 격자 크기 인자(`gratingsize`)가 추가된 최신 버전은 `DriftDemo2`입니다.
- `Screen('DrawTexture')`는 MATLAB 이미지 행렬 표시에 쓰고, 선·사각형·타원 같은 일반 도형은 오프스크린 창 대신 표시 창에 직접 그리는 것을 권장합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/PsychTutorials/DriftingMaskedGratingTutorial.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftingMaskedGratingTutorial](https://psychtoolbox.org/docs/DriftingMaskedGratingTutorial) · 확인: 2026-12-26 · 관련: [DriftDemo2](DriftDemo2.md), [DriftDemo](DriftDemo.md), [DrawTexture](../Screen/DrawTexture.md), [BlendFunction](../Screen/BlendFunction.md), [Flip](../Screen/Flip.md)</sub>
