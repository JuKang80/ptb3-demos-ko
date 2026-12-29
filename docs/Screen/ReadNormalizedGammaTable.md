# Screen('ReadNormalizedGammaTable') — 정규화 감마 테이블 조회

> 📘 원문 번역본: [Screen('ReadNormalizedGammaTable') — 원문 충실 번역](../../docs-full-ko/Screen/ReadNormalizedGammaTable.md)

지정한 화면 또는 창의 현재 감마 테이블 `gammatable`을 읽어 반환하고, 선택적으로 비디오 DAC 비트 해상도 `dacbits`와 실제 하드웨어 LUT 슬롯 수 `reallutsize`를 조회합니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
[gammaTable, dacBits, realLutSize] = Screen('ReadNormalizedGammaTable', screenNumber);
physicalGammaTable = Screen('ReadNormalizedGammaTable', screenNumber, 1);  % macOS 물리 디스플레이 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 감마 테이블을 읽을 창 핸들 또는 화면 번호 (macOS에서 `physicalDisplay = 1`이면 반드시 실제 화면 번호) | 생략 불가 |
| `physicalDisplay` | 다중·미러 디스플레이에서 대상 출력 지정 (macOS: `1`이면 물리 디스플레이, Linux: 개별 비디오 출력 인덱스) | macOS `0`, Linux `-1` (기본 출력) |

반환값 `[gammatable, dacbits, reallutsize]`:
- `gammatable`: 읽어 온 감마 테이블 행렬(형식 세부 사항은 `Screen('LoadNormalizedGammaTable')` 참고).
- `dacbits` · `reallutsize`: 비디오 DAC 출력 비트 해상도(조회 불가 시 `0`)와 하드웨어 LUT의 실제 슬롯 개수입니다.

## 주의할 점

- 현재 어떤 운영체제도 신뢰할 수 있는 `dacbits` 값을 보고하지 않으며, 실제 하드웨어 LUT 크기(`reallutsize`)는 macOS와 Linux에서만 보고됩니다.
- macOS 미러·클론 모드에서 물리 디스플레이별로 감마 테이블을 읽으려면 `physicalDisplay = 1`로 두고 `Screen('Screens', 1)`로 얻은 물리 화면 번호를 전달해야 합니다(창 핸들 불가).
- GNU/Linux에서는 하나의 화면이 여러 비디오 출력으로 나갈 수 있으므로 `physicalDisplay`로 개별 디스플레이 출력의 감마 테이블을 지정해 읽습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-ReadNormalizedGammaTable](https://psychtoolbox.org/docs/Screen-ReadNormalizedGammaTable) · 확인: 2026-12-23 · 관련: [LoadNormalizedGammaTable](LoadNormalizedGammaTable.md), [Screens](Screens.md)</sub>
