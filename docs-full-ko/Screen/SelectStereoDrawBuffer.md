# Screen('SelectStereoDrawBuffer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-SelectStereoDrawBuffer
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('SelectStereoDrawBuffer') — 스테레오 좌·우안 그리기 버퍼 선택](../../docs/Screen/SelectStereoDrawBuffer.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
currentbuffer = Screen('SelectStereoDrawBuffer', windowPtr [, bufferid] [, param1]);
```

스테레오 디스플레이 모드에서 그리기 명령의 대상 버퍼를 선택하거나, 현재/이전 버퍼 선택 상태를 `'currentbuffer'`로 반환합니다.

이 함수는 스테레오 모드에서만 적용되며 모노(mono) 모드에서는 아무 동작도 하지 않습니다.

`"windowPtr"`은 온스크린 스테레오 창의 포인터입니다.

`"bufferid"`(선택 사항)는 좌안(left-eye) 버퍼를 선택할 때 `0`, 우안(right-eye) 버퍼를 선택할 때 `1`입니다. 그리기 버퍼 선택을 다시 확립하려면 매 `Screen('Flip')` 명령 이후 또는 오프스크린 창에 그린 이후에 이 명령을 다시 호출해야 합니다. 그렇지 않으면 그리기 연산의 결과가 정의되지 않으며(undefined) 대부분 의도한 것과 다른 결과가 나타납니다.

`"param1"`(선택 사항)은 활성 스테레오 모드에 따라 의미가 달라지는 매개변수입니다.

`stereoMode` `1` 및 `11`(프레임 순차 스테레오, frame sequential stereo)에서는 자극 제시 시점(stimulus onset)이 짝수 비디오 주사 구간(값 `0`)에서 일어날지 홀수 구간(값 `1`)에서 일어날지를 선택할 수 있습니다. 짝수와 홀수 구간은 각각 좌안 또는 우안 뷰에 대응하므로, 이를 통해 자극 제시를 좌안에서 시작할지 우안에서 시작할지 선택할 수 있습니다.

스테레오 디스플레이 모드를 사용하려는 경우 이미징 파이프라인(imaging pipeline)도 함께 활성화하는 것을 권장합니다. 이미징 파이프라인은 매우 오래된 하드웨어(대략 2007년 이전)에서는 동작하지 않지만, 특히 실제 3D 그리기에 저수준 OpenGL을 사용할 때 훨씬 신뢰할 수 있는 스테레오 동작을 제공합니다. 또한 애너글리프(anaglyph) 스테레오의 게인(gain) 및 기타 설정 등 스테레오 제시의 여러 측면을 매개변수화할 수 있게 해 줍니다.

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md), [Flip](Flip.md)
