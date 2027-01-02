# BeampositionTest — GPU 스캔아웃 빔 위치 조회 테스트

> 📘 원문 번역본: [BeampositionTest — 원문 충실 번역](../../docs-full-ko/PsychTests/BeampositionTest.md)

GPU 스캔아웃 위치(beamposition)를 반복 조회해 톱니파 패턴, 히스토그램, 조회 소요 시간을 그래프로 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
BeampositionTest;                         % 기본 화면에서 10000회 연속 조회
screenNumber = max(Screen('Screens'));
BeampositionTest(5000, screenNumber, 1);  % Screen('Flip')마다 VBL 동기화하여 5000회 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 빔 위치 조회 반복 횟수 | `10000` |
| `screenid` | 테스트 창을 열 화면 번호 | 가장 큰 번호의 화면(`max(Screen('Screens'))`) |
| `synced` | 조회 방식(`0`: 가능한 한 빠르게 연속 조회, `1` 이상: `Screen('Flip')` 후 VBL마다 1회 조회) | `0` |

## 주의할 점

- 정상 시스템에서는 빔 위치가 `0`부터 `VBL Endline`까지 주기적 톱니파를 그리고 히스토그램이 평평하며, 평균 조회 시간은 약 20~30마이크로초 이하입니다.
- 값이 전부 `0`이거나 고정값·비정상 패턴이면 다중 모니터 매핑(`help DisplayOutputMappings`), macOS 커널 드라이버(`help PsychtoolboxKernelDriver`) 및 NVIDIA용 `kPsychDontUseNativeBeamposQuery`, Linux `PsychLinuxConfiguration`(독점 드라이버 사용 시), `help ConserveVRAMSettings`의 `kPsychUseBeampositionQueryWorkaround` 설정을 점검합니다.
- Windows에서는 `Screen`의 자동 우회 외에 깨진 드라이버 조회를 수동 수정하기 어렵습니다. 파일 위치는 `Psychtoolbox/PsychTests/BeampositionTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BeampositionTest](https://psychtoolbox.org/docs/BeampositionTest) · 확인: 2026-12-25 · 관련: [GetWindowInfo](../Screen/GetWindowInfo.md), [Flip](../Screen/Flip.md), [AsyncFlipTest](AsyncFlipTest.md)</sub>
