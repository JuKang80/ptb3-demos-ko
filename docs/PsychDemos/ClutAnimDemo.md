# ClutAnimDemo — CLUT 애니메이션으로 격자 움직이기 데모

- 원문: https://psychtoolbox.org/docs/ClutAnimDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

호출 구문은 `ClutAnimDemo([method=2])`예요. Screen('LoadNormalizedGammaTable') 명령이나 PsychImaging 기반 CLUT 애니메이션 지원을 써서, CLUT 애니메이션으로 움직이는 격자(grating)를 표시해요. 소속 폴더는 PsychDemos예요.

CLUT 애니메이션은 애니메이션을 얻는 아주 오래된 기법이라, 요즘에는 꼭 필요하거나 최선의 선택인 경우가 아주 드물어요. 원문은 이 방법을 고르기 전에 두 번 생각하라고 해요. 동작은 할 수 있지만 비효율적이고, 타이밍 면에서 믿기 어려울 수 있으며(method 2는 예외), 제대로 된 현대적 방법보다 대개 더 번거롭고 융통성이 없어요.

method가 0이면 하드웨어 감마 표를 즉시 갱신해요. 1이면 Screen('Flip')과 동기화해 하드웨어 감마 표를 갱신하는데, 정확히는 그러려고 시도해요. 동기화는 보장할 수 없고, 동기화를 이루려고 최선을 다할 뿐이에요. 기본값인 2는 하드웨어 감마 표를 갱신하는 대신 Psychtoolbox 영상 처리 파이프라인으로 CLUT 애니메이션을 구현해요. 타이밍 정밀도 면에서 믿을 수 있는 유일한 방법이고, MS-Windows에서 동작하는 유일한 방법이기도 해요. 다만 최근 그래픽 하드웨어가 필요하고 계산 시간도 조금 더 들어요.

원문은 대부분의 경우 method 2를 권하고, method 0이 가장 믿기 어렵다고 해요. 같이 보기로 PsychDemos, PsychImaging이 적혀 있어요.

파일 위치는 `Psychtoolbox/PsychDemos/ClutAnimDemo.m`이에요.

[역주] 원문의 clut는 CLUT의 소문자 표기예요. 또 "only needed or the best choice for very few use cases"는 문장 구조가 어색해요.
