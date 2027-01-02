# HighPrecisionLuminanceOutputDriversImagingPipelineTest — 고정밀 휘도 출력 드라이버 검증 테스트

> 📘 원문 번역본: [HighPrecisionLuminanceOutputDriversImagingPipelineTest — 원문 충실 번역](../../docs-full-ko/PsychTests/HighPrecisionLuminanceOutputDriversImagingPipelineTest.md)

Psychtoolbox 이미징 파이프라인의 고정밀 휘도 출력 드라이버(output formatter)가 MATLAB 참조 구현과 완전히 동일한 프레임버퍼 픽셀을 생성하는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
driverConfig.name = 'VideoSwitcherSimple';
HighPrecisionLuminanceOutputDriversImagingPipelineTest(driverConfig);  % 기본 설정 파일 기준 검증
driverConfig.btrr = 128;
HighPrecisionLuminanceOutputDriversImagingPipelineTest(driverConfig, max(Screen('Screens')), 1);  % 차이 이미지 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `whichDriver` | 테스트할 드라이버 설정 구조체 (`name`: `'GenericLUT'` / `'VideoSwitcherSimple'` / `'VideoSwitcherCalibrated'`와 `bpc`·`nslots`·`lut`·`btrr` 등 세부 필드) | 필수 |
| `whichScreen` | 테스트를 실행할 디스플레이 화면 번호 | 보조 디스플레이(최대 화면 번호) |
| `plotdiffs` | `1`이면 불일치 발생 시 진단용 차이 이미지 출력 | `0` (출력 안 함) |
| `forcesuccess` | `1`이면 오류가 감지돼도 GPU 변환 허용 플래그를 강제로 통과 처리 | `0` |

## 주의할 점

- GPU, 그래픽 드라이버, Psychtoolbox 업그레이드나 디스플레이 구성 변경 후 반드시 한 번 실행해야 합니다. 통과 시 검증 완료 파일을 기록하며, 실패하면 이미징 파이프라인을 통한 고속 GPU 자극 변환이 비활성화됩니다.
- `'GenericLUT'`는 `bpc`(1~16)·`nslots`(2~65536) 또는 직접 만든 `3 x nslots` `uint8` 행렬 `lut`로 테스트합니다. `'VideoSwitcherSimple'`은 `btrr`을, `'VideoSwitcherCalibrated'`는 `btrr`과 257슬롯 `lut`를 지정할 수 있으며 생략 시 Psychtoolbox 설정 디렉터리에서 불러옵니다.
- 이 테스트는 시스템 프레임버퍼 출력까지만 검증하므로, 실제 외장 고정밀 변환 하드웨어의 정상 동작은 육안 검사와 광도계·색도계 측정으로 확인해야 합니다. `forcesuccess = 1`은 원인을 정확히 이해한 경우에만 사용하세요. 파일 위치는 `Psychtoolbox/PsychTests/HighPrecisionLuminanceOutputDriversImagingPipelineTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/HighPrecisionLuminanceOutputDriversImagingPipelineTest](https://psychtoolbox.org/docs/HighPrecisionLuminanceOutputDriversImagingPipelineTest) · 확인: 2026-12-25 · 관련: [PsychVideoSwitcher](../PsychGLImageProcessing/PsychVideoSwitcher.md), [PsychImaging](../PsychImaging.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md), [FloatTexturePrecisionTest](FloatTexturePrecisionTest.md)</sub>
