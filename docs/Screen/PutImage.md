# Screen('PutImage')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-PutImage
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('PutImage')` 문서 전체 요약·재구성 (이미지 행렬의 창 복사, OpenGL-ES 미지원, `rect` 기본값 및 스케일링, 배열 방향·채널·자료형, `MakeTexture`/`DrawTexture` 대안 권장). 단, `double` 입력의 수치 범위, 스케일링 시 보간 방식, 2채널/기타 자료형 지원 여부, 알파 블렌딩 상호작용은 원문 미기재(`미확인`).

## 개요

`Screen('PutImage')`는 행렬 `imageArray`를 지정한 창 `windowPtr`에 **매우 느리게** 복사합니다.

```matlab
Screen('PutImage', windowPtr, imageArray [,rect])
```

- **OpenGL-ES 미지원**: 이 함수는 OpenGL-ES 임베디드 그래픽 하드웨어에서는 지원되지 않으며 향후에도 지원될 계획이 없습니다.
- **대안 권장**: `Screen('PutImage')`는 상대적으로 느리고 유연성이 떨어집니다. 이미지 행렬을 더 빠르고 유연하게 그리려면 **`Screen('MakeTexture')`**와 **`Screen('DrawTexture')`** 사용을 권장합니다.

## 인자 및 이미지 행렬 규칙

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 이미지를 복사해 넣을 대상 창 핸들 |
| `imageArray` | (필수) | 복사할 이미지 행렬(휘도, RGB, 또는 RGBA; `uint8` 또는 `double`) |
| `rect` | 창 중앙에 배치된 `imageArray` 크기 사각형 | 창 좌표계 기준 대상 사각형 영역(필요 시 전체 이미지를 크기에 맞춰 스케일링) |

- **좌표 및 스케일링 (`rect`)**: `rect`는 창 좌표계(window coordinates)로 지정하며, 이미지 전체가 `rect`에 맞춰 복사되고 크기가 다르면 필요에 따라 스케일링됩니다. 생략 시 `imageArray` 크기의 사각형이 창 정중앙에 배치됩니다.
- **배열 방향(orientation)**: 창에 그려지는 방향은 MATLAB 명령 창(Command Window)에서 숫자 배열을 출력할 때와 동일합니다. 즉, 첫 번째 픽셀이 좌측 상단에 위치하고 행(row)이 가로 방향입니다.
- **지원 채널 형식**: 순수 휘도(luminance) 행렬, RGB 컬러 행렬, 또는 알파 채널이 포함된 RGBA 컬러 행렬을 사용할 수 있습니다.
  - 원문 그대로: `a pure luminance matrix, a RGB color matrix, or a RGBA color matrix with alpha channel.`
  - **[역주]** 원문에서 모음 발음으로 시작하는 약어 `RGB`, `RGBA` 앞에 부정관사 `"an"` 대신 `"a"`(`"a RGB"`, `"a RGBA"`)가 쓰였습니다.
- **지원 자료형**: `uint8`(더 빠름) 또는 `double` 자료형을 사용할 수 있습니다.

## 원문 미확인 사항

- `imageArray`가 `double` 자료형일 때의 유효 수치 범위(`0~255` vs `0.0~1.0` 또는 `Screen('ColorRange')` 연동 여부): `미확인`
- `rect` 크기가 `imageArray`와 달라 스케일링이 수행될 때 적용되는 보간 필터(최근접 이웃 vs 선형 보간): `미확인`
- 2채널(Luminance+Alpha) 행렬이나 `single` 등 `uint8`/`double` 이외의 숫자형 배열 지원 여부: `미확인`
- `Screen('BlendFunction')`이 활성화된 상태에서 RGBA `imageArray`의 알파 채널이 블렌딩되는 세부 동작: `미확인`

## 관련 함수

- `GetImage`, `OpenOffscreenWindow`, `MakeTexture`, `DrawTexture`, `DrawTextures`
