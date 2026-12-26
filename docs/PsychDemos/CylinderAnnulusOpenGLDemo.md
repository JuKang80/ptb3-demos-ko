# CylinderAnnulusOpenGLDemo — 2D 이미지를 3D 원통 표면에 입히는 데모

- 원문: https://psychtoolbox.org/docs/CylinderAnnulusOpenGLDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `CylinderAnnulusOpenGLDemo([patternType=0][, multiSample=0])`

Matlab 스크립트에서 OpenGL 명령으로 2D 이미지를 3D 원통 표면에 입히는 방법을 보여 줘요. 파일시스템에서 지구 표면 JPEG 이미지를 Matlab `imread()`로 읽고, `Screen('MakeTexture')`로 Psychtoolbox 텍스처로 바꾼 뒤, `Screen('GetOpenGLTexture')`로 표준 OpenGL 호환 텍스처로 제공해요. 이 텍스처를 표준 OpenGL 명령으로 원통에 입히고, 단순 애니메이션 루프에서 회전하는 물체로 그려요. 아무 키나 누르면 데모가 끝나요.

선택 인자 `multiSample`은 이를 지원하는 하드웨어에서 픽셀당 `multiSample`개 샘플로 안티에일리어싱 그리기를 켜요. `patternType`을 0이 아닌 값으로 설정하면 지구 표면 텍스처 이미지 대신 특정 패턴을 회전 원통에 입혀요. 알고리즘으로 텍스처를 만드는 방법과, 고주파 경계 등에서 화질을 높이는 삼선형 밉맵 필터링 사용을 보여 줘요. 0은 지구 표면 JPEG 이미지, 1은 체커보드 패턴, 2는 단순 수직 고리(annulus)예요.

OpenGL Red Book을 OpenGL 프로그래밍 입문·참고서로 소개하고, 1.0판 온라인 주소와 opengl.org를 안내해요. 지구 표면 JPEG 이미지는 Linux/KDE 애플리케이션 kdeworldclock에서 가져왔고, kdeworldclock과 구성 요소는 GPL 라이선스예요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/CylinderAnnulusOpenGLDemo.m`이에요.

[역주] 원문의 "earths surface", "Matlabs imread()", "allows to enable", "a \"earth surface texture image\"" 표기는 원문 표기로 보여요.
