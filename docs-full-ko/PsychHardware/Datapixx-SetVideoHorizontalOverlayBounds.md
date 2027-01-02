# Datapixx('SetVideoHorizontalOverlayBounds') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayBounds
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoHorizontalOverlayBounds') — 수평 오버레이 합성 영역 설정](../../docs/PsychHardware/Datapixx-SetVideoHorizontalOverlayBounds.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoHorizontalOverlayBounds', boundsRect);
```

수평 오버레이(horizontal overlay)는 비디오 프레임의 왼쪽 절반과 오른쪽 절반을 합성(composite) 또는 블렌딩(blend)되는 두 개의 개별 이미지로 취급합니다. 결과 블렌딩 이미지는 전체 디스플레이를 채우도록 늘어납니다. 예를 들어 그래픽 보드가 2048×768 이미지를 생성하고 있다면, 최종 디스플레이는 주로 왼쪽 1024×768 이미지로 구성되며 일부 영역에 오른쪽 1024×768 이미지가 겹쳐 표시됩니다. 합성은 `Datapixx('SetVideoHorizontalOverlayBounds', boundsRect)`로 정의된 사각형 영역 안에서 수행됩니다.

- `boundsRect`: 합성 사각형의 왼쪽/위쪽/오른쪽/아래쪽(left/top/right/bottom) 픽셀 좌표를 담은 4요소 배열입니다. 이 경계 사각형 안에서는 `Datapixx('SetVideoHorizontalOverlayAlpha', alphaTable)`을 호출하여 정의한 알파(alpha) 함수에 따라 두 이미지가 블렌딩됩니다. `SetVideoHorizontalOverlayBounds`는 비디오 프레임당 여러 번 호출할 수 있으므로, 수평 오버레이를 사용하면 OpenGL 페이지 플립(page flip)을 기다리지 않고도 매우 낮은 지연 시간의 시선 연동 디스플레이(gaze-contingent display)를 생성할 수 있습니다.

예시는 `DatapixxGazeContingentDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`EnableVideoHorizontalOverlay`, `SetVideoHorizontalOverlayAlpha`
