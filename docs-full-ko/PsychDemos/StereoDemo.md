# StereoDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/StereoDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [StereoDemo — 레거시 스테레오 자극 제시 데모](../../docs/PsychDemos/StereoDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
StereoDemo(stereoMode)
```

OpenGL-Psychtoolbox를 사용하여 입체시(stereoscopic) 자극을 제시하는 방법을 보여 주는 데모입니다.

### 사용 중단됨(DEPRECATED)! 이 데모는 구형 레거시 스테레오 지원만 시연합니다!

최신 그래픽 카드를 사용 중이라면 대신 `ImagingStereoDemo.m`을 살펴보십시오. Psychtoolbox에서 스테레오 자극을 제시하는 훨씬 더 좋고 유연하며 견고한 방법을 보여 줍니다.

언제든 아무 키나 누르면 데모를 중단합니다.

### `stereoMode`는 사용할 스테레오 디스플레이 알고리즘 유형을 지정합니다:

- `0` == 모노 디스플레이(Mono display) — 스테레오를 전혀 사용하지 않습니다.
- `1` == 플립 프레임 스테레오(Flip frame stereo, 시간 교차 방식) — CrystalEyes 셔터 안경처럼 운영체제가 지원하는 셔터 안경(shutter glasses)이 필요합니다.
- `2` == 상/하 이미지 스테레오(Top/bottom image stereo, 왼쪽 눈 = 상단) — 특수 CrystalEyes 하드웨어에서도 사용됩니다.
- `3` == 동일하지만 왼쪽 눈 = 하단(lefteye=bottom)입니다.
- `4` == 자유 융합(Free fusion, `lefteye=left`, `righteye=right`) — `screenid`를 0으로 설정했을 때 MS-Windows 듀얼 디스플레이 환경에서 스테레오 출력을 위해 사용하는 모드입니다.
- `5` == 교차 융합(Cross fusion, `lefteye=right` ...)

### `6`–`9` == 컬러 필터 안경용 애너글리프(anaglyph) 스테레오의 여러 모드:

- `6` == 적-녹 (Red-Green)
- `7` == 녹-적 (Green-Red)
- `8` == 적-청 (Red-Blue)
- `9` == 청-적 (Blue-Red)
- `10` == 듀얼 윈도우 스테레오(Dual-Window stereo): 온스크린 윈도우를 두 개 열어 첫 번째 윈도우에는 왼쪽 눈 시야를, 두 번째 윈도우에는 오른쪽 눈 시야를 표시합니다. 모든 그리기 및 `Flip` 명령은 첫 번째 윈도우로 보내면 나머지는 PTB가 처리합니다. 이 모드는 주로 MacOS/X의 듀얼 디스플레이 스테레오에 유용합니다. 비교적 최신 그래픽 하드웨어에서만 작동하며, 지원되지 않는 하드웨어에서는 오류를 내고 중단됩니다.
- `11` == 모드 1(프레임 순차 방식)과 같지만, 그래픽 카드가 지원하는 네이티브 방식 대신 `Screen`의 내장 방식을 사용합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/StereoDemo.m`
