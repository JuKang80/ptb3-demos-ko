# AsyncFlipTest — 비동기 Flip 스트레스 테스트·벤치마크

> 📘 원문 번역본: [AsyncFlipTest — 원문 충실 번역](../../docs-full-ko/PsychTests/AsyncFlipTest.md)

모의 그리기 부하 환경에서 비동기 `Flip`의 신뢰성과 타이밍 거동을 테스트하고, 측정된 타이밍 지표를 그래프로 확인하는 벤치마크 함수입니다.

## 자주 쓰는 예시

```matlab
AsyncFlipTest;                      % 기본 화면, 기본 부하(workload=0)로 테스트
screenNumber = max(Screen('Screens'));
AsyncFlipTest(screenNumber, 2, 1);  % HD 컬러 Texture 부하 + AsyncFlipCheckEnd 폴링 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenid` | 테스트를 실행할 화면 번호 | 가장 큰 번호의 화면(`max(Screen('Screens'))`) |
| `workload` | 2부 테스트 그리기 부하(`0`: 오프스크린 창 블리팅, `1`: 대형 휘도 Texture, `2`: 1920x1080 컬러 영상 Texture) | `0` |
| `pollingwait` | 1부 테스트에서 `AsyncFlipEnd` 대신 `AsyncFlipCheckEnd`로 폴링 대기할지 여부(`0` 또는 `1`) | `0` |

## 주의할 점

- 1부(키 입력 전까지 균일한 빨간 깜빡임)와 2부(키 입력 또는 10초 경과까지 부하별 자극)를 실행한 뒤 타이밍 그래프를 표시합니다. 화면이 깨지면 OS·GPU 드라이버 버그이며, 깜빡임이 불규칙하면 현재 주사율에서 프레임 마감을 놓치는 것입니다.
- 비동기 `Flip`과 동시 그리기는 GPU·드라이버·OS 조합의 영향을 크게 받습니다. 파일 위치는 `Psychtoolbox/PsychTests/AsyncFlipTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AsyncFlipTest](https://psychtoolbox.org/docs/AsyncFlipTest) · 확인: 2026-12-25 · 관련: [AsyncFlipBegin](../Screen/AsyncFlipBegin.md), [AsyncFlipEnd](../Screen/AsyncFlipEnd.md), [AsyncFlipCheckEnd](../Screen/AsyncFlipCheckEnd.md), [Flip](../Screen/Flip.md)</sub>
