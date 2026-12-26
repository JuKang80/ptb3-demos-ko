# Kinect3DDemo — Kinect 영상·깊이 데이터 3D 표시 데모

- 원문: https://psychtoolbox.org/docs/Kinect3DDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`Kinect3DDemo([stereomode=0])`

Kinect 상자에서 영상과 깊이 데이터를 캡처하고 표시하는 PsychDemos 데모예요. USB 버스의 Microsoft Kinect 장치에 연결한 뒤, Kinect가 전달하는 영상과 깊이 데이터를 캡처하고 표시해요. 초기 프로토타입이에요.

제어 키와 의미는 이래요. `a`는 물체를 보는 사람에게서 멀리 옮겨 축소, `z`는 물체를 보는 사람 가까이 옮겨 확대예요. 왼쪽·오른쪽 커서 키는 물체를 수직축 둘레로 회전시키고, 위·아래 커서 키는 수평축 둘레로 회전시켜요. SPACE는 실시간 3D 피드를 켜고 끄고, `m`은 메시 표시와 포인트 클라우드 표시를 전환하며, ESCAPE는 데모를 종료해요.

옵션 `stereomode = n`에서 n > 0이면 입체 렌더링이 활성화돼요. 형상을 약간 다른 두 시점에서 렌더링하고 Psychtoolbox 내장 입체 표시 알고리즘 중 하나를 써서 3D 자극을 제시해요. 아주 예비 단계라 아직 그다지 잘 동작하지 않아요.

자세한 정보는 PsychKinect, PsychKinectCore, InstallKinect 도움말을 보세요.

파일 위치는 `Psychtoolbox/PsychDemos/Kinect3DDemo.m`이에요.

[역주] 원문의 "depths data"는 depth data의 표기로 보여요.
