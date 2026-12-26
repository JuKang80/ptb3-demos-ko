# PsychProPixx('QueueImage') — 제시할 이미지 큐에 넣기

- 원문: https://psychtoolbox.org/docs/PsychProPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`presenting = PsychProPixx('QueueImage', image [, tWhen]);`

`image`를 제시 대기열에 넣어요. `image`는 적절한 크기의 텍스처나 오프스크린 창이어야 해요. 즉 온스크린 창의 너비와 높이의 절반이에요. 그리기에 맞는 오프스크린 창을 얻는 가장 쉬운 방법은 `image = PsychProPixx('GetImageBuffer');`를 쓰는 거예요.
[역주] 원문은 "The most easy way"라고 적어요. easiest가 맞는 표현으로 보여요.

충분한 수의 이미지가 대기열에 쌓이면 ProPixx 프로젝터를 구동할 최종 이미지가 만들어져 제시돼요. 다음 비디오 새로고침 시점에 제시되거나, 선택 인자 목표 시간 `tWhen`에 제시돼요. `tWhen`은 Screen('Flip') 명령으로 전달돼요. 제시가 일어나면 `presenting` 플래그는 오프라인 타임스탬핑 모드(flipmethod 2)에서는 1로, 그렇지 않으면 합성 이미지 전체의 자극 시작 시점 Flip 타임스탬프로 반환돼요. 이미지가 방금 대기열에 들어갔을 뿐이면 0으로 반환돼요.

`tWhen` 값으로 -1을 넘기면 Screen('Flip')이 자동으로 실행되지 않아요. 대신 Flip을 가능한 한 빨리 수행해야 할 때 `presenting`이 1로 반환되고, 실제 Flip을 일으키려면 `presenting = PsychProPixx('Flip' [, tWhen]);`를 직접 호출해야 해요. 반환값 `presenting`의 의미는 'QueueImage'의 것과 같아요.

이렇게 하면 자극 이미지의 대기열 넣기와 처리를 실제 Flip과 분리할 수 있어요. Octave/Matlab의 cpu 계산을 gpu 렌더링과 더 잘 겹칠 수 있는데, cpu 계산 대부분을 'QueueImage'와 최종 'Flip' 사이에 두는 방식이에요. 이는 주로 flipmethod 0에서 유리하고 flipmethod 1에서도 어느 정도 유리하지만, Linux 전용 flipmethod 2만큼 효율적이지는 않아요.
[역주] 원문은 CPU와 GPU를 cpu, gpu로 소문자 표기해요.
