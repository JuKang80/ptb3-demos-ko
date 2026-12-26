# DeinterlacerTest — GLSL 디인터레이스 셰이더 테스트

- 원문: https://psychtoolbox.org/docs/DeinterlacerTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
DeinterlacerTest([sf][,imgname][,method])
```

PTB 텍스처로 주어져 `Screen('MakeTexture')`로 그리는 비디오 이미지의 즉석 디인터레이싱용 Psychtoolbox 내장 GLSL 실시간 디인터레이스 셰이더(OpenGL GLSL 프래그먼트 셰이더)를 테스트하고 시연해요.

`imgname`은 선택 사항이에요. 주면 그 이름의 이미지 파일을 테스트 입력으로 불러오고, 아니면 Matlab에서 합성 테스트 패턴을 만들어요. `sf`는 이미지 크기를 키우는 선택 배율이에요.

`method`는 디인터레이스 방법을 골라요. 0은 없음, 1은 줄 교체, 2는 줄 평균이에요. 연산의 정확한 정의는 `Psychtoolbox/PsychOpenGL/PsychGLSLShaders` 아래 셰이더 소스를 보라고 원문이 적어요.

입력 이미지 파일을 주지 않았을 때 보여야 하는 모습은 이래요. 먼저 빨강·초록 그라데이션이 번갈아 나오는 이미지가 보이는데, 짝수 행에는 빨강만, 홀수 행에는 초록만 있는 인터레이스 테스트 패턴이에요. 키를 누르면, 키를 누르고 뗄 때마다 전체 빨강 이미지(두께가 두 배인 빨강 그라데이션만)와 전체 초록 이미지가 번갈아 나와야 해요. 인터레이스 이미지의 짝수·홀수 반필드를 번갈아 디인터레이스한 거예요. ESCape 키를 두 번 눌러 데모를 끝내요.

다른 것이 보이거나 검은 화면만 보이거나 오류로 중단되면, 하드웨어가 디인터레이스 셰이더를 실행할 수 없을 가능성이 크다고 원문이 적어요.

원본 파일은 `Psychtoolbox/PsychTests/DeinterlacerTest.m`이에요.

[역주] 원문은 "deinterlaceshader", "Fragmentshader", "imagefile", "scalefactor", "ESCape"로 적어요. 띄어쓰기와 대소문자 표기 차이예요.
