# MultiTouchPinchDemo — 두 손가락 핀치 감지 데모

- 원문: https://psychtoolbox.org/docs/MultiTouchPinchDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`MultiTouchPinchDemo([dev][, screenId=max][, debug=0])`

멀티터치 터치스크린용 기본 PsychDemos 데모예요. 실행한 뒤 ESCape 키를 누르거나 데모 시행 열 개를 마치면 멈춰요. "두 손가락 핀치" 감지를 위한 간단한 코드 구현을 보여 줘요.

데모는 무작위 위치에 선분을 그리고, 사용자가 터치스크린에 두 손가락을 올려 선분을 손가락 사이에서 "짜내듯" 좁히기를 기대해요. 두 손가락을 충분히 가깝게 움직이고 선분이 두 손가락 사이에 있으면 시행이 완료돼요. 동기는 https://psychtoolbox.discourse.group/t/help-with-multitouch/4953 의 선 교차 과제예요.

데모는 사용 가능한 첫 터치스크린을 쓰려 하고, 터치스크린이 없으면 사용 가능한 첫 터치패드를 써요. `dev` 장치 핸들을 넘겨 특정 터치 장치를 고를 수도 있어요. 터치패드 사용에는 보통 특별한 구성이 필요하며, 자세한 내용은 `help TouchInput`을 보라고 해요.

선택 인자 `screenId`로 표시할 화면(보통 터치스크린 표시면의 screenId)을 고를 수 있고, 생략하면 기본 최대 screenId를 골라요. `debug` 인자의 의미는 원문에 적혀 있지 않아 미확인입니다.

이 데모는 현재 Linux + X11 표시 시스템에서 동작하고 Linux + Wayland에서는 동작하지 않으며, MS-Windows 10 이후에서도 동작해요. 기능과 설정의 배경 정보는 `help TouchInput`을 보라고 해요.

파일 위치는 `Psychtoolbox/PsychDemos/MultiTouchPinchDemo.m`이에요.

[역주] 원문의 "comleting"은 completing, "put to finger"는 put two fingers, "between their finger"는 between their fingers의 표기로 보여요.
