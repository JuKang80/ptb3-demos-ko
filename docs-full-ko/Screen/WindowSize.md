# Screen('WindowSize') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-WindowSize
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('WindowSize') — 창 또는 화면의 픽셀 크기 조회](../../docs/Screen/WindowSize.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[width, height]=Screen('WindowSize', windowPointerOrScreenNumber [, realFBSize=0]);
```

창 또는 화면의 너비(`width`)와 높이(`height`)를 픽셀 단위로 반환합니다.

기본적으로는 사용 가능한 픽셀 크기, 즉 사용자 코드가 그릴 수 있는 영역의 크기를 반환합니다. 선택적 `'realFBSize'` 플래그를 `1`로 설정하면 창 프레임버퍼(framebuffer)의 실제 크기를 반환합니다. 특정 스테레오(stereo) 디스플레이 모드나 고색정밀도(high color precision) 디스플레이 모드에서는 조정이 필요하기 때문에 이 두 크기가 서로 다를 수 있습니다. `'realFBSize'`를 `1`로 지정하는 설정은 주로 Psychtoolbox 내부 용도이며 일반적인 사용자 코드용은 아닙니다.

### 관련 항목 (See also)

[Rect](Rect.md) (`Screen('Rect')`)
