# Datapixx('SetVideoHorizontalOverlayAlpha') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayAlpha
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoHorizontalOverlayAlpha') — 수평 오버레이 알파 함수 설정](../../docs/PsychHardware/Datapixx-SetVideoHorizontalOverlayAlpha.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoHorizontalOverlayAlpha', alphaTable);
```

수평 오버레이(horizontal overlay)는 비디오 프레임의 왼쪽 절반과 오른쪽 절반을 합성(composite) 또는 블렌딩(blend)되는 두 개의 개별 이미지로 취급합니다. 결과 블렌딩 이미지는 전체 디스플레이를 채우도록 늘어납니다. 예를 들어 그래픽 보드가 2048×768 이미지를 생성하고 있다면, 최종 디스플레이는 주로 왼쪽 1024×768 이미지로 구성되며 일부 영역에 오른쪽 1024×768 이미지가 겹쳐 표시됩니다. 합성은 `Datapixx('SetVideoHorizontalOverlayBounds', boundsRect)`로 정의된 사각형 영역 안에서 수행됩니다. 이 경계 사각형 안에서는 `Datapixx('SetVideoHorizontalOverlayAlpha', alphaTable)`을 호출하여 정의한 알파(alpha) 함수에 따라 두 이미지가 블렌딩됩니다. `SetVideoHorizontalOverlayBounds`는 비디오 프레임당 여러 번 호출할 수 있으므로, 수평 오버레이를 사용하면 OpenGL 페이지 플립(page flip)을 기다리지 않고도 매우 낮은 지연 시간의 시선 연동 디스플레이(gaze-contingent display)를 생성할 수 있습니다.

- `alphaTable`: 512개 항목의 `XALPHA` 함수 뒤에 512개 항목의 `YALPHA` 함수가 이어지는 1024요소 배열입니다. `boundsRect` 내부의 각 픽셀에 대해, `boundsRect` 왼쪽 가장자리로부터의 거리가 `XALPHA` 함수의 인덱스로 사용되고, `boundsRect` 위쪽 가장자리로부터의 거리가 `YALPHA` 함수의 인덱스로 사용됩니다. `XALPHA`와 `YALPHA` 값을 서로 곱하여 해당 픽셀에 사용할 최종 `ALPHA` 값을 계산합니다. 이 방식을 사용하면 사각형이나 가우시안(gaussian)과 같은 모든 분리 가능한 2D(separable 2D) 알파 함수를 생성할 수 있습니다. `ALPHA` 값이 `0`이면 최종 픽셀이 전적으로 왼쪽 절반 비디오 이미지에서 가져와집니다. `ALPHA` 값이 `1`이면 최종 픽셀이 전적으로 오른쪽 절반 비디오 이미지에서 가져와집니다. 중간 `ALPHA` 값은 왼쪽/오른쪽 절반 비디오 이미지가 블렌딩되어 합성된 결과를 만듭니다. DATAPixx는 전원이 켜질 때 모든 `ALPHA` 값이 `1`로 초기화되므로, 기본적으로 `boundsRect`에는 오른쪽 절반 이미지로만 이루어진 불투명한 오버레이가 표시됩니다.

예시는 `DatapixxGazeContingentDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`EnableVideoHorizontalOverlay`, `SetVideoHorizontalOverlayBounds`
