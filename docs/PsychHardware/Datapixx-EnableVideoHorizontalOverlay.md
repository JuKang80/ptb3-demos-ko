# Datapixx('EnableVideoHorizontalOverlay') — 비디오 수평 오버레이 켜기

> 📘 원문 번역본: [Datapixx('EnableVideoHorizontalOverlay') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableVideoHorizontalOverlay.md)

비디오 프레임의 왼쪽 절반과 오른쪽 절반을 두 이미지로 취급해 지정한 사각형 영역에서 알파 블렌딩으로 합성해 전체 화면에 표시하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('EnableVideoHorizontalOverlay');
Datapixx('SetVideoHorizontalOverlayBounds', [200 150 600 450]);
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableVideoHorizontalOverlay'`만 전달 | — |

## 주의할 점

- 예를 들어 그래픽 카드가 `2048×768` 이미지를 출력하면 왼쪽 `1024×768` 이미지를 기본으로 표시하고, `SetVideoHorizontalOverlayBounds`로 지정한 사각형 안에 오른쪽 `1024×768` 이미지를 `SetVideoHorizontalOverlayAlpha` 테이블에 따라 블렌딩합니다.
- `SetVideoHorizontalOverlayBounds`는 한 비디오 프레임 안에서도 여러 번 갱신할 수 있어, OpenGL Flip을 기다리지 않는 초저지연 시선 조건부 디스플레이를 구현할 때 활용합니다(예제: `DatapixxGazeContingentDemo.m`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableVideoHorizontalOverlay](https://psychtoolbox.org/docs/Datapixx-EnableVideoHorizontalOverlay) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableVideoHorizontalOverlay')](Datapixx-DisableVideoHorizontalOverlay.md), [Datapixx('SetVideoHorizontalOverlayBounds')](Datapixx-SetVideoHorizontalOverlayBounds.md), [Datapixx('SetVideoHorizontalOverlayAlpha')](Datapixx-SetVideoHorizontalOverlayAlpha.md)</sub>
