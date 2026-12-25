# Eyelink_FixWindowFastSamples — 빠른 샘플 고정 창 데모

- 원문: https://psychtoolbox.org/docs/SR-ResearchDemos (메인 페이지 데모 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

빠른 시선 샘플을 온라인으로 가져오는 방법을 보여 주는 EyeLink 시선 연동(gaze-contingent) 데모예요. 각 시행에서는 시선이 중앙 사각형 창 안에 500ms 연속 머무른 것이 탐지되거나 스페이스바를 누를 때까지 중앙 십자선이 제시돼요. 그다음 이미지가 제시되고, 스페이스바를 누르면 시행이 끝나요.

이 데모는 빠른 샘플 방식, 즉 Eyelink('NewFloatSampleAvailable')/Eyelink('NewestFloatSample') 함수 쌍으로 가장 최근 샘플에 온라인 접근하는 쪽에 속해요. 이 방식은 시선 위치를 최대한 빨리 얻을 때 쓰며, 연속 샘플을 전부 가져온다고 보장하지 않고 이벤트 확인은 안 돼요.

[역주] 메인 페이지의 FixWindowFastSamples 링크는 404였고(2026-12-24 확인), 단독 페이지 존재는 미확인이에요. 호출 구문과 인자는 원문 메인 페이지에 없어 미확인이에요.
