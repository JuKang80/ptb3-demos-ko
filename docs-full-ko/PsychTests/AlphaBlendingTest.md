# AlphaBlendingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaBlendingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaBlendingTest — OpenGL Alpha 블렌딩 통합 테스트](../../docs/PsychTests/AlphaBlendingTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
AlphaBlendingTest([screenNumber])
```

`'PutImage'`로 화면에 그리고 `'GetImage'`로 `Screen`의 실제 값을 다시 읽어 들인 뒤, 실제 값을 MATLAB에서 계산한 예측값과 비교하여 OpenGL `Alpha` 블렌딩을 테스트합니다.

`AlphaBlendingTest`는 개별적으로 구현된 테스트들을 하나로 묶은 것입니다. 각 테스트를 개별적으로 실행하거나, `AlphaBlendingTest`를 호출해 모두 한꺼번에 실행할 수 있습니다:

- `AlphaBlendSettingTest` — `Screen('BlendFunction')`이 이전에 저장된 `Alpha` 값을 그대로 불러오는지 테스트합니다.
- `AlphaMultiplicationTest` — `0`과 `1`(`Screen` 값 `255`)에 대한 `Alpha` 곱셈이 완벽한 정밀도로 작동하는지 테스트합니다. OpenGL은 이 두 `Alpha` 값에 대해서만 완벽한 정밀도를 보장합니다.
- `AlphaMultiplicationAccuracyTest` — 화면에 그린 뒤 화면에 그려진 결과와 배정밀도 부동소수점(double-precision floats)으로 시뮬레이션한 블렌딩 결과의 차이를 구해, `0`과 `1`(`Screen` 값 `0`과 `255`) 사이의 `Alpha` 값 정밀도를 측정합니다.
- `AlphaAdditionTest` — 소스(source) 항과 대상(destination) 항의 덧셈이 완벽한 정밀도를 갖는지 테스트합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/AlphaBlendingTest.m`
