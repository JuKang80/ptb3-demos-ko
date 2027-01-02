# BitsPlusImagingPipelineTest — Mono++/Color++ 이미징 파이프라인 검증 테스트

> 📘 원문 번역본: [BitsPlusImagingPipelineTest — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusImagingPipelineTest.md)

PTB 이미지 처리 파이프라인(GPU)이 CRS Bits+/Bits#(Mono++·Color++) 및 VPixx DataPixx/ViewPixx/ProPixx용 픽셀 인코딩을 MATLAB 기준 루틴과 동일하게 생성하는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
BitsPlusImagingPipelineTest;            % 기본 화면에서 GPU 인코딩 정확도 검증
BitsPlusImagingPipelineTest([], 1);     % 오차 발견 시 진단용 차이 이미지 함께 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `whichScreen` | 테스트할 디스플레이 화면 번호 | `max` (보조 화면) |
| `plotdiffs` | `1`이면 오차 감지 시 진단용 차이 그래프 표시 | `0` |
| `forcesuccess` | `1`이면 오차가 있어도 강제 통과 처리(고급 사용자 전용) | `0` |
| `winrect` | 테스트 창 배치 사각형 | `[]` (전체 화면) |
| `bitsSharpPortName` | Bits# 장치가 연결된 시리얼 포트 이름 | 자동 감지 / 전역 설정 |
| `acceptableerror` | 허용 가능한 최대 절대 출력 강도 오차(65535 기준) | `1` |

## 주의할 점

- GPU, 그래픽 드라이버, 또는 Psychtoolbox를 업그레이드할 때마다 한 번씩 다시 실행해야 하며, 통과 시 검증 완료 정보 파일이 파일시스템에 저장됩니다.
- 이 테스트는 시스템 프레임버퍼 출력까지만 검증하므로, Bits++ 박스 이후 실제 광학 출력은 `BitsPlusIdentityClutTest`와 광도계·색도계 측정으로 별도 확인해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusImagingPipelineTest](https://psychtoolbox.org/docs/BitsPlusImagingPipelineTest) · 확인: 2026-12-24 · 관련: [BitsPlusIdentityClutTest](BitsPlusIdentityClutTest.md), [PsychImaging](../PsychImaging.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
