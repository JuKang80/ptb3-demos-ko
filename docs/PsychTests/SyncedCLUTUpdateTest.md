# SyncedCLUTUpdateTest — CLUT 업데이트 VBL 동기화 테스트

> 📘 원문 번역본: [SyncedCLUTUpdateTest — 원문 충실 번역](../../docs-full-ko/PsychTests/SyncedCLUTUpdateTest.md)

하드웨어 감마 테이블(CLUT) 교체가 VBL 및 `Screen('Flip')`과 정확히 동기화되는지 지각적으로 확인하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
SyncedCLUTUpdateTest;     % 동기화 모드(loadOnNextFlip=1)로 깜빡임 여부 확인
SyncedCLUTUpdateTest(0);  % 비동기 모드(synced=0)로 동기화 실패 양상 비교
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `synced` | `1`이면 다음 `Screen('Flip')`에 맞춰 CLUT 동기 업데이트, `0`이면 비동기 강제 | `1` |

## 주의할 점

- 0~255 회색조 램프 + 0~0.5 LUT와 0~128 회색조 램프 + 0~1.0 LUT를 프레임마다 번갈아 표시합니다. 동기화가 정상이라면 서로 상쇄돼 깜빡임이 거의 없는 절반 밝기 램프로 보이며, 어긋나면 강하게 깜빡입니다.
- 느린 GPU에서는 LUT 갱신이 늦어 화면 맨 위쪽에 아티팩트가 생길 수 있으므로, 자극 배치 시 상단 영역을 피하거나 `Priority()`로 실시간 스케줄링을 활성화합니다.
- Windows 환경에서는 이 동기화 모드 사용 시 자극 시작 타임스탬프 정확도가 저하될 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/SyncedCLUTUpdateTest](https://psychtoolbox.org/docs/SyncedCLUTUpdateTest) · 확인: 2026-12-25 · 관련: [Screen('LoadNormalizedGammaTable')](../Screen/LoadNormalizedGammaTable.md), [Screen('Flip')](../Screen/Flip.md), [Priority](../PsychBasic/Priority.md)</sub>
