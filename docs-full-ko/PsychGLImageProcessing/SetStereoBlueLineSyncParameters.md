# SetStereoBlueLineSyncParameters — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SetStereoBlueLineSyncParameters
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SetStereoBlueLineSyncParameters — 프레임 순차 스테레오 셔터 안경 동기화 선 설정](../../docs/PsychGLImageProcessing/SetStereoBlueLineSyncParameters.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

셔터 안경(스테레오 고글)용 프레임 순차(frame-sequential) 스테레오 블루 라인 동기화 선(blue line sync lines)을 그리는 매개변수를 변경합니다.

```matlab
SetStereoBlueLineSyncParameters(win [, vPos=max][, hFraction=0.25][, lineColor=[1,1,1]])
```

프레임 순차 스테레오 모드의 온스크린 창에서 `win = Screen('OpenWindow', ...);` 호출 이후에 이 함수를 호출하면 CrystalEyes 안경 같은 스테레오 고글이나 셔터 안경에 필요한 스테레오 동기화 선의 그리기 매개변수를 변경할 수 있습니다. 자동 동기화 선이 아직 활성화되어 있지 않다면 활성화합니다. 동기화 선은 구형 OSX의 스테레오 모드 1, 모든 시스템의 스테레오 모드 11, 그리고 특정 GPU나 OS가 스테레오 모드 1을 지원하지 않아 스테레오 모드 1에서 11로 자동 폴백(fallback)이 발생하는 경우(예: OSX 10.11 이후의 모든 OSX 시스템)에 자동으로 활성화됩니다.

온스크린 창 핸들 `win`을 제외한 모든 매개변수는 선택적이며 합리적인 내장 기본값을 가집니다:

- `'vPos'`: 동기화 선의 수직 위치입니다. 기본값은 `windowheight - 1`입니다. 다양한 결함 있는 그래픽 드라이버에 대한 우회책으로, 2017년 10월 이후 Psychtoolbox는 `vPos` 위치의 단일 선 대신 `vPos`부터 `vPos + 2`까지 3개 스캔라인(scanline) 높이의 동기화 선을 그립니다. 이를 통해 버그가 있는 그래픽 드라이버의 미세한 위치 오배치에도 블루 라인 동기화가 더 안정적으로 동작하도록 합니다.
- `'hFraction'`: 좌안 뷰용 동기화 선은 왼쪽 경계에서 시작하여 `hFraction * windowWidth` 길이로 그려집니다. 우안 동기화 선은 `(1 - hFraction) * windowWidth` 길이로 그려집니다. 기본값 `0.25`는 최소한 CrystalEyes 고글에서는 정상적으로 동작합니다.
- `'lineColor'`: 선을 그릴 색상 채널의 강도로, `0`에서 `1` 사이의 범위를 가집니다. 기본값은 `[1, 1, 1]`(빨강, 초록, 파랑 최대 -> 흰색 동기화 선)입니다. `[0, 0, 1]`(빨강 끔, 초록 끔, 파랑 최대)으로 설정하면 고전적인 파란색 동기화 선이 그려집니다. 그러나 일부 CrystalEyes 스테레오 활성화 장치(stereoenabler)가 이 방식의 신호를 감지하는 데 문제를 겪었기 때문에 기본값을 전체 흰색(all-white)으로 설정했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/SetStereoBlueLineSyncParameters.m`
