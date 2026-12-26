# PsychProPixx('SetupFastDisplayMode') — ProPixx 고속 표시 모드 설정

- 원문: https://psychtoolbox.org/docs/PsychProPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychProPixx('SetupFastDisplayMode', window, rate [, flipmethod=0][, localcalibration=none][, dogpumeasure=0]);`

ProPixx 고속 표시 모드를 설정해요. 원문은 이 대목을 "Setup for Propixx fast display mode"라고 적어요.
[역주] 제품명 표기가 ProPixx가 아닌 Propixx로 적혀 있어요.

`window`는 ProPixx에 표시하는 온스크린 창의 핸들이에요. `rate`는 원하는 업데이트 속도(주사율(refresh rate) 배수)로, 4면 4배 속도(= 120 * 4 = 480 Hz), 12면 12배 속도(= 120 * 12 = 1440 Hz)예요.

`flipmethod`는 자극 이미지를 화면에 Flip하는 방법이에요. 0은 표준 Screen('Flip'), 1은 Screen('AsyncFlipBegin') 비동기 Flip, 2는 PsychProPixx('GetTimingSamples')로 타임스탬프를 나중에 가져오는 최적화된 비차단 Flip이에요. 방법 2가 가장 효율적이지만 Linux에서 오픈소스 그래픽 드라이버를 쓸 때만 지원돼요. 방법 1은 두 번째로 효율적일 가능성이 높고 모든 운영체제에서 동작해야 하지만, 반환되는 타임스탬프를 이해하려면 비동기 Flip의 규칙을 알아야 해요. 방법 0은 어떤 시스템에서든 가장 쓰기 쉽지만, 가장 비효율적일 가능성도 높아요.
[역주] 원문은 "The most easy way"라고 적어요. easiest가 맞는 표현으로 보여요.

`localcalibration`은 로컬 방법으로 디스플레이 기하 보정을 할 보정 파일을 지정해요. 보통 전역 보정을 쓰는 것보다 느리므로, 전역 보정을 쓰고 이 매개변수는 []로 비워 두는 편이 좋다고 해요.

`dogpumeasure`를 1로 설정하면 그래픽 카드(gpu)가 프레임마다 실제로 처리하는 시간을 높은 정밀도로 측정해요. 단, gpu와 그래픽 드라이버가 이를 지원해야 해요. 벤치마킹과 코드 튜닝에 유용해요. 결과는 전역 변수 `gpudur`로 반환되고, PsychProPixx('DisableFastDisplayMode', 1)로 선택적으로 그릴 수 있어요.
[역주] 원문은 GPU를 gpu로 소문자 표기해요.
