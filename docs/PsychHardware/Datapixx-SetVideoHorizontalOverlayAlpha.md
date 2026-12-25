# Datapixx('SetVideoHorizontalOverlayAlpha') — 수평 오버레이 알파 함수 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayAlpha
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoHorizontalOverlayAlpha', alphaTable);`

수평 오버레이는 비디오 프레임의 왼쪽 절반과 오른쪽 절반을 따로 합성(블렌딩)할 두 이미지로 취급해요. 합성된 이미지는 디스플레이 전체를 채우도록 늘어나요. 예를 들어 그래픽 보드가 2048x768 이미지를 만들면 최종 디스플레이는 주로 왼쪽 1024x768 이미지로 이루어지고, 일부가 오른쪽 1024x768 이미지로 덮여요. 합성은 `Datapixx('SetVideoHorizontalOverlayBounds', boundsRect)`로 정한 직사각형 안에서 이뤄지고, 그 안에서는 이 명령으로 정한 알파 함수에 따라 두 이미지가 블렌딩돼요. `SetVideoHorizontalOverlayBounds`는 비디오 프레임마다 여러 번 호출할 수 있어서, 수평 오버레이로 OpenGL 페이지 Flip을 기다리지 않고 지연이 매우 낮은 시선 연동 디스플레이를 만들 수 있어요.

`alphaTable`은 512개 항목의 XALPHA 함수 뒤에 512개 항목의 YALPHA 함수가 이어지는 1024원소 배열이에요. `boundsRect` 안 픽셀마다 왼쪽 경계에서 떨어진 거리를 XALPHA 함수의 인덱스로, 위쪽 경계에서 떨어진 거리를 YALPHA 함수의 인덱스로 써요. XALPHA 값과 YALPHA 값을 곱해 그 픽셀의 최종 ALPHA 값을 계산해요. 이 방식이면 직사각형이나 가우시안 같은 분리 가능한 2차원 알파 함수를 만들 수 있어요. ALPHA가 0이면 최종 픽셀을 전부 왼쪽 절반 이미지에서 가져오고, 1이면 전부 오른쪽 절반 이미지에서 가져와요. 중간 값이면 왼쪽·오른쪽 절반 이미지를 블렌딩한 합성이 돼요. DATAPixx는 전원을 켜면 모든 ALPHA 값이 1로 초기화돼서, 기본 상태에서는 `boundsRect`에 오른쪽 절반 이미지로 이루어진 단색 오버레이가 그대로 보여요. 예시는 `DatapixxGazeContingentDemo.m`을 보라고 안내해요.

원문은 overlayed, gaussians로 적어요.
[역주] overlayed는 overlaid의 오타이고, gaussians는 고유명에서 온 말이라 대문자 Gaussians가 맞아요.

같이 보기: `EnableVideoHorizontalOverlay`, `SetVideoHorizontalOverlayBounds`
