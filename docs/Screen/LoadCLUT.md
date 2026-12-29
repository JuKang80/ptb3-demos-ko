# Screen('LoadCLUT') — 하드웨어 CLUT 감마 테이블 로드 (구형 호환용)

> 📘 원문 번역본: [Screen('LoadCLUT') — 원문 충실 번역](../../docs-full-ko/Screen/LoadCLUT.md)

지정한 화면의 하드웨어 감마 테이블(CLUT)을 로드하거나 현재 CLUT을 조회합니다. 구형 OS-9·Windows 코드 호환용 래퍼이므로 새 코드에서는 `Screen('LoadNormalizedGammaTable')`을 사용합니다.

## 자주 쓰는 예시

```matlab
oldClut = Screen('LoadCLUT', screenNumber);                   % 현재 하드웨어 CLUT 조회
oldClut = Screen('LoadCLUT', screenNumber, newClut, 0, 8);    % 8비트(0~255) CLUT 행렬 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ScreenNumber` | 하드웨어 감마 테이블을 로드하거나 조회할 대상 화면 번호 | 생략 불가 |
| `clut` | `1`~`(256 - startEntry)`행 × `3`열(Red·Green·Blue) 새 CLUT 행렬 (`0`~`max` 정수 범위) | 기존 CLUT만 조회 |
| `startEntry` | 덮어쓰기를 시작할 색상 인덱스 (일부 인덱스만 부분 갱신 가능) | `0` |
| `bits` | 그래픽 하드웨어 RAMDAC 비트 해상도 (`8`→최대 `255`, `9`→`511`, `10`→`1023`, `12`→`4095`) | `8` |

반환값 `oldclut`은 갱신 이전(또는 현재) 하드웨어 CLUT 행렬입니다.

## 주의할 점

- 새 스크립트에서는 `LoadCLUT` 대신 `0.0`~`1.0` 정규화 값을 써서 DAC 해상도에 독립적으로 최고 정밀도를 제공하는 `Screen('LoadNormalizedGammaTable')`을 사용합니다.
- macOS와 Linux는 임의의 CLUT을 허용해 CLUT 애니메이션이 가능하지만, Windows는 단조 증가(monotonically increasing) 테이블만 허용하고 나머지를 거부하므로 디스플레이 선형화·보정 용도로만 사용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-LoadCLUT](https://psychtoolbox.org/docs/Screen-LoadCLUT) · 확인: 2026-12-26 · 관련: [LoadNormalizedGammaTable](LoadNormalizedGammaTable.md), [ReadNormalizedGammaTable](ReadNormalizedGammaTable.md)</sub>
