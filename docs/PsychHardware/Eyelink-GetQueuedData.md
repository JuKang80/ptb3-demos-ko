# Eyelink('GetQueuedData') — 링크 큐의 샘플·이벤트 모두 꺼내기

- 원문: https://psychtoolbox.org/docs/Eyelink-GetQueuedData
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (행 구성은 그룹으로 요약)

```matlab
[samples, events, drained] = Eyelink('GetQueuedData' [, eye])
```

링크 큐에 쌓인 샘플과 이벤트를 모두 꺼내요. 열이 항목, 행이 eyelink 샘플 구조체 필드인 double 행렬을 반환하고, `drained` 플래그는 큐가 비워졌는지, 다시 호출해야 하는지를 알려요.

`eye` 인자(EyelinkInitDefaults가 반환하는 LEFT_EYE 또는 RIGHT_EYE)를 넣으면 그 눈의 raw 필드가 샘플에 포함돼요. 큐를 충분히 자주 비우지 않으면 가장 오래된 항목이 LOSTDATAEVENT로 대체되고, type 외 필드는 MISSING_DATA로 설정돼요.

샘플 행은 시간(트래커 활성화 이후 ms), type(SAMPLE_TYPE 또는 LOSTDATAEVENT), flags, 좌/우 동공 중심 x·y(카메라 좌표), 좌/우 HEADREF x·y(각도 시선 좌표), 좌/우 동공 크기, 좌/우 시선 위치 x·y(픽셀 좌표), 각도 해상도 x·y, status, input, 버튼 입력, 헤드트래커 데이터 순으로 31행까지예요. raw 필드를 요청하면 동공·각막 반사 센서 위치, 면적, 너비·높이, 추적 창 위치, 동공-각막 반사 차이 등 32~48행이 추가돼요.

일반 샘플에는 각막 반사 데이터가 없지만 일부 캘리브레이션 방법은 이를 필요로 해요. Eyelink 1000은 raw 샘플에 이 정보를 보내도록 설정할 수 있고, 이 함수 사용 전에 필요해요. 다만 SR-Research 측은 공식 지원·보장이 아니라고 강조해요. 준비로는 최신 SDK의 Eyelink.dll과 트래커 호스트 소프트웨어 설치, `link_sample_data = LEFT,RIGHT,GAZE,AREA,GAZERES,HREF,PUPIL,STATUS,INPUT,HMARKER`와 `inputword_is_window = ON` 명령이 적혀 있어요. 설정에 따라 동작하지 않을 수 있다는 주의도 있어요.

이벤트 행은 유효 시간, 이벤트 type, read, eye, 시작·종료 시간, HEADREF와 디스플레이 좌표의 시작·종료·평균 시선 위치, 시작·종료 동공 크기, 평균·최고 시선 속도, 시작·종료 각도 해상도, status 순으로 30행까지예요.

[역주] 원문 끝의 같이 보기 목록은 확인한 범위에서 비어 있어 미확인이에요.
