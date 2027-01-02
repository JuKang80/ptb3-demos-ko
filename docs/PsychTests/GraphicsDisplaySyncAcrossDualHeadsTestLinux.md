# GraphicsDisplaySyncAcrossDualHeadsTestLinux — Linux 듀얼 헤드 동기화 테스트

> 📘 원문 번역본: [GraphicsDisplaySyncAcrossDualHeadsTestLinux — 원문 충실 번역](../../docs-full-ko/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTestLinux.md)

Linux 환경에서 지정한 화면의 처음 두 디스플레이 헤드 간 스캔아웃·새로고침 주기 동기화를 측정하고, 지원 AMD GPU에서 헤드 동기화를 시험하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
GraphicsDisplaySyncAcrossDualHeadsTestLinux;                         % 최대 화면 번호의 두 헤드 동기화 측정
screenNumber = max(Screen('Screens'));
GraphicsDisplaySyncAcrossDualHeadsTestLinux(screenNumber, 6000, 1);  % 구형 AMD GPU에서 헤드 동기화 시도
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenids` | 처음 두 디스플레이 헤드를 테스트할 X-Screen 번호 | 가장 큰 번호의 화면 |
| `nrtrials` | 약 1 ms 간격 샘플링 횟수 (빔 위치 미지원 GPU에서는 생략 시 약 10초 실행) | `6000` (빔 위치 미지원 GPU는 약 10초) |
| `syncmethod` | 헤드 동기화 시도 방식 (`0`: 측정만, `1`: 구형 DCE 기반 AMD GPU 동기화 시도, `2`: 실험적 비-AMD 방식) | `0` |

## 주의할 점

- Intel GPU, Raspberry Pi, DCN 디스플레이 엔진 기반 최신 AMD GPU처럼 래스터 빔 위치 조회를 지원하지 않는 카드에서는 대신 vblank 종료 타임스탬프를 수집해 비교합니다.
- `syncmethod = 1`은 DCE 디스플레이 엔진 기반 구형 AMD GPU(Radeon Vega 및 이전)에서 `Screen('Preference', 'ScreenToHead', ...)` 매핑이 해당 구성에 맞게 설정된 경우에 동작합니다(단일 X-Screen은 기본 충족, 다중 X-Screen은 조정 필요). `syncmethod = 2`는 극히 실험적이며 실사용 시 실패가 보장되므로 사용하지 마세요.
- 그래프 해석 방법은 명령 창에 출력되는 도움말 텍스트를 참고합니다. 파일 위치는 `Psychtoolbox/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTestLinux.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GraphicsDisplaySyncAcrossDualHeadsTestLinux](https://psychtoolbox.org/docs/GraphicsDisplaySyncAcrossDualHeadsTestLinux) · 확인: 2026-12-25 · 관련: [GraphicsDisplaySyncAcrossDualHeadsTest](GraphicsDisplaySyncAcrossDualHeadsTest.md), [Preference](../Screen/Preference.md), [BeampositionTest](BeampositionTest.md), [VBLSyncTest](VBLSyncTest.md)</sub>
