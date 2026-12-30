# VideoRefreshFromMeasurement — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoRefreshFromMeasurement
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoRefreshFromMeasurement — 디스플레이 프레임 간격 정밀 측정](../../docs/PsychBasic/VideoRefreshFromMeasurement.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
ifi = VideoRefreshFromMeasurement(window [, samples=600]);
```

가능한 한 견고하고 정확한 방법을 사용하여 온스크린 창이 표시된 디스플레이의 비디오 리프레시 간격(video refresh interval)을 측정합니다.

`'window'`는 대응하는 디스플레이를 측정할 온스크린 창의 핸들입니다.

`'samples'`는 측정에 반영할 리프레시 샘플의 개수(선택적)입니다.

이 루틴은 추정된 리프레시 지속 시간을 초 단위로 반환합니다. 여러 보정(calibration) 전략 중 하나를 사용하며, 더 정확한 방법을 우선하되 해당 시스템에서 지원되지 않으면 덜 정확한 방법으로 폴백(fallback)합니다.

1. MacOS/X에서는 저수준 VBL 인터럽트 타임스탬프 사용을 시도합니다.
2. 이에 실패하면 빔 위치(beamposition) 측정 방식으로 측정을 시도합니다.
3. 이에 실패하면 `Screen('GetFlipInterval')`에서 얻은 측정값을 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/VideoRefreshFromMeasurement.m`
