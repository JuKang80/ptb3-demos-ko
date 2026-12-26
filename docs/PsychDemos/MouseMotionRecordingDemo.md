# MouseMotionRecordingDemo — KbQueue로 마우스 움직임 기록

- 원문: https://psychtoolbox.org/docs/MouseMotionRecordingDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 인자는 원문에 적혀 있지 않아 미확인입니다.

KbQueues로 마우스 움직임을 기록하는 PsychDemos 데모로, Linux와 Windows에서 마우스·터치패드 움직임 데이터를 아주 기본적으로 기록하는 법을 보여 줘요. 키보드의 키를 누르면 데모가 끝나요.

장치 자체의 원시(raw) 움직임 기록을 요청하므로, 단위는 장치와 운영체제에 따라 달라지는 거리 단위이며 반드시 화면 픽셀은 아니에요. 포인터 가속·탄도(ballistics)는 움직임에 적용되지 않아야 해요. 비교를 위해 커서 위치, 적분한 원시 위치, 보고된 원시 움직임 변화량을 출력하고, 일부 운영체제와 장치 조합에서는 마우스 휠 움직임도 출력해요.

주어진 마우스 장치마다 보고 위치를 직접 보정·대응시켜야 할 수 있어요. 예를 들어 400 DPI 마우스는 1000 DPI 마우스와 다른 단위로 보고할 수 있어요. 이 기능은 Apple macOS에서는 지원되지 않아요.

파일 위치는 `Psychtoolbox/PsychDemos/MouseMotionRecordingDemo.m`이에요.

[역주] 원문의 "neccessarily"는 necessarily, "pointe"는 pointer의 오타로 보여요.
