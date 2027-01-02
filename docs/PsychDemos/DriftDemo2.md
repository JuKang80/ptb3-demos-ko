# DriftDemo2 — 단일 텍스처와 알파 마스크로 이동 격자 그리기 데모

> 📘 원문 번역본: [DriftDemo2 — 원문 충실 번역](../../docs-full-ko/PsychDemos/DriftDemo2.md)

정적 1차원 코사인 격자 `Texture` 하나만 만들고 매 프레임 `srcRect` 조리개 영역을 이동시켜 2차원 이동 격자를 실시간으로 그리는 데모입니다. 알파 블렌딩 기반 가우시안 투명도 마스크, 회전 그리기, `Screen('Flip')`을 활용한 프레임 타이밍 제어까지 함께 시연합니다.

## 자주 쓰는 예시

```matlab
DriftDemo2;                        % 기본값(30도, 1 cyc/s, 0.05 cyc/px, 가우시안 마스크, 400px)
DriftDemo2(45, 2, 0.04, 1, 300);   % 45도, 초당 2사이클, 크기 300px 마스크 격자
DriftDemo2(0, 1, 0.05, 0);         % 가우시안 마스크 없이 사각형 격자만 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `angle` | 수직 방향 기준 격자 회전 각도(도) | `30` |
| `cyclespersecond` | 격자 이동 속도(초당 사이클 수) | `1` |
| `f` | 공간 주파수(픽셀당 사이클 수) | `0.05` |
| `drawmask` | 가우시안 투명도 조리개 마스크 적용 여부 (`1`: 적용, `0`: 미적용) | `1` |
| `gratingsize` | 화면에 보이는 격자 패치 크기(픽셀) | `400` |

## 주의할 점

- 약 20초가 지나거나 아무 키나 누르면 종료합니다.
- `Screen('DrawTexture')`는 MATLAB 이미지 행렬 표시에 쓰고, 선·사각형·타원 같은 일반 도형은 오프스크린 창 대신 표시 창에 직접 그리는 것을 권장합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo2.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftDemo2](https://psychtoolbox.org/docs/DriftDemo2) · 확인: 2026-12-26 · 관련: [DriftDemo](DriftDemo.md), [DriftDemo3](DriftDemo3.md), [DriftDemo4](DriftDemo4.md), [DriftingMaskedGratingTutorial](DriftingMaskedGratingTutorial.md), [DrawTexture](../Screen/DrawTexture.md), [BlendFunction](../Screen/BlendFunction.md), [Flip](../Screen/Flip.md)</sub>
