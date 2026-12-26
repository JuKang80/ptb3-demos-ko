# SimpleHDRDemo — HDR 이미지 표시 기본 데모

- 원문: https://psychtoolbox.org/docs/SimpleHDRDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `SimpleHDRDemo([imfilename])`

호환되는 HDR 디스플레이 구성에서 고동적범위(HDR) 이미지를 불러와 보여 줘요. 아무 키나 누르면 데모가 종료돼요.

`imfilename`은 불러올 HDR 이미지의 선택 파일명이에요. 생략하면 Matlab에 번들된 표준 HDR 데모 이미지를 불러오고, 기본 데모 이미지가 없으면 중단돼요. 현재는 `.hdr` RGBE 이미지만 지원해요.

HDR 표시의 시스템 요구 사항과 설정 안내는 PsychHDR 도움말을 보라고 해요. 요구 사항이 충족되면 표준 Psychtoolbox 시각 자극 스크립트를 HDR 스크립트로 바꾸는 건 이 단순 데모가 보여 주듯 straightforward하다고 해요. 스크립트를 이렇게 바꾸라고 해요.

첫째, 가장 최소 설정으로 `PsychImaging('PrepareConfiguration'); PsychImaging('AddTask', 'General', 'EnableHDR'); win = PsychImaging('OpenWindow', screenid);` 순서를 `win = Screen('OpenWindow', screenid);` 대신 써서, HDR 가능 그래픽 카드에 연결된 HDR 가능 디스플레이 장치에 전체화면 온스크린 창을 열어요.

둘째, HDR 이미지 파일을 double() 정밀도 행렬로 불러올 때 imread(imfilename) 대신 HDRRead(imfilename)를 써요.

셋째, 선택 사항으로 Screen('MakeTexture', ...)의 선택 `floatprecision` 플래그를 1이나 2로 설정해 이미지 행렬에서 특정 정밀도의 부동소수점 정밀도 HDR 텍스처 생성을 강제해요. 기본으로 `floatprecision`은 단정밀도 float fp32 형식인 2로 선택되며, 이는 HDR 이미지 처리와 표시의 최대 정밀도예요.

HDR 표시 모드를 맞춤 설정하기 위해 PsychImaging('AddTask', 'General', 'EnableHDR')에 넘길 선택 파라미터는 PsychImaging 도움말의 EnableHDR 절을 보라고 해요. 전체화면 온스크린 HDR 디스플레이 창이 열려 PsychImaging('AddTask', 'General', 'EnableHDR')로 처음 설정된 뒤 실행 중에 HDR 디스플레이를 더 맞춤 설정할 보조 하위 함수는 PsychHDR 도움말을 보라고 해요.

파일 위치는 `Psychtoolbox/PsychDemos/SimpleHDRDemo.m`이에요.

[역주] 원문에 오타로 보이는 표기는 확인되지 않았어요.
