# VRRFixedRateSwitchingTest — VRR 기반 빠른 고정 주사율 전환 테스트

> 📘 원문 번역본: [VRRFixedRateSwitchingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/VRRFixedRateSwitchingTest.md)

VRR(FreeSync, G-Sync, DisplayPort Adaptive Sync) 하드웨어 기능을 활용해 고정 주사율(FRR)을 빠르게 전환할 때의 타이밍 정확도를 측정하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
VRRFixedRateSwitchingTest;                      % 기본 'upstep' 패턴으로 2000회 Flip 측정
VRRFixedRateSwitchingTest('const', 1000, 0, [], 1);  % 일정 간격 1000회 실행 후 결과 그래프 저장
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `test` | 전환 패턴 (`'upstep'`, `'downstep'`, `'const'`) | `'upstep'` |
| `n` | 실행할 Flip 시행 수 | `2000` |
| `hwmeasurement` | 외부 측정 장비 (`0`=끔, `1`=VPixx, `2`=VideoSwitcher+RTBox, `3`=Bits#, `4`=ColorCal2/포토다이오드+RTBox, `5`=PsychPhotodiode, `6`=외부 포토다이오드용 플래시) | `0` |
| `testImage` | `hwmeasurement=0`에서 깜빡임 확인용으로 표시할 이미지 파일명 또는 색 행렬 | 기본 데모 이미지 |
| `saveplots` | 결과 그래프 파일 저장 여부 (`0`=미저장, `1`=저장) | `0` |
| `screenNumber` | 테스트할 화면 번호 | `max` |

## 주의할 점

- 현재 Linux X11 환경에서 DisplayPort로 VRR 모니터를 연결한 AMD GPU만 지원하며, 사전에 `PsychLinuxConfiguration()` 실행(필요 시 재부팅)이 요구됩니다.
- FRR 전환 자체는 1~2 비디오 주사 사이클 만에 완료되지만 전환 순간 짧은 깜빡임이 생길 수 있으므로, 실제 실험에서는 시행과 시행 사이에 전환하는 편이 안전합니다.
- 실행 중 `ESC` 키로 중단할 수 있으며, 종료 시 중앙값·평균 오차와 표준편차를 출력하고 현재 폴더에 PDF 그래프를 저장합니다.

---
<sub>출처: [psychtoolbox.org/docs/VRRFixedRateSwitchingTest](https://psychtoolbox.org/docs/VRRFixedRateSwitchingTest) · 확인: 2026-12-25 · 관련: [VRRTest](VRRTest.md), [PsychPhotodiode](../PsychHardware/PsychPhotodiode.md), [Datapixx](../PsychHardware/Datapixx.md)</sub>
