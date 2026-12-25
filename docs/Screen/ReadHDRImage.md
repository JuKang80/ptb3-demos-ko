# Screen('ReadHDRImage')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-ReadHDRImage
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('ReadHDRImage')` 문서 전체 요약·재구성 (호출 시그니처, `filename`·`errorMode` `0`~`2` 동작, 반환값 `imageArray`·`format`·`errorMsg`·`auxInfo`, OpenEXR 포맷 지원 범위와 제한, OpenEXR `auxInfo` 필드 및 커스텀 속성 처리). 단, 읽기 실패 시 `format`·`auxInfo` 반환값, `ColorGamut` 행·열 배열 순서, `sampleToNits`/`sampToNits` 실제 필드명 및 OpenEXR 외 포맷 지원 여부는 원문 미기재(`미확인`).

## 개요

`Screen('ReadHDRImage')`는 파일시스템에서 고동적범위(HDR, High Dynamic Range) 이미지 파일을 읽어 픽셀 데이터를 `double` 행렬로 반환하는 하위 명령입니다. 원문 그대로 일부 HDR 파일 포맷을 읽고 이미지 데이터를 `double` 행렬로 반환할 수 있게 해 줍니다(`"This function allows to read some HDR file formats"`).

```matlab
[imageArray, format, errorMsg, auxInfo] = Screen('ReadHDRImage', filename [, errorMode=0]);
```

- **[역주]** 원문 `"allows to read"`는 목적어가 생략된 어법으로, 표준 영어에서는 `allows you to read` 또는 `allows reading`이 자연스럽습니다.

## 인자 및 반환값

### 입력 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `filename` | 필수 | — | 읽을 HDR 이미지 파일 경로/이름 |
| `errorMode` | 선택 | `0` | 파일 읽기 실패 시 오류 처리 방식 지정 |

- **`errorMode` 동작**:
  - `0`: 조용히 실패(fail silently)하고 빈 `imageArray`를 반환합니다.
  - `1`: `0`과 동일하되 콘솔에 경고 또는 오류 메시지를 출력합니다.
  - `2`: `1`과 동일하되 오류 메시지와 함께 스크립트 실행을 중단합니다.

### 출력값

| 반환값 | 설명 |
|---|---|
| `imageArray` | 일반적인 MATLAB 형식의 `height × width × channels` `double` 행렬(예: 4채널 RGBA 평면). 원문 그대로 `Screen('MakeTexture', win, imageArray);`에 바로 전달해 화면 표시용 이미지 **텍스처**로 변환 가능 |
| `format` | 읽은 이미지 파일의 포맷을 식별하는 이름 문자열 |
| `errorMsg` | 성공 시 빈 값, 지원되는 HDR 포맷으로 인식되지 않은 경우 `'unknown-format'`, 기타 로드 실패 시 로더별 오류 메시지 |
| `auxInfo` | 해당 파일 포맷이 추가 메타정보를 지원할 경우 이미지 속성을 담은 구조체, 그렇지 않으면 빈 행렬 `[]`. 포함된 필드는 파일 포맷과 개별 이미지 파일에 따라 달라지므로 고정된 필드 목록(`fieldNames`)을 가정하면 안 됨 |

- **[역주]** 원문 본문 문장 중간에 `Screen('MakeTexture', win, imageArray);`와 같이 불필요한 세미콜론(`;`)이 포함되어 있습니다.

## 지원 HDR 포맷: OpenEXR

현재 원문에 기재된 지원 포맷은 **OpenEXR** 한 가지입니다.

- **포맷 식별**: 파일 확장자 `.exr`, 반환 `format` = `"openexr"`
- **구현 라이브러리**: 내장된 오픈소스 TinyEXR 라이브러리(`https://github.com/syoyo/tinyexr`) 사용
- **제한 사항**:
  - 현재 단일 파트(single-part) RGB(A) 이미지만 지원하며, 멀티 파트(multi-part) 이미지나 딥(deep) 이미지는 지원하지 않습니다.
  - 컬러 채널만 지원하며, 정수 ID(integer id) 채널은 지원하지 않습니다.
- **기술 참고 문서**: `https://www.openexr.com/documentation/TechnicalIntroduction.pdf`

### OpenEXR의 `auxInfo` 구조체 필드

| 필드명 | 설명 |
|---|---|
| `ColorGamut` | 이미지 콘텐츠가 표현된 색역(gamut)/색공간의 R, G, B 원색(primaries)과 백색점(white-point)의 CIE 1931 2D 색도 좌표를 정의하는 `2 × 4` 행렬 |
| `GamutFromFile` | `ColorGamut`이 OpenEXR 선택 속성 `'chromaticities'`에서 실제로 읽힌 경우 `1`(이때 `chromaticities` 필드에도 동일한 정보가 저장됨). 파일에 `'chromaticities'` 속성이 없으면 `0`이며, 규격에 따라 `BT-709-3` 색역을 가정해 `ColorGamut`에 `BT-709` 색역 정보를 채움 |
| `sampleToNits` / `sampToNits` | 항상 존재하며 샘플 값을 절대 휘도 단위인 니트(nits)로 변환하는 계수를 나타냄. `.exr` 파일이 값을 제공하거나, 정보가 없을 경우 `0`을 기본값으로 채워 미제공을 표시 |
| 필수 OpenEXR 속성 | `dataWindow`, `displayWindow`, `pixelAspectRatio` 등 다수의 필수 OpenEXR 속성 포함 |
| 선택적 커스텀 속성 | 현재 `'string'`, `'float'`, `'chromaticities'` 타입 속성을 처리 가능. 그 외 타입 속성은 필드로 나열되지만 빈 행렬 `[]`로 반환됨 |

- **[역주]** 원문에서 니트 변환 계수 필드명이 연속된 두 문장에서 `'sampleToNits'`(`'sampleToNits' is always present`)와 `'sampToNits'`(`The 'sampToNits' attribute/field`)로 다르게 표기되어 있습니다. 또한 같은 문단에서 색역 규격을 `BT-709-3`과 `BT-709`로 혼용했습니다.

## 원문 미확인 사항

- 읽기 실패 시(`errorMode = 0` 또는 `1`) `format`과 `auxInfo`의 구체적 반환값: `미확인`
- `ColorGamut` `2 × 4` 행렬의 정확한 행·열 배치(예: x/y 행 순서 및 R, G, B, White 열 순서): `미확인`
- `sampleToNits`와 `sampToNits` 중 실제 `auxInfo` 구조체에 생성되는 정확한 필드명: `미확인`
- OpenEXR 외 다른 HDR 이미지 포맷의 지원 여부: `미확인`

## 관련 함수

- `MakeTexture`
