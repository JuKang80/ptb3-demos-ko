# Datapixx('DisableVideoHorizontalOverlay') — 비디오 수평 오버레이 블렌딩 끄기

> 📘 원문 번역본: [Datapixx('DisableVideoHorizontalOverlay') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableVideoHorizontalOverlay.md)

비디오 프레임의 왼쪽 절반과 오른쪽 절반을 알파 블렌딩해 합성하는 수평 오버레이 기능을 끄는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableVideoHorizontalOverlay');  % 좌우 비디오 프레임 수평 오버레이 끄기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableVideoHorizontalOverlay'`만 전달 | — |

## 주의할 점

- 수평 오버레이를 이용한 저지연 시선 조건부 디스플레이 실험이 끝난 뒤 일반 화면 출력으로 되돌릴 때 호출하고 `RegWrRd`로 반영합니다.
- 오버레이 경계와 알파 설정 방법은 `EnableVideoHorizontalOverlay` 문서와 `DatapixxGazeContingentDemo.m` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableVideoHorizontalOverlay](https://psychtoolbox.org/docs/Datapixx-DisableVideoHorizontalOverlay) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoHorizontalOverlay')](Datapixx-EnableVideoHorizontalOverlay.md), [Datapixx('SetVideoHorizontalOverlayBounds')](Datapixx-SetVideoHorizontalOverlayBounds.md), [Datapixx('SetVideoHorizontalOverlayAlpha')](Datapixx-SetVideoHorizontalOverlayAlpha.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
