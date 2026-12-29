# Screen('ReadHDRImage') — HDR 이미지 파일 읽기

> 📘 원문 번역본: [Screen('ReadHDRImage') — 원문 충실 번역](../../docs-full-ko/Screen/ReadHDRImage.md)

파일시스템에서 고동적범위(HDR, High Dynamic Range) 이미지 파일을 읽어 픽셀 데이터 `double` 행렬과 포맷·메타정보를 반환합니다.

## 자주 쓰는 예시

```matlab
[hdrImage, fileFormat, errorMsg, auxInfo] = Screen('ReadHDRImage', 'stimulus.exr');
hdrImage = Screen('ReadHDRImage', 'stimulus.exr', 2);       % 실패 시 오류 출력 후 즉시 중단
hdrTexture = Screen('MakeTexture', window, hdrImage);       % 읽은 double 행렬을 텍스처로 변환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `filename` | 읽을 HDR 이미지 파일 경로 및 이름 | 생략 불가 |
| `errorMode` | 읽기 실패 시 처리 방식 (`0`: 조용히 빈 행렬 반환, `1`: 경고·오류 메시지 출력, `2`: 메시지 출력 후 스크립트 중단) | `0` |

주요 반환값 `[imageArray, format, errorMsg, auxInfo]`:
- `imageArray`: `height × width × channels` 형태의 `double` 행렬(`Screen('MakeTexture')`에 바로 전달 가능).
- `format` · `errorMsg`: 인식된 포맷 문자열(OpenEXR이면 `'openexr'`)과 오류 메시지(성공 시 빈 값, 미지원 포맷은 `'unknown-format'`).
- `auxInfo`: 파일 포맷이 추가 메타정보를 지원할 때 반환되는 속성 구조체(미지원 시 `[]`). OpenEXR에서는 `ColorGamut`(`2×4` CIE 1931 색도·백색점 행렬), `GamutFromFile`(`chromaticities` 속성 존재 시 `1`, 없으면 `0`으로 BT-709 가정), 니트 변환 계수(`sampleToNits`/`sampToNits`, 미제공 시 `0`), 필수 속성(`dataWindow`, `displayWindow`, `pixelAspectRatio`) 및 `'string'`·`'float'`·`'chromaticities'` 커스텀 속성을 담습니다.

## 주의할 점

- 현재 지원되는 HDR 포맷은 OpenEXR(`.exr`, 내장 TinyEXR 라이브러리)뿐이며, 단일 파트 RGB(A) 컬러 채널 이미지만 읽을 수 있습니다(멀티 파트·딥 이미지·정수 ID 채널 미지원).
- `auxInfo`의 필드 목록은 파일 포맷과 개별 이미지에 따라 달라지므로 고정된 필드 이름을 가정하면 안 됩니다. 지원되지 않는 타입의 OpenEXR 커스텀 속성은 빈 행렬 `[]`로 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-ReadHDRImage](https://psychtoolbox.org/docs/Screen-ReadHDRImage) · 확인: 2026-12-25 · 관련: [MakeTexture](MakeTexture.md)</sub>
