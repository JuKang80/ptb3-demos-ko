# CopyWindowTest — Screen('CopyWindow') 경로별 기본 정확성 테스트

- 원문: https://psychtoolbox.org/docs/CopyWindowTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
CopyWindowTest([uselegacy=0][, sf=1][, sd=1])
```

Screen('CopyWindow')의 서로 다른 경로에 대한 기본 정확성 테스트예요. 작은 직사각형 영역을 한 창에서 다른 창으로 복사해요. 각 원본 영역은 5x5 행렬로 25번 복사·복제돼요.

테스트하는 경로는 이래요.

- 오프스크린 -> 온스크린 창: 가장 자주 쓰이고 가장 빠른 경로예요.
- 오프스크린 -> 오프스크린: 오프스크린 창에서 다른 오프스크린 창으로 복사해요.
- 온스크린 창 -> 온스크린 창: 온스크린 창의 한 영역에서 다른 영역으로 복사해요.
- 온스크린 창 -> 오프스크린: 온스크린 창의 영역에서 오프스크린 창으로 복사해요.

현재 CopyWindow 구현에는 제한이 몇 가지 있어요.

- 오프스크린 창에서 같은 오프스크린 창으로는 복사할 수 없어요.
- 온스크린 창에서 다른 온스크린 창으로 복사할 수 없어요.
- 온스크린 창 -> 오프스크린 복사에서는 sourceRect와 targetRect 크기가 같아야 해요.

선택 인자 [copyMode]는 받지만 무시해요. 이 테스트 결과는 눈으로 보고 상식으로 확인해야 해요.

2012년부터 Psychtoolbox는 기본으로 이미징 파이프라인의 빠른 오프스크린 창 지원을 쓰고, 옛 레거시 경로는 쓰지 않아요. 레거시 경로는 덜 견고하고 느리고 덜 유연하며 기능이 더 제한돼 있어요. 예로 부동소수점 프레임버퍼, 멀티샘플 안티앨리어싱, 올바른 가림 검사를 갖춘 3D 렌더링을 지원하지 않아요. 레거시 경로는 그래픽 카드와 드라이버가 빠른 오프스크린 창을 지원하지 않거나, 플래그 2^24를 ConserveVRAMSetting으로 넣어 수동으로 강제할 때만 켜져요. 예는 `Screen('Preference', 'ConserveVRAM', 2^24);`예요. "help ConserveVRAMSettings"의 "kPsychDontAutoEnableImagingPipeline" 절을 보라고 원문이 적어요.

레거시 경로를 쓸 만한 유일하게 합리적인 이유는 그래픽 드라이버가 빠른 오프스크린 창 처리에 버그가 있고 드라이버 업데이트로도 고쳐지지 않을 때예요. 이 CopyWindowTest() 스크립트가 그런 버그를 드러내야 해요. 선택 플래그 'uselegacy'를 1로 설정해 레거시 경로를 테스트할 수도 있어요. sf와 sd 인자의 의미는 원문에 없어 미확인이에요.

원본 파일은 `Psychtoolbox/PsychTests/CopyWindowTest.m`이에요.

[역주] 원문은 "path's", "a offscreen", "ConsereVRAMSetting", "use test"로 적어요. 표기 차이·오타예요.
