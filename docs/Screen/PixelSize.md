# Screen('PixelSize')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-PixelSize
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('PixelSize')` 문서 전체 요약·재구성 (화면 또는 창의 현재 픽셀 색 깊이 조회 및 `bpp` 개념 구분). 단, OS별 대표 반환값, 부동소수점 프레임버퍼·오프스크린 창·텍스처 핸들에서의 반환값, 잘못된 핸들 입력 시 동작, `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('PixelSize')`는 지정한 화면 또는 창(`windowPtrOrScreenNumber`)의 현재 픽셀 크기(`pixelSize`)를 반환합니다. 여기서 말하는 픽셀 크기는 픽셀의 물리적·공간적 크기가 아니라 **픽셀당 색 깊이(color depth)**를 비트 단위로 나타낸 값입니다.

```matlab
pixelSize=Screen('PixelSize', windowPtrOrScreenNumber)
```

- **[역주]** 다른 다수 `Screen` 문서 시그니처와 달리 문장 끝 세미콜론(`;`)이 생략되어 있습니다.

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | (필수) | 현재 색 깊이를 조회할 창 핸들 또는 화면 번호 |
| `pixelSize` | — | 대상 화면 또는 창의 현재 픽셀 색 깊이(비트 단위, `bpp`) |

## 용어 구분 (`bpp` vs 공간 크기)

- 원문 그대로 `"pixel size"`는 픽셀의 공간적 크기(spatial size)가 아니라 비트 단위의 색 깊이(color depth), 즉 **`bpp`(bits per pixel)**를 뜻합니다(`"pixel size refers to the color depth of a pixel in bits - also known as bpp or bits per pixel, not to spatial size of the pixel."`).
  - **[역주]** 원문 두 번째 문장이 대문자가 아닌 소문자 `"pixel size refers to ..."`로 시작합니다.

## 원문 미확인 사항

- 운영체제별(macOS, Windows, Linux)로 반환되는 구체적인 `pixelSize` 수치 예시(원문에 숫자 미기재): `미확인`
- 오프스크린 창, **텍스처** 핸들, 또는 고색정밀도·부동소수점 프레임버퍼가 적용된 **온스크린 창**을 전달했을 때의 반환값: `미확인`
- 유효하지 않은 `windowPtrOrScreenNumber` 전달 시 반환값 또는 오류 발생 여부: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란)
  - **[역주]** 공식 원문의 `See also`는 비어 있으나, 같은 계열 명령으로 `Screen('PixelSizes')`, `Screen('Resolutions')`, `Screen('Resolution')`이 있습니다.
