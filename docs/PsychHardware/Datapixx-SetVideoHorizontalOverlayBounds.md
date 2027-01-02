# Datapixx('SetVideoHorizontalOverlayBounds') — 수평 오버레이 합성 영역 설정

> 📘 원문 번역본: [Datapixx('SetVideoHorizontalOverlayBounds') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoHorizontalOverlayBounds.md)

수평 오버레이 모드에서 비디오 프레임 왼쪽 절반 위에 오른쪽 절반 이미지를 합성할 직사각형 영역을 지정합니다.

## 자주 쓰는 예시

```matlab
boundsRect = [200 200 600 600];   % [left top right bottom] 픽셀 좌표
Datapixx('SetVideoHorizontalOverlayBounds', boundsRect);
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `boundsRect` | 합성 직사각형의 `[left, top, right, bottom]` 픽셀 좌표 4원소 배열 | 필수 |

## 주의할 점

- 수평 오버레이는 프레임 좌·우 절반을 두 이미지로 취급해 전체 화면으로 늘려 표시하며, `boundsRect` 내부는 `SetVideoHorizontalOverlayAlpha`로 지정한 알파 함수에 따라 블렌딩됩니다.
- 한 비디오 프레임 안에서도 여러 번 호출해 갱신할 수 있으므로 OpenGL Flip을 기다리지 않는 초저지연 시선 연동(gaze-contingent) 디스플레이에 유용합니다. 예시는 `DatapixxGazeContingentDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayBounds](https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayBounds) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoHorizontalOverlay')](Datapixx-EnableVideoHorizontalOverlay.md), [Datapixx('SetVideoHorizontalOverlayAlpha')](Datapixx-SetVideoHorizontalOverlayAlpha.md)</sub>
