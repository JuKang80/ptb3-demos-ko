# ResponsePixx('StartNow') — 버튼 반응 수집 즉시 시작

- 원문: https://psychtoolbox.org/docs/ResponsePixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[startTimeBox, startTimeGetSecs] = ResponsePixx('StartNow' [, clearLog=0][, buttonLightState][, buttonLightIntensity]);`

버튼 반응 수집을 즉시, 즉 시스템에서 가능한 최소 지연으로 시작해요. 새 시행 시작처럼 새 반응을 기록하기 전에 현재 저장된 버튼 반응을 모두 버리려면 선택 플래그 `clearLog`를 1로 설정해요.

선택 벡터 `buttonLightState`로 버튼 조명의 켜짐·꺼짐 상태를 정할 수 있어요. 예를 들어 `[0,1,0,0,1]`이면 버튼 2와 5 안의 조명을 켜고 버튼 1, 3, 4의 조명을 꺼요. 기본값으로는 버튼 조명 상태를 바꾸지 않아요. 선택 값 `buttonLightIntensity`는 0.0부터 1.0 범위에서 버튼 조명의 밝기를 조절해요.

반환값 `startTimeBox`는 수집이 실제로 시작된 Datapixx 시계 시간 타임스탬프예요. 두 번째 선택 반환 인자 `startTimeGetSecs`로는 같은 타임스탬프를 Psychtoolbox GetSecs 시간으로 변환한 값을 얻을 수 있어요. 더 정밀한 사후 변환이 필요하면 PsychDataPixx의 변환 함수로 `startTimeBox`를 GetSecs 시간으로 바꿀 수 있어요.

로깅이 이미 시작된 상태에서도 여러 번 호출할 수 있어요. 저장된 반응 로그를 지우거나 버튼 조명 상태만 바꾸고 싶을 때 그렇게 해요.
