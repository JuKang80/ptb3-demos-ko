# Eyelink('ImageTransfer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-ImageTransfer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('ImageTransfer') — 트래커 PC로 배경 이미지 전송](../../docs/PsychHardware/Eyelink-ImageTransfer.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status] = Eyelink('ImageTransfer', imagePathOrImageMatrix [, xPosition=0][, yPosition=0][, width=0][, height=0][, trackerXPosition=0][, trackerYPosition=0][, xferoptions=0]);
```

시선 커서(gaze cursor)의 배경(backdrop)으로 사용할 8 bpc 이미지를 트래커 컴퓨터로 전송합니다.

`imagePathOrImageMatrix`에는 3개(RGB) 또는 4개(RGBA) 색상 채널을 가진 비압축 8 bpc Microsoft BMP 비트맵 이미지 파일의 파일 이름을 지정할 수 있습니다. 또한 1레이어 흑백(grayscale) 이미지, 3레이어 RGB 컬러 이미지, 또는 알파 채널을 포함한 4레이어 RGBA 컬러 이미지 형식의 `uint8()` 이미지 행렬도 전달할 수 있습니다. 이 행렬은 Octave/MATLAB에서 `Screen('GetImage')` 같은 Psychtoolbox 함수로 생성하거나, `imread()` 함수를 통해 지원되는 이미지 파일 형식을 불러와 만들 수 있습니다. 이 방식은 BMP 파일만 사용하는 것보다 훨씬 높은 유연성을 제공합니다.

`width`와 `height`는 트래커 컴퓨터에 표시할 출력 이미지 크기를 정의합니다. 0으로 설정하면 입력 이미지의 전체 높이와 너비가 사용됩니다. 그렇지 않은 경우 `xPosition`과 `yPosition`으로 트래커 컴퓨터에 표시할 입력 이미지 내의 원본 영역(source region)을 지정하고, `trackerXPosition`과 `trackerYPosition`으로 해당 부분 이미지가 트래커 컴퓨터 디스플레이에 표시될 시작 위치를 지정할 수 있습니다.

`xferoptions`는 다음 상수들의 비트 OR(bitwise OR)로 설정하는 전송 옵션으로, 트래커 컴퓨터의 작업자(operator) 디스플레이에 표시되기 전에 이미지를 어떻게 처리할지 결정합니다.

- `0`: 결합된 픽셀을 평균냄 (기본값)
- `1`: 가장 어두운 픽셀을 선택하고 가는 어두운 선을 유지함
- `2`: 가장 어두운 픽셀을 선택하고 가는 흰색 선을 유지하며, 트래커 디스플레이에 맞게 이미지 크기를 축소하는 방식을 제어함
- `4`: 가장 선명한 이미지를 위해 대비(contrast)를 최대화함
- `8`: 이미지 디더링(dithering)을 비활성화함
- `16`: 이미지를 흑백(grayscale)으로 변환함 (흑백은 EyeLink-I, 텍스트 등에 가장 적합함)
