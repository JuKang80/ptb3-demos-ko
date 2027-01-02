# Eyelink('ImageTransfer') — 트래커 PC로 배경 이미지 전송

> 📘 원문 번역본: [Eyelink('ImageTransfer') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-ImageTransfer.md)

실험 자극 이미지를 EyeLink 트래커 컴퓨터로 전송해 오퍼레이터 화면의 시선 커서 배경(backdrop)으로 표시합니다.

## 자주 쓰는 예시

```matlab
imgMatrix = imread('stimulus.png');
status = Eyelink('ImageTransfer', imgMatrix, 0, 0, 0, 0, 0, 0, 0);   % 전체 이미지 기본 전송
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `imagePathOrImageMatrix` | 비압축 8bpc Microsoft BMP(RGB/RGBA) 파일 경로 또는 `uint8` 이미지 행렬(1채널 그레이스케일, 3채널 RGB, 4채널 RGBA) | 필수 |
| `xPosition`, `yPosition` | 입력 이미지에서 잘라낼 원본 영역 시작 x·y 좌표 | `0`, `0` |
| `width`, `height` | 트래커 화면에 표시할 출력 너비·높이(`0`=입력 이미지 전체 크기) | `0`, `0` |
| `trackerXPosition`, `trackerYPosition` | 트래커 컴퓨터 화면에서의 배치 시작 x·y 좌표 | `0`, `0` |
| `xferoptions` | 비트 OR 전송 옵션(`0`=픽셀 평균, `1`=어두운 선 유지, `2`=흰 선 유지·축소 조정, `4`=대비 최대화, `8`=디더링 끄기, `16`=그레이스케일 변환) | `0` |
| `status` *(반환)* | 이미지 전송 상태 코드 | — |

## 주의할 점

- `Screen('GetImage')`나 `imread()`로 만든 `uint8` 행렬을 직접 넘기는 방식이 비압축 BMP 파일 경로보다 유연합니다.
- 텍스트 자극이나 EyeLink I 환경에서는 `xferoptions`에 `16`(그레이스케일 변환)을 조합하면 가독성이 높아집니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-ImageTransfer](https://psychtoolbox.org/docs/Eyelink-ImageTransfer) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Command')](Eyelink-Command.md), [Eyelink_SimplePicture](Eyelink_SimplePicture.md)</sub>
