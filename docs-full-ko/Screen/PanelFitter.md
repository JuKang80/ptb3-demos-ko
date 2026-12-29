# Screen('PanelFitter') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-PanelFitter
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('PanelFitter') — 내장 패널 피터 영역·회전 설정](../../docs/Screen/PanelFitter.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldParams = Screen('PanelFitter', windowPtr [, newParams]);
```

내장 패널 피터(builtin panel fitter)의 동작 매개변수를 변경합니다.

소스 프레임버퍼(source framebuffer)의 크기는 `Screen('OpenWindow')`의 `'clientRect'` 매개변수로 지정되며, 대상 프레임버퍼(destination framebuffer)의 크기는 같은 함수의 `'rect'` 매개변수로 지정됩니다. 패널 피터의 기본 동작은 소스 콘텐츠를 대상 버퍼에 완전히 맞도록 크기를 조정(rescale)하는 것이며, 사용자가 소스 프레임버퍼와 대상 프레임버퍼가 이미 같은 종횡비(aspect ratio)를 갖도록 신경 쓰지 않는 한 종횡비가 유지되지 않을 수 있습니다.

이 함수를 사용하면 새로운 소스(`src`) 및 대상(`dst`) 사각형을 정의할 수 있으며, 이를 통해 스케일링(scaling) 및 필터링(filtering) 속성이 암묵적으로 결정됩니다. 선택적으로 `'newParams'`에 새 설정을 전달할 수 있으며 기존 설정이 `'oldParams'`로 반환됩니다. 또한 이 함수는 출력 이미지를 회전시키기 위한 회전 각도도 정의할 수 있습니다. 매개변수는 다음과 같은 11개 요소의 벡터 형식입니다.

```matlab
params = [srcX0, srcY0, srcX1, srcY1, dstX0, dstY0, dstX1, dstY1, angle, rotCX, rotCY];
```

이 튜플은 (스케일링된) 블릿(`(scaled)blit`)을 위한 소스 및 대상 사각형의 왼쪽 위와 오른쪽 아래 `(x, y)` 모서리 좌표를 정의하며, 디스플레이 회전이 요청된 경우 회전 각도 `'angle'`을 정의합니다. `angle`, `rotCX`, `rotCY` 매개변수는 선택 사항이며 생략 시 `0`(즉, 회전 없음)으로 간주됩니다. 회전이 요청된 경우 `rotCX`와 `rotCY`는 회전 중심(center of rotation)을 정의합니다.

보통 이 함수를 직접 호출하기보다는 `PsychImaging()`과 그 `'UsePanelFitter'` 설정 코드 같은 상위 수준 설정 루틴에 작업을 맡깁니다.

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md)
