# ResponsePixx('StopNow') — 버튼 반응 수집 즉시 중지

- 원문: https://psychtoolbox.org/docs/ResponsePixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[stopTimeBox, stopTimeGetSecs] = ResponsePixx('StopNow' [, clearLog=0][, buttonLightState][, buttonLightIntensity]);`

버튼 반응 수집을 즉시, 즉 시스템에서 가능한 최소 지연으로 멈춰요. 선택 인자의 의미는 'StartNow'를 보라고 해요.

로깅이 이미 멈춘 상태에서도 여러 번 호출할 수 있어요. 저장된 반응 로그를 지우거나 버튼 조명 상태만 바꾸고 싶을 때 그렇게 해요.
