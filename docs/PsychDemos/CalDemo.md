# CalDemo — PsychCal 보정 구조·루틴 기본 사용 데모

- 원문: https://psychtoolbox.org/docs/CalDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌 (변경 이력 요약 포함)

PsychCal 보정 구조와 관련 루틴의 기본 사용법을 보여 주는 데모예요. 호출 구문과 인자는 원문에 없어 미확인이에요.

같이 보기로 PsychCal, DKLDemo, RenderDemo, DumpMonCalSpd가 적혀 있어요.

변경 이력 요약이에요. 2007-01-15 dhb가 작성했고, 2008-09-27 파일 이름 입력과 그래프 라벨 정리, 감마 방법 입력이 더해졌어요. 2014-05-08 @CalStruct 객체로 보정 자료에 접근하는 방식이 반영됐고, 2014-07-09 원래 PTB 방식과 새 객체 지향 보정 코드(BrainardLabToolbox) 모두에서 동작하게 됐어요. 2023-06-30 하드웨어에 항상 256칸 감마 CLUT가 있다고 가정하지 않고 gammaTable에서 크기를 가져오도록 바뀌었어요. 원문은 대부분 현대 시스템의 현대 하드웨어에는 그 가정이 맞지 않는다고 적어요.

파일 위치는 `Psychtoolbox/PsychDemos/CalDemo.m`이에요.

[역주] 원문 같이 보기에서 DKLDemo 링크 표기가 `[DKLDemo](DKLDemo)` 형태로 겹쳐 보여요. 또 gitHub 표기는 GitHub의 대소문자 표기와 달라요.
