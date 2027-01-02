# DriftDemo — Screen('DrawTexture') 기본 애니메이션 격자 데모

> 📘 원문 번역본: [DriftDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DriftDemo.md)

`Screen('DrawTexture')`로 미리 생성한 격자 `Texture` 프레임을 순차 재생해 움직이는 사인파 격자를 보여 주는 입문 데모입니다. Psychtoolbox-3에서 옛 `Screen('CopyWindow')`를 대체하는 가장 단순한 프레임 애니메이션 구조를 익힐 때 참고합니다.

## 자주 쓰는 예시

```matlab
DriftDemo;  % 미리 만든 격자 Texture 프레임으로 기본 애니메이션 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 기본 설정(30도 기울기 격자)으로 실행 | — |

## 주의할 점

- `Screen('DrawTexture')`는 MATLAB 이미지 행렬 표시에 사용하고, 선·사각형·타원 같은 기본 도형은 오프스크린 창에 미리 그리기보다 애니메이션 루프에서 표시 창에 직접 그리는 것이 효율적입니다.
- 격자·Gabor 자극을 실제로 구현할 때는 매 프레임을 미리 만들지 않는 `DriftDemo2`, `DriftDemo3`, `DriftDemo4`, `ProceduralGaborDemo`, `GarboriumDemo`, `ProceduralGarboriumDemo`, `DriftWaitDemo`가 훨씬 효율적입니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftDemo](https://psychtoolbox.org/docs/DriftDemo) · 확인: 2026-12-26 · 관련: [DriftDemo2](DriftDemo2.md), [DriftDemo3](DriftDemo3.md), [DriftDemo4](DriftDemo4.md), [DriftWaitDemo](DriftWaitDemo.md), [ProceduralGaborDemo](ProceduralGaborDemo.md), [GarboriumDemo](GarboriumDemo.md), [ProceduralGarboriumDemo](ProceduralGarboriumDemo.md), [DrawTexture](../Screen/DrawTexture.md), [CopyWindow](../Screen/CopyWindow.md)</sub>
