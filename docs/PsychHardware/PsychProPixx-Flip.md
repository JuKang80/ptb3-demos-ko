# PsychProPixx('Flip') — 대기 중인 이미지 수동 Flip

- 원문: https://psychtoolbox.org/docs/PsychProPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 ('QueueImage' 항목 안의 설명, 단독 페이지 미확인)

`presenting = PsychProPixx('Flip' [, tWhen]);`

'QueueImage'에 `tWhen` 값 -1을 넘겨 Screen('Flip')이 자동으로 실행되지 않게 했을 때, 실제 Flip을 일으키려고 직접 호출하는 명령이에요. 반환값 `presenting`의 의미는 'QueueImage'의 것과 같아요. 즉 제시가 일어나면 오프라인 타임스탬핑 모드(flipmethod 2)에서는 1로, 그렇지 않으면 합성 이미지 전체의 자극 시작 시점 Flip 타임스탬프로 반환되고, 이미지가 방금 대기열에 들어갔을 뿐이면 0으로 반환돼요.

이렇게 자극 이미지의 대기열 넣기와 처리를 실제 Flip과 분리하면 Octave/Matlab의 cpu 계산을 gpu 렌더링과 더 잘 겹칠 수 있어요.
[역주] 원문은 CPU와 GPU를 cpu, gpu로 소문자 표기해요. 또 이 하위 명령은 별도 항목이 아니라 'QueueImage' 설명 안에서만 소개돼요.
