# Eyelink('ImageTransfer') — 트래커 PC로 배경 이미지 전송

- 원문: https://psychtoolbox.org/docs/Eyelink-ImageTransfer
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부, status 반환값 의미 미확인)

```matlab
[status] = Eyelink('ImageTransfer', imagePathOrImageMatrix [, xPosition=0][, yPosition=0][, width=0][, height=0][, trackerXPosition=0][, trackerYPosition=0][, xferoptions=0]);
```

채널당 8비트(8 bpc) 이미지를 트래커 컴퓨터로 보내 시선 커서의 배경(backdrop)으로 쓰게 해요. status 반환값의 의미는 원문에 적혀 있지 않아 미확인이에요.

`imagePathOrImageMatrix`에는 압축되지 않은 8 bpc Microsoft BMP 비트맵 파일(3채널 RGB 또는 4채널 RGBA)의 파일명을 줄 수도 있고, uint8 이미지 행렬을 줄 수도 있어요. 행렬은 1레이어 그레이스케일, 3레이어 RGB 컬러, 알파 채널이 있는 4레이어 RGBA 중 하나예요. 행렬은 Octave/MATLAB에서 만들거나 Screen('GetImage') 같은 Psychtoolbox 함수로 얻거나, 지원되는 이미지 파일을 imread()로 불러 만들 수 있어요. BMP 파일보다 훨씬 유연해요.

`width`와 `height`는 트래커 컴퓨터에 표시할 출력 이미지 크기를 정해요. 0으로 두면 입력 이미지의 전체 너비와 높이를 써요. `xPosition`과 `yPosition`으로는 입력 이미지에서 트래커 컴퓨터에 표시할 원본 영역을 정하고, `trackerXPosition`과 `trackerYPosition`으로는 그 부분 이미지가 트래커 컴퓨터 화면에서 시작할 위치를 정해요.

`xferoptions`는 아래 상수들을 비트 OR로 조합한 전송 옵션이에요. 트래커 컴퓨터의 오퍼레이터 화면에 표시하기 전에 이미지를 어떻게 처리할지를 정해요.

- 0: 합쳐지는 픽셀들을 평균내기 — 기본값
- 1: 가장 어두운 값을 골라 얇은 어두운 선 유지하기
- 2: 가장 어두운 값을 골라 얇은 흰 선 유지하기, 그리고 트래커 화면에 맞게 이미지 크기를 줄이는 방식 조절하기
- 4: 가장 선명한 이미지를 위해 대비 최대화하기
- 8: 이미지 디더링 끄기
- 16: 이미지를 그레이스케일로 변환하기 (그레이스케일은 EyeLink-I, 텍스트 등에 가장 잘 맞아요)
