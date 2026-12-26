# EyeLink_GCFastSamples — 빠른 온라인 샘플 데모

- 원문: https://psychtoolbox.org/docs/EyeLink_GCFastSamples
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (샘플 속성 목록 포함)

빠른 온라인 샘플을 가져오는 방법을 보여 주는 간단한 EyeLink 시선 연동(gaze-contingent) 데모예요. 각 시행에서는 빨간 시선 연동 점이 겹쳐진 이미지가 제시되고, 점 위치는 온라인으로 가져온 가장 최근 시선 샘플의 x·y 좌표에 따라 갱신돼요. 각 시행은 스페이스바를 누르면 끝나요.

```matlab
Eyelink_GCfastSamples(screenNumber)
```

screenNumber는 선택 인자로 PsychImaging('OpenWindow', ...)에 넘길 값을 지정해요. 지정하지 않거나 비어 있으면 기본값으로 max(Screen('Screens'))를 써요.

데모는 링크를 통해 새 샘플을 온라인으로 쓸 수 있는지 확인해요. 가장 최근 샘플이라 버퍼 데이터보다 빠르고, C API의 eyeLink_newest_float_sample()에 해당해요.

## 샘플 속성

- time: 샘플 시간
- type: SAMPLE=200
- gx, gy: 왼쪽·오른쪽 시선 좌표
- pa: 왼쪽·오른쪽 동공 크기
- rx, ry: 도당 픽셀 값
- buttons: 버튼 상태와 변화
- hdata: 8개 필드 목록이며 처음 4개 값, 즉 보정되지 않은 타깃 스티커 x·y, 타깃 스티커 거리(mm), 타깃 플래그만 중요해요.

원문은 사용법의 함수명을 Eyelink_GCfastSamples로 적어 페이지 제목 EyeLink_GCFastSamples와 대소문자가 다르고, pa 설명을 "[lef eye pupil size, right eye pupil size]"라고 적으며, hdata 목록을 대괄호로 열어 소괄호로 닫아요.
[역주] 함수명 대소문자 표기가 서로 다르고, lef는 left의 오타이며, hdata 목록의 닫는 괄호 표기가 여는 괄호와 달라요. 실제 함수명 표기는 미확인이에요.
