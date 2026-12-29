# Screen('ReadHDRImage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-ReadHDRImage
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('ReadHDRImage') — HDR 이미지 파일 읽기](../../docs/Screen/ReadHDRImage.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[imageArray, format, errorMsg, auxInfo] = Screen('ReadHDRImage', filename [, errorMode=0]);
```

파일시스템에서 고동적범위(HDR, high dynamic range) 이미지 파일을 읽어 그 내용을 반환합니다.

이 함수를 사용하면 일부 HDR 파일 형식을 읽고 이미지 데이터를 `double` 행렬로 반환받을 수 있습니다.

`'filename'`은 이미지 파일의 이름입니다.

`'errorMode'`는 파일 읽기에 실패했을 때 처리 방식을 정의하는 선택적 플래그입니다.

- `0`: 조용히 실패합니다. 빈 `'imageArray'`를 반환합니다.
- `1`: `0`과 동일하지만 콘솔에 경고 또는 오류 메시지를 출력합니다.
- `2`: `1`과 동일하지만 오류 메시지와 함께 스크립트 실행을 중단합니다.

어떤 경우든 `'errorMsg'`는 성공 시 빈 문자열이며, 파일이 지원되는 HDR 형식으로 인식되지 않으면 `'unknown-format'`을, 다른 이유로 파일을 로드할 수 없는 경우에는 로더별 오류 메시지를 반환합니다.

`'imageArray'`는 일반적인 MATLAB 형식(예: 4채널 RGBA 평면)의 픽셀 데이터를 담고 있는 `height × width × channels` 크기의 `double` 행렬입니다. `'imageArray'`는 `Screen('MakeTexture', win, imageArray);`에 직접 전달하여 화면에 표시할 수 있는 이미지 텍스처로 변환할 수 있습니다.

`'format'`은 읽은 이미지 파일의 형식을 식별하는 이름 문자열입니다.

`'auxInfo'`는 해당 이미지 파일이 추가 메타 정보를 지원하는 경우 이미지에 대한 추가 속성과 정보를 담는 구조체(struct)입니다. 이미지 파일 형식이 유용한 추가 정보를 지원하지 않으면 `'auxInfo'`는 빈 행렬 `[]`이 됩니다. 구조체의 필드는 파일 형식과 개별 이미지 파일에 따라 달라지므로, 반환된 `'auxInfo'` 구조체에 고정된 필드 집합이나 필드 이름이 항상 존재한다고 가정하지 마십시오.

현재 지원되는 HDR 파일 형식은 다음과 같습니다.

- OpenEXR 파일 형식(파일 확장자 `".exr"`, `'format'` = `"openexr"`): 포함된 오픈소스 TinyEXR 라이브러리(https://github.com/syoyo/tinyexr)를 사용하여 지원합니다. 현재는 단일 파트(single-part) RGB(A) 이미지만 지원되며 멀티 파트(multi-part) 이미지나 딥(deep) 이미지는 지원되지 않습니다. 또한 컬러 채널만 지원되며 정수 ID 채널은 지원되지 않습니다.

OpenEXR 이미지의 `'auxInfo'` 구조체에는 다음 구조체 필드가 포함됩니다.

- `'ColorGamut'`: 이미지 콘텐츠가 표현되는 색역(gamut)/색 공간의 빨강, 초록, 파랑 원색(primaries)과 백색점(white-point)의 CIE 1931 2D 색도 좌표(chromaticity coordinates)를 정의하는 `2 × 4` 행렬입니다.
- `'GamutFromFile'`: `'ColorGamut'`이 OpenEXR의 선택적 이미지 속성인 `'chromaticities'`에서 실제로 읽혀 온 경우 `1`이며, 이 경우 `'chromaticities'` 필드에도 정확히 동일한 정보가 담깁니다. 이미지 파일에 `'chromaticities'` 속성이 없는 경우 `'GamutFromFile'`은 `0`이며, 이 경우 규격에 따라 색역을 BT-709-3으로 가정하고 `'ColorGamut'` 행렬에는 BT-709의 색역 정보가 담깁니다.
- `'sampleToNits'`: 항상 존재하며, 샘플 값을 절대 단위인 니트(nits)로 변환하는 변환 계수를 나타냅니다. `'sampToNits'` 속성/필드는 `.exr` 파일에서 제공되거나, 해당 정보를 사용할 수 없음을 표시하기 위해 기본값 `0`으로 설정됩니다.

추가로 `'dataWindow'`, `'displayWindow'`, `'pixelAspectRatio'` 등 다수의 필수 OpenEXR 속성도 `'auxInfo'`에 포함됩니다. 선택적 사용자 정의 속성이 추가로 포함될 수도 있습니다. 현재 구현은 `'string'`, `'float'`, `'chromaticities'` 타입의 속성을 처리할 수 있으며, 그 외 타입의 속성은 목록에는 포함되지만 빈 구조체 필드 `[]`로 반환됩니다.

OpenEXR 파일 형식에 대한 기술적 배경 정보는 다음 링크에서 확인할 수 있습니다.

https://www.openexr.com/documentation/TechnicalIntroduction.pdf

### 관련 항목 (See also)

[MakeTexture](MakeTexture.md)
