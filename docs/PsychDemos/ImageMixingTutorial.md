# ImageMixingTutorial — 알파 마스크로 두 이미지 섞기 튜토리얼

> 📘 원문 번역본: [ImageMixingTutorial — 원문 충실 번역](../../docs-full-ko/PsychDemos/ImageMixingTutorial.md)

Alpha 블렌딩, 오프스크린 창, 영상 처리 셰이더를 조합해 두 자극 이미지를 동적 가중치 마스크로 섞는 튜토리얼입니다. 복잡한 시선 연동 표시나 동적 양안 경합 자극을 구현할 때 유용합니다.

## 자주 쓰는 예시

```matlab
ImageMixingTutorial;          % 기본 설정(mode=1, ms=200)으로 동적 이미지 블렌딩 시연
ImageMixingTutorial(1, 200);  % 모드와 파라미터를 지정해 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 실행 모드 선택 인자(상세 옵션은 소스 코드 참고) | `1` |
| `ms` | 마스크·타이밍 관련 선택 인자(상세 의미는 소스 코드 참고) | `200` |
| `myimgfile` | 사용할 사용자 이미지 파일 경로(상세 제약은 소스 코드 참고) | 기본 이미지 |

## 주의할 점

- 오프스크린 창(`masktex`)에 0~1 정규화 회색조(빨강 채널)로 섞기 가중치를 그린 뒤 `WeightedColorComponentSum` 셰이더 등으로 온스크린 창의 Alpha 채널에 옮겨 두 이미지를 블렌딩하는 5단계 구조로 동작합니다.
- 키보드로 처리 단계를 오가며 결과를 확인하고 마우스 커서로 동적 마스크를 직접 그릴 수 있으며, 실제 실험 패러다임에 적용하려면 소스 코드를 정독해 맞춤 수정해야 합니다.
- 단순한 시선 연동·경합 자극이나 간단한 이미지 블렌딩에는 `GazeContingentDemo`, `GazeContingentTutorial`, `BubbleDemo`, `SimpleImageMixingDemo`를 먼저 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/PsychTutorials/ImageMixingTutorial.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ImageMixingTutorial](https://psychtoolbox.org/docs/ImageMixingTutorial) · 확인: 2026-12-26 · 관련: [SimpleImageMixingDemo](SimpleImageMixingDemo.md), [GazeContingentDemo](GazeContingentDemo.md), [GazeContingentTutorial](GazeContingentTutorial.md), [BubbleDemo](BubbleDemo.md), [DrawTexture](../Screen/DrawTexture.md), [OpenOffscreenWindow](../Screen/OpenOffscreenWindow.md)</sub>
