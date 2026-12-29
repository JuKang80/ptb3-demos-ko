# Screen('OpenOffscreenWindow') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-OpenOffscreenWindow
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('OpenOffscreenWindow') — 오프스크린 그리기 창 생성](../../docs/Screen/OpenOffscreenWindow.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[windowPtr,rect]=Screen('OpenOffscreenWindow',windowPtrOrScreenNumber [,color] [,rect] [,pixelSize] [,specialFlags] [,multiSample]);
```

오프스크린 창(offscreen window)을 엽니다. 이는 그리기 대상으로 사용할 수 있도록 창처럼 취급되는 단순한 OpenGL 텍스처입니다. 오프스크린 창은 OS-9 Psychtoolbox 시절의 오래된 코드가 계속 동작하도록 유지하거나, 빠른 그리기를 수행한 뒤 나중에 텍스처로 활용할 오프스크린 그리기 캔버스가 필요할 때 사용해야 합니다. 이미 만들어진 Matlab 이미지 행렬을 빠르게 표시하려면 대신 `'MakeTexture'` 명령을 사용하십시오. 훨씬 더 높은 그리기 속도를 제공합니다.

화면(임의의 `windowPtr` 또는 `screenNumber>=0`)을 지정하거나 화면을 지정하지 않을(`screenNumber=-1`) 수 있지만, 실제 화면을 지정하는 경우 `OpenOffscreenWindow`를 호출할 때 해당 화면에 이미 열려 있는 `Screen` 창이 있어야 합니다.

`"color"`는 초기 배경색으로 각 픽셀에 채워 넣을 CLUT 인덱스(스칼라, `[r g b]` 3요소 벡터, 또는 `[r g b a]` 4요소 벡터)이며, 기본값은 흰색(white)입니다.

`"rect"`는 오프스크린 창의 크기를 지정합니다. `"rect"`를 전달하는 경우 최소한 한 픽셀 이상을 포함해야 합니다. `windowPtr`을 전달하면 `"rect"`의 기본값은 전체 창이 되고, `screenNumber`를 전달하면 전체 화면이 되며, `screenNumber`로 `-1`을 전달하면 주 화면(main screen)의 크기가 기본값이 됩니다. (모든 경우 이 새 오프스크린 창을 이후에 참조할 때는 왼쪽 위를 원점으로 하는 자체 좌표계가 사용됩니다.)

`"pixelSize"`는 각 픽셀의 깊이(비트 단위)를 설정합니다. 화면을 지정하지 않으면(`screenNumber=-1`) 기본 `pixelSize`는 `32`이지만, 허용되는 임의의 깊이(`8`, `16`, `24`, `32`)를 지정할 수 있습니다. `pixelSize`로 `0` 또는 `[]`을 전달하면 기본값인 픽셀당 32비트로 대체됩니다. 화면 번호나 `windowPtr`을 지정하면 기본 깊이는 해당 화면 또는 창의 깊이를 따릅니다. `Screen('OpenWindow')`에서 `imagingmode` 플래그를 `0`보다 크게 설정해 이미징 파이프라인을 활성화한 상태로 스크립트를 실행하면, 모든 오프스크린 창은 항상 4개 색상 채널(RGBA)을 가지며 추가로 `64`비트 또는 `128`비트(각각 색상 성분당 16비트 또는 32비트 부동소수점 정밀도)를 선택할 수 있습니다. `64`비트를 선택했는데 하드웨어가 이를 부동소수점 정밀도로 지원하지 않는 경우, 대신 색상 채널당 15비트 정밀도의 부호 있는 정수(signed integer) 형식을 시도합니다. OpenGL-ES 하드웨어에서는 32 bpc 부동소수점 형식 또는 8비트 정수 형식만 지원되므로, `32`를 초과하는 `pixelSize`는 가능한 경우 항상 별도 알림 없이 픽셀당 `128`비트로 자동 상향됩니다.

`'specialFlags'`는 특수 속성을 설정하는 선택적 매개변수로, 기본값은 `0`입니다.

- `1`: 가능한 경우 오프스크린 창을 `GL_TEXTURE_2D` 형식으로 생성합니다. 현재 `GL_TEXTURE_2D` 형식의 사용은 `specialFlags` 설정 `2`와 자동으로 호환되지 않습니다.
- `2`: 오프스크린 창을 특히 높은 정밀도로 그립니다. 자세한 설명은 `Screen('DrawTexture')` 도움말의 `specialFlags` 설정 `2`를 참고하십시오.
- `8`: `GL_TEXTURE_2D` 텍스처에 대한 자동 밉맵 생성(mipmap-generation)을 방지합니다.
- `32`: `Screen('Close')` 호출로 오프스크린 창이 자동으로 닫히는 것을 방지합니다.

`'multiSample'`은 안티앨리어싱(anti-aliased) 그리기에 사용할 샘플 수로, 선택적 매개변수입니다. 생략 시 기본값은 `0`이며, 즉 이 오프스크린 창에 그릴 때 안티앨리어싱이 수행되지 않습니다. `0`보다 큰 양의 샘플 수를 설정하고 시스템이 오프스크린 창에 대한 안티앨리어싱 그리기를 지원하며 이미징 파이프라인이 활성화되어 있으면, `Screen`은 안티앨리어싱을 위해 픽셀당 최소한 요청한 수 이상의 샘플로 오프스크린 창을 할당하려고 시도하며, 하드웨어가 요청한 수를 처리할 수 없는 경우 더 낮은 수로 안전하게 폴백(fallback)합니다. 단, 안티앨리어싱된 오프스크린 창은 `Screen('TransformTexture')`의 변환이나 `Screen('DrawTexture')`를 통한 그리기에 직접 사용할 수 없다는 점에 유의하십시오(이는 하드웨어 제약입니다). 안티앨리어싱된 오프스크린 창의 내용을 표시하거나 사용하려면 먼저 같은 크기와 색상 형식(동일한 `'rect'` 및 `'pixelSize'` 매개변수)의 일반 오프스크린 창을 생성한 뒤 `Screen('CopyWindow', antialiasedWindowhandle, normalWindowhandle);`을 사용해 내용을 일반 오프스크린 창으로 복사해야 합니다. 이 복사 과정에서 안티앨리어싱되고 표시 가능한 콘텐츠로의 실제 변환이 수행됩니다. 이미징 파이프라인이 비활성화되어 있으면 `'multiSample'` 매개변수는 별도 경고 없이 무시됩니다.

참고(NOTE): `Screen`의 창은 `Screen`만 인식하므로 반드시 `Screen`을 통해 닫아야 합니다(예: `Screen('Close', w)`). Matlab은 `Screen`의 창에 대해 전혀 알지 못하므로 Matlab의 `CLOSE` 명령은 `Screen`의 창에 동작하지 않습니다.

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md)
