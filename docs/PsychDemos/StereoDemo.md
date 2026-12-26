# StereoDemo — 레거시 스테레오 자극 제시 데모

- 원문: https://psychtoolbox.org/docs/StereoDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

`StereoDemo(stereoMode)`

OpenGL-Psychtoolbox로 스테레오 자극을 제시하는 방법을 보여 주는 데모예요.

사용 중단(DEPRECATED)! 이 데모는 레거시 스테레오 지원만 보여 줘요. 최근 그래픽 카드가 있으면 대신 ImagingStereoDemo.m을 보세요. Psychtoolbox로 스테레오 자극을 제시하는 훨씬 좋고 유연하며 견고한 방법을 보여 줘요. 아무 키나 누르면 언제든 데모를 중단해요.

`stereoMode`는 사용할 스테레오 디스플레이 알고리즘 유형을 지정해요.

- 0: 모노 디스플레이, 스테레오 없음
- 1: Flip 프레임 스테레오(시간적으로 인터리브). 운영체제가 지원하는 셔터 안경이 필요해요(예: CrystalEyes 셔터 안경).
- 2: 상/하 이미지 스테레오(lefteye=top), 특수 CrystalEyes 하드웨어용이기도 해요.
- 3: 같지만 lefteye=bottom이에요.
- 4: 자유 융합(lefteye=left, righteye=right). screenid 0과 함께 쓰면 MS-Windows 듀얼 디스플레이 스테레오 출력에 원하는 설정이에요.
- 5: 교차 융합(lefteye=right …)
- 6~9: 색 필터 안경용 애너글리프 스테레오의 여러 모드예요. 6은 Red-Green, 7은 Green-Red, 8은 Red-Blue, 9는 Blue-Red예요.
- 10: 듀얼 창 스테레오. 온스크린 창 두 개를 열고 첫째는 왼쪽 눈, 둘째는 오른쪽 눈 뷰를 표시해요. 모든 그리기와 Flip 명령은 첫째 창으로 보내면 PTB가 나머지를 처리해요. 이 모드는 주로 MacOS/X의 듀얼 디스플레이 스테레오에 유용해요. 비교적 최신 그래픽 하드웨어에서만 동작하고 지원되지 않는 하드웨어에서는 오류와 함께 중단돼요.
- 11: 모드 1(프레임 순차)과 같지만 그래픽 카드가 지원하는 네이티브 방식 대신 Screen의 내장 방식을 써요.

파일 위치는 `Psychtoolbox/PsychDemos/StereoDemo.m`이에요.

[역주] 원문의 "wit", "MacOS/X" 표기는 오타·표기로 보여요.
