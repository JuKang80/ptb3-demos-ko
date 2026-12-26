# DotDemoStencil — 스텐실 버퍼를 쓰는 점 움직임

- 원문: https://psychtoolbox.org/docs/DotDemoStencil
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

호출 구문은 `DotDemoStencil([showSprites = 0][, waitframes = 1])`예요. `Screen('DrawDots')` 하위 명령을 쓰는 점 움직임 데모예요.

`showSprites`를 0이 아닌 값으로 두면 점 대신 작은 스마일 텍스처를 그려 스프라이트 그리기를 보여 줘요. 0이거나 생략하면 점을 그려요.

`waitframes`는 점 필드를 갱신하기 전에 각 이미지를 보여 줄 비디오 주사 간격 수이고, 생략하면 기본값 1이에요.

아무 키나 마우스 버튼을 누르면 데모가 끝나고, 다시 그리기 1000번 뒤에는 스스로 끝나요. 데모 코드 맨 위에는 바꿔 볼 수 있는 파라미터가 많이 들어 있어요.

일부 MacOS/X 버전은 운영체제 버그로 점 그리기가 깨질 수 있어요. 그런 시스템(예: NVidia Geforce-7xxx 하드웨어의 OS/X 10.6.3)이면 `help ScreenDrawDots`에서 우회 방법을 확인하라고 적혀 있어요.

[역주] PsychDemos 목록 설명은 스텐실 버퍼 사용을 보여 주는 점 움직임 데모라고 적지만, 단독 페이지 본문은 스텐실을 언급하지 않고 DotDemo 설명과 거의 같아요. 스텐실을 실제로 어떻게 쓰는지는 단독 페이지에서 미확인이에요. 원문 표기는 `SCREEN('DrawDots')`, `MacOS/X`, `NVidia`예요.

파일 위치는 `Psychtoolbox/PsychDemos/DotDemoStencil.m`이에요.
