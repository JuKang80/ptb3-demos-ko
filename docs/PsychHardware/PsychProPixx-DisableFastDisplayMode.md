# PsychProPixx('DisableFastDisplayMode') — 고속 표시 모드 끄기

- 원문: https://psychtoolbox.org/docs/PsychProPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychProPixx('DisableFastDisplayMode' [, plottimestamps]);`

Propixx 모드를 끄고 내부 변수를 초기화하는 등의 일을 해요. 선택 플래그 `plottimestamps`를 1로 설정하면 프레임 제시 지속 시간을 보여 주는 그래프가 만들어지고, 벤치마킹이 켜져 있었다면 gpu 렌더링 시간의 수집된 타임스탬프도 선택적으로 그려져요.
[역주] 원문은 제품명을 Propixx로 적고, GPU를 gpu로, render time을 rendertime으로 붙여 적어요.
