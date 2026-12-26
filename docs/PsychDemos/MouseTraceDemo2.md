# MouseTraceDemo2 — 마우스 궤적 그리기 (효율판)

- 원문: https://psychtoolbox.org/docs/MouseTraceDemo2
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 인자는 원문에 적혀 있지 않아 미확인입니다.

마우스로 곡선을 그리는 PsychDemos 데모예요. MouseTraceDemo와 같지만, `Screen('Flip')`에게 Flip 뒤 프레임버퍼를 지우지 말라고 요청해요. 그래서 매 프레임 전체 마우스 궤적을 다시 그릴 필요가 없어요. 최적 성능을 위해 PsychImaging을 통한 이미징 파이프라인을 써요.

같이 보기는 PsychDemos, MouseTraceDemo, GetMouse예요. 이력은 4/23/05 mk가 MouseTraceDemoOSX에서 파생했고, Flip의 새 "지우지 않음" 모드를 써서 매 Flip 뒤 지난 궤적 전체를 다시 그리는 일을 피하므로 더 빠르다고 적혀 있어요.

파일 위치는 `Psychtoolbox/PsychDemos/MouseTraceDemo2.m`이에요.
