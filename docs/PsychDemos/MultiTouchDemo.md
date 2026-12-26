# MultiTouchDemo — 멀티터치 터치스크린 고급 데모

- 원문: https://psychtoolbox.org/docs/MultiTouchDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`MultiTouchDemo([dev][, screenId=max][, verbose=0])`

멀티터치 터치스크린용 고급 PsychDemos 데모예요. 실행한 뒤 ESCape 키를 누르면 멈춰요. 화면을 만지면 알록달록한 덩어리가 살아나는 모습을 볼 수 있어요.

데모는 사용 가능한 첫 터치스크린을 쓰려 하고, 터치스크린이 없으면 사용 가능한 첫 터치패드를 써요. `dev` 장치 핸들을 넘겨 특정 터치 장치를 고를 수도 있어요. 터치패드 사용에는 보통 특별한 구성이 필요하며, 자세한 내용은 `help TouchInput`을 보라고 해요.

선택 인자 `screenId`로 표시할 화면(보통 터치스크린 표시면의 screenId)을 고를 수 있고, 생략하면 기본 최대 screenId를 골라요. `verbose`를 1로 두면 각 터치 지점에 관한 사용 가능한 모든 정보가 터치 지점 가까이에 표시돼요. 텍스트를 그만큼 많이 그리는 일은 아주 느리므로, 데모는 터치 지점을 아주 천천히만 갱신해요.

데모는 터치와 그 위치, 타이밍을 추적·표시할 뿐 아니라 접촉 모양 정보도 써서 그린 사각형의 가로세로 비율로 시각화해요. 접촉 방향 정보를 얻어 그에 맞게 그리려 하고, 터치 압력 정보를 얻거나 유도해 사각형 밝기를 조절해요. 쓰지 않지만 사용 가능한 속성으로는, 표면이 그 정보를 제공한다면 터치 표면 위를 맴도는 손가락이나 도구의 거리가 있어요.

이 데모는 현재 Linux + X11 표시 시스템에서 동작하고 Linux + Wayland에서는 동작하지 않으며, MS-Windows 10 이후에서도 동작해요. 기능과 설정의 배경 정보는 `help TouchInput`을 보라고 해요.

파일 위치는 `Psychtoolbox/PsychDemos/MultiTouchDemo.m`이에요.

[역주] 원문의 "A advanced"는 An advanced, "contacts orientation"은 contact's orientation의 표기로 보여요.
