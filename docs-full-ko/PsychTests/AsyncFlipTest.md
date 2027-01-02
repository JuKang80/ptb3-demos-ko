# AsyncFlipTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AsyncFlipTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AsyncFlipTest — 비동기 Flip 스트레스 테스트·벤치마크](../../docs/PsychTests/AsyncFlipTest.md)

---

##### > Psychtoolbox > PsychTests

`AsyncFlipTest` — 비동기 플립(async flips) 스트레스 테스트 및 벤치마크입니다.

이 스크립트는 주어진 GPU + 드라이버 + 운영체제 조합에서의 신뢰성을 테스트하고 타이밍 동작을 벤치마킹하기 위해, 몇 가지 시뮬레이션된 작업 부하(workloads)에서 비동기 `Flip` 구현을 실행합니다.

비동기 `Flip`의 신뢰성과 성능은 하위 그래픽 하드웨어(GPU), 장치 드라이버, 운영체제의 품질에 강하게 의존합니다. 비동기 `Flip`과 그리기를 동시에 수행할 때는 부하가 훨씬 더 높아지며 특정 시스템 구성에 대한 의존성도 더 커집니다.

이 데모는 먼저 기본 테스트를 위해 아무 키나 누를 때까지 빨간색 깜빡임(red flicker) 자극을 실행합니다. 그런 다음 아무 키나 누르거나 10초 분량의 자극 제시가 경과할 때까지 더 복잡한 자극을 실행합니다. 이후 다양한 타이밍 매개변수를 그래프로 그립니다.

첫 번째 부분에서는 균일하고 규칙적인 빨간색 깜빡임이 보여야 합니다.

두 번째 부분에서는 단색(`workload = 1`) 또는 컬러(`workload = 2`) 무작위 점(random dot) 이미지가 보여야 합니다. `workload = 0`에서는 검은 배경 위에 화면 중앙의 사각형이 깜빡이는 녹색 배경과 노란색 텍스트 `"Hallo ;-)"`로 표시되어야 합니다. 다른 것이 보인다면 운영체제나 그래픽 드라이버에 버그가 있는 것입니다. 불규칙한 깜빡임이 보인다면 현재 비디오 주사율에서 시스템이 작업을 감당하지 못하고 있는 것, 즉 GPU나 시스템 과부하로 인해 많은 제시 마감 시한(presentation deadlines)을 놓치고 있는 것입니다.

### 사용법 (Usage):

```matlab
AsyncFlipTest2([screenid=max][, workload=0][, pollingwait=0]);
```

- `screenid` = 실행할 화면 번호입니다. 기본값 = 최대 `screenid`.
- `workload` = 테스트 2부에서 시뮬레이션할 그리기 작업 부하(`[0, 1, 2]`). 각 작업 부하는 코드를 참고하십시오. `0`은 오프스크린 윈도우에 그린 뒤 온스크린 윈도우로 복사(blitting)하는 작업을 시뮬레이션합니다. `1`은 큰 휘도 텍스처(luminance texture) 작업 부하를 시뮬레이션합니다. `2`는 컬러 1920x1080p HD 비디오를 재생할 때 발생하는 수준의 텍스처 생성·업로드·그리기 작업 부하를 시뮬레이션합니다.
- `pollingwait` = 첫 번째 테스트에서 `'AsyncFlipEnd'` 대신 `'AsyncFlipCheckEnd'`를 사용할지 여부입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/AsyncFlipTest.m`
