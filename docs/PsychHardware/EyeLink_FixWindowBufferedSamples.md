# EyeLink_FixWindowBufferedSamples — 버퍼 샘플 고정 창 판정 데모

> 📘 원문 번역본: [EyeLink_FixWindowBufferedSamples — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyeLink_FixWindowBufferedSamples.md)

EyeLink 버퍼에서 온라인 시선 샘플을 연속으로 읽어 시선이 중앙 사각 창 안에 500ms 머무르면 이미지를 제시하는 시선 연동 데모입니다.

## 자주 쓰는 예시

```matlab
Eyelink_FixWindowBufferedSamples();    % 기본 화면에서 실행
Eyelink_FixWindowBufferedSamples(1);   % 1번 화면 지정 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | `PsychImaging('OpenWindow', ...)`에 전달할 디스플레이 화면 번호 | `max(Screen('Screens'))` |

## 주의할 점

- 각 시행은 중앙 십자선 제시 후 시선이 중앙 고정 창에 500ms 유지되거나 스페이스바를 누르면 이미지로 넘어가며, 이미지 제시 중 스페이스바를 누르면 종료됩니다.
- 버퍼 샘플(`SAMPLE_TYPE=200`)과 이벤트는 `Eyelink('GetNextDataType')`와 `Eyelink('GetFloatData')` 쌍으로 읽으며, 샘플 구조체는 `time`, `gx`, `gy`, `pa`, `rx`, `ry`, `buttons`, `hdata` 필드를 포함합니다.
- 모든 연속 샘플을 빠짐없이 받을 필요가 없고 최소 지연 최신 시선 위치만 필요하면 `NewFloatSampleAvailable`/`NewestFloatSample` 쌍(`Eyelink_FixWindowFastSamples` 참고)을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyeLink_FixWindowBufferedSamples](https://psychtoolbox.org/docs/EyeLink_FixWindowBufferedSamples) · 확인: 2026-12-24 · 관련: [Eyelink_FixWindowFastSamples](Eyelink_FixWindowFastSamples.md), [EyeLink_BufferedEndSacEvents](EyeLink_BufferedEndSacEvents.md), [EyeLink_BufferedFixUpdateEvents](EyeLink_BufferedFixUpdateEvents.md), [Eyelink('GetNextDataType')](Eyelink-GetNextDataType.md), [Eyelink('GetFloatData')](Eyelink-GetFloatData.md)</sub>
