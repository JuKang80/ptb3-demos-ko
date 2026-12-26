# ImageUndistortionDemo — GPU 가속 이미지 기하 왜곡 보정 데모

- 원문: https://psychtoolbox.org/docs/ImageUndistortionDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

`ImageUndistortionDemo(calibfilename [, imagefilename])`는 GPU 가속으로 이미지의 기하 왜곡을 보정하는 방법을 보여 주는 아주 대략적인 데모예요. 소속 폴더는 PsychDemos예요.

`calibfilename`은 보정 파일 이름이에요. PsychImaging의 'GeometryCorrection' 태스크에서도 쓰는 파일이고, DisplayUndistortionBVL, DisplayUndistortionCSV, DisplayUndistortionBezier 같은 보정 절차로 만들어요. `imagefilename`은 처리할 이미지 파일의 선택적 이름이에요. 생략하면 표준 토끼 이미지를 쓰고, 'checkerboard'로 두면 체커보드 패턴을 써요.

> [역주] 원문은 표준 토끼 이미지를 "our standardy bunny image"라고 적어요. standard의 오타로 보여요.

왜곡이 보정된 이미지가 표시된 뒤 아무 키나 누르면 데모가 끝나요. 원문은 이 데모가 바로 쓸 수 있는 완성품이라기보다, 목적에 맞는 코드를 쓰기 시작할 때 참고할 템플릿에 가깝다고 적어요.

파일 위치는 `Psychtoolbox/PsychDemos/ImageUndistortionDemo.m`이에요.
