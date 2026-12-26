# BlurredVideoCaptureDemo — 라이브 비디오 이미지 필터 데모

- 원문: https://psychtoolbox.org/docs/BlurredVideoCaptureDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

`BlurredVideoCaptureDemo([filtertype=1][, kwidth=11][, deviceIndex=0])`

연결된 기본 카메라에서 캡처한 라이브 비디오 스트림에 2D 컨볼루션 커널을 적용하는 방법을 보여 줘요. 컨볼루션은 Matlab/Octave가 cpu에서 수행하지 않고 GPU에서 하드웨어 가속으로 실행돼 훨씬 빠를 수 있어요.

`filtertype`은 선택 인자예요. 0은 없음, 1은 가우시안 블러(기본값), 2는 Prewitt 연산자, 3은 Unsharp 연산자, 4는 Sobel 연산자, 5는 Log 연산자예요. 필터는 `fspecial()` 함수로 선택해 적절한 컨볼루션 커널로 변환해요. `fspecial()`을 쓰려면 Matlab 이미지 처리 툴박스나 그에 상응하는 Octave 패키지가 설치돼 있어야 할 수 있어요.

`kwidth`는 선택적인 컨볼루션 커널 너비(픽셀)이고 기본값은 11이에요. `deviceIndex`는 비디오 캡처 장치의 선택적 인덱스이고 기본값은 자동 선택된 기본 비디오 소스예요. 아무 키나 누르면 데모가 끝나요.

파일 위치는 `Psychtoolbox/PsychDemos/BlurredVideoCaptureDemo.m`이에요.

[역주] 원문의 소문자 "cpu", "toolobox"는 오타·표기로 보여요.
