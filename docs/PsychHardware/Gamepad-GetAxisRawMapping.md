# Gamepad('GetAxisRawMapping') — 축 원시 매핑 조회 안내

- 원문: https://psychtoolbox.org/docs/Gamepad
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌 (Gamepad 메인 페이지 성능 팁 기준, 한국어 설명·요약 재구성. 단독 페이지 미확인)

Gamepad 메인 페이지는 아주 빠른 조회가 필요하면 'GetButtonRawMapping', 'GetAxisRawMapping', 'GetHatRawMapping' 도움말을 보라고 안내해요. 조금 불편하지만 매우 빠른 장치 상태 조회 방식이라고 적어요.

축·버튼·햇(hat) 상태를 조회하는 하위 함수는 실행 시간이 짧도록 최적화돼 있어 시간에 민감한 루프 부분에 적합하다고도 적어요. 이 하위 명령의 호출 구문, 인자, 반환값은 메인 페이지에 없어 미확인이에요.
