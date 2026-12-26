# MultiTouchMinimalDemo — 멀티터치 터치스크린 기본 데모

- 원문: https://psychtoolbox.org/docs/MultiTouchMinimalDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`MultiTouchMinimalDemo([dev][, screenId=max][, verbose=0])`

멀티터치 터치스크린용 기본 PsychDemos 데모예요. 실행한 뒤 ESCape 키를 누르면 멈춰요. 화면을 만지면 알록달록한 덩어리가 살아나는 모습을 볼 수 있어요.

데모는 사용 가능한 첫 터치스크린을 쓰려 하고, 터치스크린이 없으면 사용 가능한 첫 터치패드를 써요. `dev` 장치 핸들을 넘겨 특정 터치 장치를 고를 수도 있어요. 터치패드 사용에는 보통 특별한 구성이 필요하며, 자세한 내용은 `help TouchInput`을 보라고 해요.

선택 인자 `screenId`로 표시할 화면(보통 터치스크린 표시면의 screenId)을 고를 수 있고, 생략하면 기본 최대 screenId를 골라요. 선택 인자 `verbose` 플래그를 1로 두면 각 터치 지점의 고유 터치 id와 터치 갱신 사이 시간 차이(밀리초)가 출력돼요. `DrawText`가 다른 그리기 함수 대부분보다 느려서 처리가 다소 느려져요.

이 데모는 현재 Linux + X11 표시 시스템에서 동작하고 Linux + Wayland에서는 동작하지 않으며, MS-Windows 10 이후에서도 동작해요. 기능과 설정의 배경 정보는 `help TouchInput`을 보라고 해요.

파일 위치는 `Psychtoolbox/PsychDemos/MultiTouchMinimalDemo.m`이에요.

[역주] 원문의 "is more slow"는 is slower의 표기로 보여요.
