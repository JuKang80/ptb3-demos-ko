# ImagingStereoDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ImagingStereoDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ImagingStereoDemo — 이미징 파이프라인 입체 자극 데모](../../docs/PsychDemos/ImagingStereoDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ImagingStereoDemo([stereoMode=8][, usedatapixx = 0][, writeMovie = 0][, reduceCrossTalkGain = 0])
```

Psychtoolbox 이미징 파이프라인(imaging pipeline)이 활성화된 상태에서 OpenGL-Psychtoolbox를 사용하여 입체(stereoscopic) 자극을 제시하는 방법을 보여 주는 데모입니다. 이미징 파이프라인을 사용하면 더 유연하고 고품질의 스테레오 디스플레이 모드를 활용할 수 있지만, 최소한 프레임버퍼 객체(framebuffer objects)와 Shadermodel 2.0을 지원하는 그래픽 하드웨어가 필요합니다. 어느 정도 최신인 그래픽 카드라면 모두 OpenGL 2.0의 일부로 해당 기능을 제공합니다. 권장 그래픽 하드웨어에 대한 내용은 Psychtoolbox Wiki를 참조하십시오. 이 데모는 또한 저사양 하드웨어에서 연산 시간을 절약하기 위해 디스플레이의 특정 하위 영역(subregion)으로만 이미지 처리를 제한하도록 파이프라인을 구성하는 방법도 보여 줍니다.

`ESC` 키를 누르면 데모를 중단하고, `SPACE` 키를 누르면 특정 알고리즘의 모드를 전환합니다.

### 선택 매개변수 (Optional parameters)

### `stereoMode`: 사용할 스테레오 디스플레이 알고리즘의 유형을 지정합니다

- `0`: 단안(Mono) 디스플레이 — 스테레오를 전혀 사용하지 않습니다.
- `1`: 플립 프레임 스테레오(Flip frame stereo, 시간 교차 방식) — 운영체제가 지원하는 셔터 안경(예: CrystalEyes-Shutterglasses)이 필요합니다. Psychtoolbox가 디스플레이 하단에 파란색 동기화 선(blue sync lines)을 자동으로 생성합니다.
- `2`: 좌안=상단(lefteye=top)인 상하(Top/bottom) 이미지 스테레오 — 특수 CrystalEyes 하드웨어에서도 사용합니다. 또한 ViewPixx Inc.의 DataPixx 장치에서 셔터 안경을 이용한 프레임 순차 스테레오(frame-sequential stereo)나 기타 여러 제품에서도 사용됩니다.
- `3`: 모드 2와 동일하지만 좌안=하단(lefteye=bottom)입니다.
- `4`: 자유 융합(Free fusion, 좌안=왼쪽, 우안=오른쪽) — 윈도우의 왼쪽 절반에 좌안 영상, 오른쪽 절반에 우안 영상을 표시합니다. 듀얼 디스플레이 구성(양안 비디오 고글, 하플로스코프, 편광 스테레오 구성 등)에 사용합니다.
- `5`: 교차 융합(Cross fusion, 좌안=오른쪽 …) — 모드 4와 동일하지만 좌우 영상이 서로 바뀝니다.

### `6-9`: 색상 필터 안경용 애너글리프(anaglyph) 스테레오의 여러 모드

- `6`: 빨강-초록(Red-Green)
- `7`: 초록-빨강(Green-Red)
- `8`: 빨강-파랑(Red-Blue)
- `9`: 파랑-빨강(Blue-Red)

다른 조합의 필터 안경(예: 빨강-마젠타)을 가지고 있다면 위 모드 중 하나를 선택한 뒤 `SetAnaglyphStereoParameters()` 명령으로 색상 이득(color gain) 설정을 변경하여 다른 애너글리프 색상 조합을 구현할 수 있습니다.

- `10`: 모드 4와 유사하지만 듀얼헤드(dualhead) 디스플레이 구성의 Mac OS/X에서 사용합니다.
- `11`: 모드 1(프레임 순차 방식)과 유사하지만 그래픽 카드가 지원하는 네이티브 방식 대신 `Screen`의 내장 방식을 사용합니다.
- `100`: 인터리브드 라인 스테레오(Interleaved line stereo) — 좌안 이미지는 짝수 주사선(scanlines)에, 우안 이미지는 홀수 주사선에 표시됩니다.
- `101`: 인터리브드 컬럼 스테레오(Interleaved column stereo) — 좌안 이미지는 짝수 열(columns)에, 우안 이미지는 홀수 열에 표시됩니다. 일반적으로 렌티큘러 시트(lenticular sheet)나 패럴랙스 배리어(parallax barrier) 디스플레이 같은 무안경 입체(auto-stereoscopic) 디스플레이에 사용됩니다.
- `102`: `PsychImaging('AddTask', 'General', 'SideBySideCompressedStereo');` — HDMI 스테레오 디스플레이 장치에서 널리 쓰이는 좌우 압축 스테레오(side-by-side compressed stereo)입니다.
- `103`: VR HMD에서 스테레오 디스플레이를 표시하도록 설정합니다.

- `usedatapixx`: 0이 아닌 값으로 지정하면 연결된 VPixx DataPixx 장치를 스테레오 디스플레이용으로 설정합니다.
- `writeMovie`: 0이 아닌 값으로 지정하면 이 데모의 전체 실행 장면을 녹화한 동영상 파일 `'MyTestMovie.mov'`를 현재 작업 디렉터리에 기록합니다. `1`로 설정하면 비디오만 기록하고, `2`로 설정하면 1초 길이의 비프음이 10회 연속으로 이어지는 오디오 트랙도 함께 기록합니다.
- `reduceCrossTalkGain`: 0보다 큰 값으로 지정하면 배경을 50% 회색으로 만들고 크로스토크 감소 셰이더(crosstalk reduction shader)를 시연합니다.

작성자(Authors):

- Finnegan Calabro (`fcalabro@bu.edu`)
- Mario Kleiner (`mario.kleiner.de at gmail.com`)

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ImagingStereoDemo.m`
