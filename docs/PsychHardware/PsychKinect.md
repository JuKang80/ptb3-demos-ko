# PsychKinect — Microsoft Kinect 깊이 카메라 고수준 드라이버

- 원문: https://psychtoolbox.org/docs/PsychKinect
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성 (하위 명령 Shutdown·ApplyCalibrationFile·CreateObject·DeleteObject·DrawObject 설명 포함)

Microsoft Kinect 깊이 카메라를 제어하고 접근하는 고수준 드라이버예요. Kinect는 깊이를 재는 "3차원 카메라"로, 일반 USB 웹캠 같은 컬러 카메라가 640x480 픽셀 해상도, RGB8 색상, 최대 초당 30프레임으로 장면을 찍고, 깊이 센서가 각 "픽셀"까지의 거리를 재요. 색상 이미지에 깊이 정보가 붙어 나와 관찰한 시각 장면의 3차원 구조를 추론하고 장면을 3차원으로 복원하는 데 쓸 수 있어요. 기본 기능 데모는 KinectDemo와 Kinect3DDemo를 보라고 안내해요.

내부적으로는 실제로 Kinect와 연결되는 PsychKinectCore MEX 파일을 써요. 지원 환경은 Matlab 7.4(R2007a) 이후의 Microsoft Windows, Matlab이나 Octave를 쓰는 GNU/Linux, OS/X에서 Matlab이나 Octave를 쓰는 Intel 기반 Macintosh예요. Linux와 OSX에서는 Microsoft Kinect의 모든 버전을 지원하지만, Microsoft Windows에서는 현재 원래 XBOX-360 Kinect만 지원해요.

필요한 것은 Microsoft Kinect(2010년 12월 기준 약 150달러라고 적혀 있어요), Kinect를 컴퓨터의 표준 USB 포트에 연결하는 인터페이스 케이블(따로 사거나 단독형 Kinect에 포함돼요), OpenKinect 프로젝트의 무료 오픈소스 libfreenect와 libusb 라이브러리·드라이버예요. 이 라이브러리를 따로 설치하지 않으면 드라이버가 "Invalid MEX file" 오류로 중단돼요. 설치 안내와 라이선스 조건은 `help InstallKinect`를 보라고 해요.

대부분의 함수는 PsychKinectCore() MEX 파일의 일부라, 도움말은 `PsychKinectCore FUNCTIONNAME ?`처럼 함수명을 넣어 얻어요. 이 페이지에 직접 적힌 하위 명령은 다음과 같아요.

- `PsychKinect('Shutdown');` — PsychKinect의 내부 자원을 모두 해제해요.
- `PsychKinect('ApplyCalibrationFile', kinect, calibFileName);` — rgbDemo 소프트웨어가 만든 .yml 보정 파일 `calibFileName`에서 Kinect 보정을 불러와 핸들 `kinect`인 Kinect에 적용해요.
- `kobject = PsychKinect('CreateObject', window, kinect [, oldkobject]);` — 지정한 `window`용 새 kobject를 `kinect` 핸들이 가리키는 Kinect로 만들어요. `oldkobject`를 주면 메모리와 자원을 아끼려고 재활용하고, 없으면 새 객체를 만들어요. 2차원 모드가 필요하므로 `Screen('BeginOpenGL', window);`와 `Screen('EndOpenGL', window);` 호출 안에서는 쓰지 말라고 해요. kobject는 Kinect가 감지한 장면의 3차원 기하를 담고, `PsychKinect('GrabFrame', kinect);`로 고른 현재 "3d video frame"에 대응해요. 구조체 변수라 직접 접근하거나 다른 PsychKinect 함수에 넘겨 표시·처리할 수 있어요.
- `PsychKinect('DeleteObject', window, kobject);` — 더 필요 없는 `kobject`를 `window`에서 지워요. 작업 루프에서는 계산 효율을 위해 다음 `PsychKinect('CreateObject', …);` 호출에 `oldkobject`로 넘겨 재활용할 수도 있어요. CreateObject와 마찬가지로 BeginOpenGL·EndOpenGL 안에서는 쓰지 말라고 해요.
- `PsychKinect('DrawObject', window, kobject [, drawtype=0]);` — kobject에 저장된 3차원 장면을 고른 `window`에 현재 OpenGL 설정으로 그려요. 선택 인자 `drawtype`이 렌더링 종류를 정하는데, 0(기본값)은 감지된 모든 3차원 점의 색상 점 구름을, 1은 촘촘한 텍스처 3차원 표면 메시를 그려요. 3차원 모드가 필요하므로 이 함수는 BeginOpenGL·EndOpenGL 호출 사이에 넣어야 해요.

[역주] 원문은 "demonstrate this basic functions"처럼 this 뒤에 복수형을 쓰고, "A interface cable"처럼 a/an이 어긋나며, CreateObject 설명의 "so save memory"는 to save로 보여요. 또 "kobject can then by accessed"는 be accessed의 오표기로 보여요.

파일 위치는 `Psychtoolbox/PsychBasic/PsychKinect.m`이에요.
