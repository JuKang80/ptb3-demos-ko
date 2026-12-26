# PerceptualVBLSyncTest — 수직 귀선 동기화 지각 테스트

- 원문: https://psychtoolbox.org/docs/PerceptualVBLSyncTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
PerceptualVBLSyncTest([screen=max][, stereomode=0][, fullscreen=1][, doublebuffer=1][, maxduration=10][, vblSync=1][, testdualheadsync=0][, useVulkan=0])
```

`Screen('Flip')`와 `Screen('WaitBlanking')`가 수직 귀선(vertical retrace)에 동기화되는지 눈으로 확인하는 테스트예요.

- `screen` — 화면 핸들 하나, 또는 생략하면 최대 id 디스플레이를 써요. stereomode 10에서는 `[0 1]`처럼 핸들 벡터 두 개를 줄 수 있어요. stereomode가 10이 아니어도 화면 두 개 벡터를 주면 두 디스플레이에 별도 온스크린 창이 열리고 multiflip 모드 2로 Flip해요. 첫 디스플레이는 VBL에, 둘째는 첫째의 버퍼 스왑에 동기화돼요.
- `stereomode` — 기본값 0(스테레오 없음)이에요.
- `fullscreen` — 기본값 1이에요. 전체 화면이 아니면 버퍼 스왑 동기화를 제대로 기대할 수 없어요.
- `doublebuffer` — 기본값 1이에요. 단일 버퍼 모드에서는 귀선 동기화가 없어서 동기화 실패 시 티어링을 흉내 낼 수 있어요.
- `maxduration` — 키 입력이나 이 시간(초, 기본값 10)이 지날 때까지 실행해요.
- `vblSync` — 1이면 버퍼 스왑을 모니터 수직 귀선에 동기화하고, 0이면 즉시 스왑해 보통 티어링이 생겨요.
- `testdualheadsync` — 0이 아니고 `vblSync`가 0이면 비디오 스캔아웃 위치가 디스플레이 높이 절반에 닿을 때까지 기다렸다 스왑해요. 디스플레이들이 제대로 동기화됐으면 높이 절반쯤에 정적인 균열선이 보이고, 선이 떠돌거나 디스플레이마다 세로 위치가 어긋나면 동기화가 안 된 거예요. 이 로직은 여러 디스플레이에 걸친 단일 X-Screen인 Linux에서 개발·테스트됐고, 다른 운영체제·구성에는 맞지 않을 수 있어요.
- `useVulkan` — 1이면 OpenGL 대신 Vulkan 디스플레이 백엔드를 써요.

정상이라면 균열이나 이상한 무늬 없이 균일하게 깜빡이는 회색 배경이 보여요. 불균일하게 깜빡이면 자극 시작 시점의 수직 귀선 동기화가 그래픽 하드웨어나 드라이버 문제로 안 되는 거예요. 노란 가로선 무늬가 보인다면 화면 맨 위쪽에 촘촘히 몰려 있어야 하고, 중간·아래쪽이나 무작위로 흩어지면 드라이버 버그나 배경 작업(바이러스 스캐너, Spotlight 색인 등) 때문인 나쁜 타이밍을 의심해요.

원본 파일은 `Psychtoolbox/PsychTests/PerceptualVBLSyncTest.m`이에요.

[역주] 원문은 "bufferswaps", "imhogenous", "homogenous"로 적어요. buffer swaps, inhomogeneous, homogeneous의 표기예요.
