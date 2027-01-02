# VRRTest — 가변 주사율(VRR) 자극 타이밍 정확도 테스트

> 📘 원문 번역본: [VRRTest — 원문 충실 번역](../../docs-full-ko/PsychTests/VRRTest.md)

FreeSync·Adaptive Sync·HDMI VRR·G-Sync 환경에서 가변 프레임 간격으로 `Screen('Flip')`을 실행했을 때 요청 타이밍과 실제 제시 시각의 오차를 측정하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
VRRTest;                                    % 기본 'sine' 패턴으로 2000회 VRR 타이밍 측정
VRRTest('random', 1000, 0.1, 0, [], 1);     % VRR 범위 내 무작위 간격 1000회 실행 및 그래프 저장
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `test` | 간격 패턴 (`'sine'`, `'random'`, `'maxrandom'`, `'upsweep'`, `'downsweep'`, `'upstep'`, `'downstep'`, `'const'`) | `'sine'` |
| `n` | 실행할 Flip 시행 수 | `2000` |
| `maxFlipDelta` | 최대 프레임 길이(초) | `0.2` |
| `hwmeasurement` | 외부 측정 장비 (`0`=끔, `1`=VPixx, `2`=VideoSwitcher+RTBox, `3`=Bits#, `4`=ColorCal2/포토다이오드+RTBox, `5`=PsychPhotodiode, `6`=외부 포토다이오드용 플래시) | `0` |
| `testImage` | `hwmeasurement=0`에서 깜빡임 확인용으로 표시할 이미지 파일명 또는 색 행렬 | 기본 데모 이미지 |
| `saveplots` | 결과 그래프 파일 저장 여부 (`0`=미저장, `1`=저장) | `0` |
| `screenNumber` | 테스트할 화면 번호 | `max` |
| `usevulkan` | `1`이면 OpenGL 대신 Vulkan 디스플레이 백엔드 사용 | `0` |
| `jitterFrac` | Flip 제출 전 지연에 추가할 무작위 노이즈 비율(`0`~`1`) | `0` |

## 주의할 점

- VRR 설정 요구사항과 OS·GPU 호환성은 MATLAB에서 `help VRRSupport`를 먼저 확인합니다.
- `hwmeasurement=3`(CRS Bits# 루프백)은 저프레임률 보상(LFC)이 작동할 때 T-Lock 기준 타임스탬프가 무효화되므로 주의합니다.
- `ESC` 키로 조기 종료할 수 있으며, 종료 시 요청 간격 대비 실제 측정 오차의 중앙값·평균·표준편차를 출력하고 현재 폴더에 PDF 그래프를 저장합니다.

---
<sub>출처: [psychtoolbox.org/docs/VRRTest](https://psychtoolbox.org/docs/VRRTest) · 확인: 2026-12-25 · 관련: [VRRFixedRateSwitchingTest](VRRFixedRateSwitchingTest.md), [PsychPhotodiode](../PsychHardware/PsychPhotodiode.md), [PsychVulkan](../PsychGLImageProcessing/PsychVulkan.md)</sub>
