# EyeLink_GCFastSamples — 빠른 온라인 시선 샘플 데모

> 📘 원문 번역본: [EyeLink_GCFastSamples — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyeLink_GCFastSamples.md)

버퍼 대신 가장 최근 시선 샘플(`NewestFloatSample`)을 온라인으로 읽어 빨간 시선 연동 점을 빠르게 갱신하는 EyeLink 데모입니다.

## 자주 쓰는 예시

```matlab
Eyelink_GCfastSamples();    % 기본 화면(max(Screen('Screens')))에서 실행
Eyelink_GCfastSamples(1);   % 1번 화면 지정 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | `PsychImaging('OpenWindow', ...)`에 전달할 디스플레이 화면 번호 | `max(Screen('Screens'))` |

## 주의할 점

- C API의 `eyelink_newest_float_sample()`에 대응하는 빠른 최신 샘플 방식으로 동작해 버퍼 이벤트 방식보다 지연이 적으며, 각 시행은 스페이스바를 누르면 끝납니다.
- 샘플 구조체는 `time`(샘플 시각), `type`(`SAMPLE=200`), `gx`·`gy`(좌·우 시선 좌표), `pa`(좌·우 동공 크기), `rx`·`ry`(도당 픽셀), `buttons`(버튼 상태), `hdata`(처음 4개: 타깃 스티커 x·y, 거리 mm, 플래그) 필드를 담습니다.

---
<sub>출처: [psychtoolbox.org/docs/EyeLink_GCFastSamples](https://psychtoolbox.org/docs/EyeLink_GCFastSamples) · 확인: 2026-12-24 · 관련: [EyeLink_BufferedEndSacEvents](EyeLink_BufferedEndSacEvents.md), [EyeLink_BufferedFixUpdateEvents](EyeLink_BufferedFixUpdateEvents.md), [Eyelink('NewFloatSampleAvailable')](Eyelink-NewFloatSampleAvailable.md), [Eyelink('NewestFloatSample')](Eyelink-NewestFloatSample.md)</sub>
