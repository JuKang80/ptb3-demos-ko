# AsyncFlipTest — 비동기 Flip 스트레스 테스트·벤치마크

- 원문: https://psychtoolbox.org/docs/AsyncFlipTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
AsyncFlipTest([screenid=max][, workload=0][, pollingwait=0])
```

모의 작업 부하에서 비동기 Flip 구현을 돌려, 주어진 GPU·드라이버·운영체제 조합에서 신뢰성을 테스트하고 타이밍 거동을 벤치마크해요. 비동기 Flip과 그리기를 동시에 하면 부하가 더 크고 시스템 구성 의존성도 커져요.

먼저 기본 테스트로 빨간 깜빡임 자극을 아무 키나 누를 때까지 보여 주고, 그다음 더 복잡한 자극을 키 입력이나 10초가 지날 때까지 보여 준 뒤 타이밍 파라미터를 그래프로 그려요. 첫 부분에서는 균일하고 규칙적인 빨간 깜빡임이 보여야 해요. 둘째 부분에서는 workload에 따라 단색(workload = 1)이나 컬러(workload = 2) 무작위 점 이미지, 또는 workload = 0이면 검은 배경 가운데 초록 배경이 깜빡이는 사각형과 노란 글자 "Hallo ;-)"가 보여야 해요. 다른 게 보이면 운영체제나 그래픽 드라이버에 버그가 있는 거고, 불규칙하게 깜빡이면 현재 주사율(refresh rate)에서 시스템이 감당하지 못해 제시 마감을 많이 놓치는 거예요.

- `screenid` — 실행할 화면이에요. 기본값은 최대 화면이에요.
- `workload` — 테스트 II부에서 모의할 그리기 부하예요(0, 1, 2). 0은 오프스크린 창에 그려 온스크린 창으로 블리팅하는 경우, 1은 큰 휘도 텍스처 부하, 2는 1920x1080p HD 컬러 영상을 재생할 때의 텍스처 생성·업로드·그리기 부하를 흉내 내요.
- `pollingwait` — 1부 테스트에서 `AsyncFlipEnd` 대신 `AsyncFlipCheckEnd`를 쓸지 정해요.

원본 파일은 `Psychtoolbox/PsychTests/AsyncFlipTest.m`이에요.

[역주] 원문 사용법은 함수 이름을 `AsyncFlipTest2`로 적고, 본문에는 "operaring", "workload = [0, 1 2]" 표기가 있어요. 파일명 기준 이름은 AsyncFlipTest이고, operating과 [0, 1, 2]의 표기로 보여요.
