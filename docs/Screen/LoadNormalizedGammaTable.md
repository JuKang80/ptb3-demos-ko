# Screen('LoadNormalizedGammaTable') — 정규화 하드웨어 감마 테이블 로드

> 📘 원문 번역본: [Screen('LoadNormalizedGammaTable') — 원문 충실 번역](../../docs-full-ko/Screen/LoadNormalizedGammaTable.md)

지정한 화면이나 온스크린 창에 `0.0`~`1.0` 정규화 값으로 구성된 하드웨어 감마 테이블(`nrows × 3`, RGB)을 로드해 디스플레이 휘도를 선형화·보정합니다.

## 자주 쓰는 예시

```matlab
linearGammaTable = repmat(linspace(0, 1, 256)', 1, 3);
[oldGammaTable, isSuccess] = Screen('LoadNormalizedGammaTable', window, linearGammaTable);
Screen('LoadNormalizedGammaTable', window, calibratedGammaTable, 1);  % 다음 Flip과 동기화해 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 감마 테이블을 적용할 온스크린 창 핸들 또는 화면 번호 (macOS `physicalDisplay = 1`이면 실제 화면 번호 필수) | 생략 불가 |
| `table` | `nrows × 3`(R·G·B) 정규화 감마 테이블 행렬 (`0.0`~`1.0`, 일반 GPU는 보통 `256`행; Windows는 `256`행만 허용) | 생략 불가 |
| `loadOnNextFlip` | `0`: 다음 수직 귀선에 갱신, `1`: 다음 `Screen('Flip')`과 동기화해 적용, `2`: `Bits++` 등 특수 장치 또는 `PsychImaging` CLUT 매핑 로드 | `0` |
| `physicalDisplay` | 다중 디스플레이에서 개별 물리 출력 선택 (macOS `1`: 물리 화면 번호 사용, Linux X11: 개별 비디오 출력 인덱스) | macOS `0` / Linux X11 `-1`(전체 출력) |
| `ignoreErrors` | `1`이면 즉시 갱신(`loadOnNextFlip = 0`)이 OS에 거부돼도 중단하지 않고 `success = 0` 반환 (`loadOnNextFlip > 0`에서는 무시) | 오류 시 중단 |

반환값 `[oldtable, success]`는 각각 갱신 전 감마 테이블과 즉시 갱신 성공 여부(`1`: 성공, `0`: OS 거부)입니다.

## 주의할 점

- Windows와 Linux Wayland는 단조 증가(monotonically increasing) 감마 테이블만 허용하고 비단조 테이블을 거부합니다. CLUT 애니메이션이 꼭 필요하다면 하드웨어 감마 테이블 대신 크로스 플랫폼 호환과 신뢰할 수 있는 타이밍을 제공하는 `PsychImaging(..., 'EnableCLUTMapping', ...)`을 사용합니다.
- macOS 미러/클론 모드처럼 논리 디스플레이가 하나인 환경에서 물리 모니터마다 다른 감마 테이블을 적용하려면 `Screen('Screens', 1)`으로 물리 번호를 확인한 뒤 `physicalDisplay = 1`과 함께 전달합니다.
- 일반 GPU는 보통 `256`행이 표준이며(macOS·일부 Linux QuadroFX만 `512`~`65535`행 지원), 각 `0.0`~`1.0` 값은 하드웨어 DAC 정밀도(보통 `8`~`10`비트)에 자동 매핑됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-LoadNormalizedGammaTable](https://psychtoolbox.org/docs/Screen-LoadNormalizedGammaTable) · 확인: 2026-12-23 · 관련: [ReadNormalizedGammaTable](ReadNormalizedGammaTable.md), [LoadCLUT](LoadCLUT.md), [PsychImaging](../PsychImaging.md)</sub>
