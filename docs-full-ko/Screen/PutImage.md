# Screen('PutImage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-PutImage
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('PutImage') — 이미지 행렬을 창에 직접 복사](../../docs/Screen/PutImage.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('PutImage', windowPtr, imageArray [,rect])
```

행렬 `"imageArray"`를 창에 매우 느리게 복사합니다.

이 함수는 OpenGL-ES 임베디드 그래픽 하드웨어에서는 지원되지 않으며 앞으로도 지원되지 않을 것입니다.

`"rect"`는 창 좌표(window coordinates) 기준입니다. 전체 이미지가 `"rect"`에 복사되며, 필요한 경우 크기가 조정(scaling)됩니다. `rect`의 기본값은 `imageArray`의 사각형 크기를 창 중앙에 배치한 영역입니다.

창에 표시되는 배열의 방향은 MATLAB 명령 창(Command Window)에서 수치 배열이 표시되는 방향과 동일합니다. 첫 번째 픽셀은 왼쪽 상단에 위치하며 행은 수평 방향입니다. `imageArray`는 순수 휘도(luminance) 행렬, RGB 컬러 행렬, 또는 알파 채널이 포함된 RGBA 컬러 행렬일 수 있습니다. 데이터 타입은 `uint8`(더 빠름) 또는 `double`일 수 있습니다. 이 함수는 상대적으로 느리고 유연성이 떨어진다는 점에 유의하십시오. 이미지 행렬을 더 빠르고 유연하게 그리려면 `'MakeTexture'` 및 `'DrawTexture'` 함수를 살펴보십시오.

### 관련 항목 (See also)

[GetImage](GetImage.md), [OpenOffscreenWindow](OpenOffscreenWindow.md), [MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md), [DrawTextures](DrawTextures.md)
