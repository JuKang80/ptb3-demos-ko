# HDRTest — 색도계 기반 HDR 디스플레이 정확성 테스트

> 📘 원문 번역본: [HDRTest — 원문 충실 번역](../../docs-full-ko/PsychTests/HDRTest.md)

광도계·색도계를 이용해 HDR-10 디스플레이 모드의 휘도와 삼원색(XYZ 삼자극값) 출력 정확성 및 정밀도를 평가하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
HDRTest;                                                   % 기본 CRS ColorCal2(7)로 전체 HDR 항목 측정
HDRTest([1 0 0 0], -1, 0);                                 % 휘도만 외부 색도계 수동 입력으로 측정
HDRTest([1 1 1 1], 0, 1, max(Screen('Screens')), 'hdr_dryrun.mat');  % fp16 모드 예행 연습(dry run)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dotest` | 실행할 항목 선택 벡터 `[휘도, 빨강, 초록, 파랑]` (예: `[1 0 0 0]`은 휘도만) | `[1 1 1 1]` (전체 항목) |
| `meterType` | `MeasXYZ` 기준 측정 장치 ID (`7`: CRS ColorCal2, `0`: 측정 없는 dry run, `-1`: 수동 니트 입력, `3`: 사용자 정의 `CRSColor*` 연동) | `7` |
| `highprecision` | 프레임버퍼 정밀도 (`0`: 10 bpc 선형, `1`: fp16 16 bpc 비선형, `2`: 16 bpc 고정소수점) | `0` |
| `screenid` | HDR 테스트를 실행할 디스플레이 화면 번호 | 가장 큰 번호의 화면 |
| `filename` | 측정 결과를 저장할 `.mat` 파일 경로 | `'hdrmeasurements.mat'` |

## 주의할 점

- 자동 측정에는 `MeasXYZ`가 지원하는 광도계·색도계가 연결되어 있어야 하며, `CMCheckInit` 미지원 장치는 `meterType = 3`으로 두고 검색 경로에 `CRSColorInit`, `CRSColorClose`, `CRSColorMeasXYZ`를 구현해 자동화할 수 있습니다. 수동 모드(`meterType = -1`)에서는 신호음 후 측정 휘도(nits)를 입력하고 `q`로 중단하며, 모든 모드에서 `ESCAPE` 키로 언제든 종료할 수 있습니다.
- `highprecision = 1`(fp16)은 인코딩 정밀도를 10비트에서 최대 12비트까지 높여 줍니다. Windows에서 PQ 셰이더 값 불일치 경고가 출력돼도 fp16 모드에서는 PQ를 쓰지 않으므로 정상입니다. `highprecision = 2`(16 bpc 고정소수점)는 대부분 OS·드라이버·GPU 조합에서 실패합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/HDRTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/HDRTest](https://psychtoolbox.org/docs/HDRTest) · 확인: 2026-12-25 · 관련: [MeasXYZ](../PsychHardware/MeasXYZ.md), [CMCheckInit](../PsychHardware/CMCheckInit.md), [PsychHDR](../PsychGLImageProcessing/PsychHDR.md), [SimpleHDRDemo](../PsychDemos/SimpleHDRDemo.md), [HDRViewer](../PsychDemos/HDRViewer.md)</sub>
