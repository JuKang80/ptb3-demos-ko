# SimpleImageMixingDemo — 셰이더로 두 이미지 모핑하기

> 📘 원문 번역본: [SimpleImageMixingDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SimpleImageMixingDemo.md)

균일하지 않은 Alpha(투명도) 마스크와 셰이더를 사용해 두 이미지·Texture를 앞뒤로 모핑하는 간단한 데모입니다.

## 자주 쓰는 예시

```matlab
SimpleImageMixingDemo;                  % 기본 'gaussian' 마스크로 두 이미지 모핑
SimpleImageMixingDemo('ramp');          % 왼쪽→오른쪽 램프 마스크로 모핑
SimpleImageMixingDemo('gaussian', 1);   % 모핑 결과 대신 투명도 마스크만 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `morphType` | 사용할 투명도 마스크 종류 (`'gaussian'` 또는 `'ramp'`) | `'gaussian'` |
| `showMaskOnly` | 표시 모드 (`0`: 모핑 결과 표시, `1`: 투명도 마스크만 표시) | `0` |

## 주의할 점

- 데모에서는 가우시안과 좌→우 램프 마스크만 예시로 쓰지만, 실제로는 원하는 임의의 투명도 마스크 패턴을 적용할 수 있습니다.
- Mario Kleiner의 `ImageMixingTutorial.m`을 바탕으로 작성된 간략 데모이므로, 단계별 구현 원리는 `ImageMixingTutorial`을 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/SimpleImageMixingDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SimpleImageMixingDemo](https://psychtoolbox.org/docs/SimpleImageMixingDemo) · 확인: 2026-12-26 · 관련: [ImageMixingTutorial](ImageMixingTutorial.md)</sub>
