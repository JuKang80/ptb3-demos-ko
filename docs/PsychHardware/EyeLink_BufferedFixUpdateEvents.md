# EyeLink_BufferedFixUpdateEvents — 버퍼 FIXUPDATE 이벤트 데모

- 원문: https://psychtoolbox.org/docs/EyeLink_BufferedFixUpdateEvents
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (이벤트·샘플 필드 목록 포함)

버퍼에서 온라인 이벤트를 가져오는 방법을 보여 주는 간단한 EyeLink 시선 연동(gaze-contingent) 데모예요. 각 시행에서는 빨간 시선 연동 점이 겹쳐진 이미지가 제시되고, 점 위치는 FIXUPDATE 이벤트로 50ms마다 온라인 갱신되는 고정의 평균 x·y 좌표를 따라가요. 각 시행은 스페이스바를 누르면 끝나요.

FIXUPDATE 이벤트는 현재 고정에 대한 업데이트를 일정 간격으로 보내요. 기본 간격은 50ms이고, 첫 업데이트는 고정 시작 후 한 간격이 지나서, 마지막 업데이트는 고정 종료 시점에 보내져요. 이 데모는 FIXUPDATE 이벤트로 각 고정 구간에 걸친 평균 시선 x·y 위치를 가져와요.

```matlab
Eyelink_BufferedFixUpdateEvents(screenNumber)
```

screenNumber는 선택 인자로 PsychImaging('OpenWindow', ...)에 넘길 값을 지정해요. 지정하지 않거나 비어 있으면 기본값으로 max(Screen('Screens'))를 써요.

## 버퍼 데이터

'GetNextDataType'/'GetFloatData' 함수 쌍으로 버퍼에 쌓인 샘플과 이벤트에 접근해요. 이벤트 종류와 번호는 STARTBLINK 3, ENDBLINK 4, STARTSACC 5, ENDSACC 6, STARTFIX 7, ENDFIX 8, FIXUPDATE 9, SAMPLE_TYPE 200, MISSING_DATA -32768이에요.

버퍼 데이터는 연속 샘플을 하나도 빠뜨리지 않고 온라인으로 가져오거나, 고정·도약·깜빡임 같은 이벤트 데이터를 온라인으로 가져올 때 써요. 다만 일부 버퍼 이벤트는 속도·가속도 계산에 걸리는 시간 때문에 온라인에서 쓸 수 있게 되기까지 시간이 걸려요. 시선 위치를 최대한 빨리 가져오거나 이후 샘플·이벤트를 전부 받을 필요가 없으면 Eyelink('NewFloatSampleAvailable')/Eyelink('NewestFloatSample') 쌍을 쓰라고 안내해요.

## 구조체 필드

- STARTBLINK, STARTSACC, STARTFIX: type(이벤트 번호), eye(0=왼쪽 눈, 1=오른쪽 눈), sttime(이벤트 시작 시간)
- ENDBLINK: type, eye, sttime, entime(이벤트 종료 시간)
- ENDSACC: type, eye, sttime, entime, gstx·gsty(도약 시작 시선 위치), genx·geny(도약 종료 시선 위치), supd_x·supd_y(도약 시작 시점의 도당 픽셀 값), eupd_x·eupd_y(도약 종료 시점의 도당 픽셀 값)
- FIXUPDATE, ENDFIX: type, eye, sttime, entime, gavx·gavy(고정 중 평균 시선 위치), ava(평균 동공 크기), supd_x·supd_y, eupd_x·eupd_y
- SAMPLE_TYPE: time(샘플 시간), type(SAMPLE=200), pa(왼쪽·오른쪽 동공 크기), gx·gy(왼쪽·오른쪽 시선 좌표), rx·ry(도당 픽셀 값), buttons(버튼 상태와 변화), hdata(8개 필드 목록이며 처음 4개 값, 즉 보정되지 않은 타깃 스티커 x·y, 타깃 스티커 거리(mm), 타깃 플래그만 중요해요)

원문은 pa 설명을 "[lef eye pupil size, right eye pupil size]"라고 적고, hdata 목록을 대괄호로 열어 소괄호로 닫아요.
[역주] lef는 left의 오타이고, hdata 목록의 닫는 괄호 표기가 여는 괄호와 달라요.
