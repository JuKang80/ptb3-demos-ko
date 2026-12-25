# Datapixx('EnableVideoHorizontalOverlay') — 수평 오버레이 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableVideoHorizontalOverlay
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableVideoHorizontalOverlay');`

수평 오버레이는 비디오 프레임의 왼쪽 절반과 오른쪽 절반을 따로 합성(블렌딩)할 두 이미지로 취급해요. 합성된 이미지는 디스플레이 전체를 채우도록 늘어나요. 예를 들어 그래픽 보드가 2048x768 이미지를 만들면 최종 디스플레이는 주로 왼쪽 1024x768 이미지로 이루어지고, 일부가 오른쪽 1024x768 이미지로 덮여요. 합성은 `Datapixx('SetVideoHorizontalOverlayBounds', boundsRect)`로 정한 직사각형 안에서 이뤄져요. 경계 직사각형 안에서는 `Datapixx('SetVideoHorizontalOverlayAlpha', alphaTable)`로 정한 알파 함수에 따라 두 이미지가 블렌딩돼요.

`SetVideoHorizontalOverlayBounds`는 비디오 프레임마다 여러 번 호출할 수 있어서, 수평 오버레이로 OpenGL 페이지 Flip을 기다리지 않고 지연이 매우 낮은 시선 연동 디스플레이를 만들 수 있어요. 예시는 `DatapixxGazeContingentDemo.m`을 보라고 안내해요.

원문은 overlayed로 적어요.
[역주] overlaid의 오타예요.

같이 보기: `DisableVideoHorizontalOverlay`, `SetVideoHorizontalOverlayBounds`, `SetVideoHorizontalOverlayAlpha`
