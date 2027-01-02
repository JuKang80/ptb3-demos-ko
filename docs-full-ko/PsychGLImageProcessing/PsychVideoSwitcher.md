# PsychVideoSwitcher — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychVideoSwitcher
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychVideoSwitcher — VideoSwitcher 최대 16비트 휘도 감쇠기 제어](../../docs/PsychGLImageProcessing/PsychVideoSwitcher.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
PsychVideoSwitcher(command [,arg1, arg2, .....]);
```

최대 16비트 휘도 해상도의 고정밀 휘도 출력을 제공하는 Xiangrui Li 등의 "VideoSwitcher" 비디오 감쇠기(video attenuator) 장치에 대한 Psychtoolbox 지원 함수입니다.

이 루틴에는 흑백(monochrome) 및 컬러 표시 모드 간 전환과 이미지 포맷팅용 참조 MATLAB 루틴 수행을 위해 Xiangru Li가 기여한 코드가 포함되어 있습니다.

옵션: `command`는 하위 명령을 지정하는 명령 문자열입니다. 다음 옵션과 함께 아래의 하위 명령들이 지원됩니다.

### 공개 함수 (Public functions)

```matlab
PsychVideoSwitcher('SwitchMode', screenIdx, enableLuminanceMode [, VideoSwitcherIsABox])
```

- 고정밀 휘도 모드와 표준 RGB 트루컬러 표시 모드 사이를 프로그래밍 방식으로 전환합니다. `screenIdx`는 전환할 디스플레이 스크린의 스크린 인덱스입니다.

  `enableLuminanceMode`는 카드형 VideoSwitcher에서만 의미가 있으며, RGB 모드로 전환하려면 `0`, 고정밀 휘도 모드로 전환하려면 `1`로 설정해야 합니다. 박스형 버전의 경우 `SwitchMode` 하위 함수는 세 번째 입력을 무시하고 박스 위의 전환 버튼을 누르는 것과 동일하게 두 표시 모드 사이를 토글(toggle)하기만 합니다.

  `VideoSwitcherIsABox`는 선택적 인자입니다. `1`로 설정하면 외장(박스형) 장치용 전환 절차를 수행하고, `0`으로 설정하면 내장(PCI 카드형) 장치용 절차를 수행합니다. 이 인자를 생략하면 `mypath = PsychtoolboxConfigDir('VideoSwitcher');` 경로에 저장된 구성 파일에서 적절한 기본 장치 유형을 읽어옵니다.

  해당 `mypath` 디렉터리에 `'VideoSwitcherIsABox'`라는 이름의 파일을 만들면 스위처를 외장 박스로 간주합니다. `'VideoSwitcherIsACard'`라는 이름의 파일을 만들면 PCI 카드 기반 장치로 간주합니다. 두 파일 모두 존재하지 않으면 박스로 간주합니다.

  박스형과 카드형의 전환 방식이 서로 다르므로 코드가 스위처의 유형을 정확히 아는 것이 중요합니다.

```matlab
PsychVideoSwitcher('SetTrigger', win, triggerLine [, count=infinite]);
```

- 온스크린 창 `win`의 디스플레이에 연결된 VideoSwitcher의 트리거 라인과 옵션을 설정합니다.

  `triggerLine`은 VideoSwitcher의 트리거 회로를 작동시키기 위해 최종 이미지의 녹색(green) 채널에 그려질 트리거 라인의 수직(y) 위치를 정의합니다. 음수 값이나 빈 배열 `[]`로 설정하면 트리거가 비활성화됩니다(기본값).

  `count` (선택): 트리거 라인을 그릴 화면 갱신 주기(`Screen('Flip')` 호출 횟수)의 수입니다. 생략하면 비활성화될 때까지 매 갱신마다 라인이 그려집니다. 특정 값을 지정하면 `count`회 갱신 동안만 그려진 뒤 비활성화됩니다.

  트리거 메커니즘은 VideoSwitcher가 고정밀 휘도 표시 모드로 설정된 경우에만 동작합니다. 디스플레이가 트리거 라인을 그릴 때 100마이크로초 길이의 TTL 펄스를 출력합니다. 비디오 리프레시당 하나의 TTL 트리거 펄스만 가능합니다.

```matlab
PsychVideoSwitcher('SetBackgroundLuminanceHint', win, luminance);
```

- 드라이버에 온스크린 창 `win`의 배경 픽셀 `luminance` 값을 알려줍니다. 드라이버는 이 힌트를 사용해 배경 픽셀의 변환을 최적화합니다. 자극이 디스플레이 영역의 일부만 차지하고 나머지 영역이 균일한 휘도의 배경인 경우 상당히 큰 속도 향상을 얻을 수 있습니다. 이 기능은 단순 드라이버가 아니라 캘리브레이션 LUT를 사용하는 드라이버를 쓸 때만 동작합니다.

```matlab
RGBImage = PsychVideoSwitcher('MapLuminanceToRGB', lum, ratio [, trigger]);
```

- 휘도 이미지를 `RGBImage`로 변환합니다. 이미징 파이프라인을 지원하지 않는 그래픽 하드웨어를 위한 순수 MATLAB 기반 구현입니다.

  - 입력(Inputs):
    - `lum`: `0`에서 `1` 사이의 값을 갖는 `(M x N)` 휘도 행렬
    - `ratio`: VideoSwitcher의 청색 대 적색 비율(blue to red ratio)
    - `trigger`: 0이 아닐 때 현재 프레임에서 트리거를 전송
      - `trigger = 1` 또는 `'top'`: 이미지의 첫 번째 줄
      - `trigger = 2` 또는 `'auto'`: 0이 아닌 이미지가 나타나는 첫 번째 줄
      - `trigger = 3` 또는 `'middle'`: 이미지의 가운데 줄
    - `ratio`를 생략하는 경우 이 코드 안에 직접 지정해야 합니다.
  - 출력(Output): `0`에서 `255` 사이의 값을 갖는 `(M x N x 3)` RGB 이미지 행렬

```matlab
RGBImage = PsychVideoSwitcher('MapLuminanceToRGBCalibrated', lum, ratio, lut [, trigger])
```

- 휘도 이미지를 `RGBImage`로 변환합니다. 이미징 파이프라인을 지원하지 않는 그래픽 하드웨어를 위한 순수 MATLAB 기반 구현입니다.

  - 입력(Inputs):
    - `lum`: `0`에서 `1` 사이의 값을 갖는 `(M x N)` 휘도 행렬
    - `ratio`: VideoSwitcher의 청색 대 적색 비율(blue to red ratio)
    - `lut`: 아래에 설명된 257개 슬롯의 캘리브레이션된 휘도 테이블
    - `trigger`: 0이 아닐 때 현재 프레임에서 트리거를 전송
      - `trigger = 1` 또는 `'top'`: 이미지의 첫 번째 줄
      - `trigger = 2` 또는 `'auto'`: 0이 아닌 이미지가 나타나는 첫 번째 줄
      - `trigger = 3` 또는 `'middle'`: 이미지의 가운데 줄
    - `ratio`를 생략하는 경우 이 코드 안에 직접 지정해야 합니다.
  - 출력(Output): `0`에서 `255` 사이의 값을 갖는 `(M x N x 3)` RGB 이미지 행렬

  참고: `lum` 행렬이 크면 실행 속도가 느립니다. 200×200 크기에서 1초가 걸릴 수 있습니다.

  이 함수는 `calibratedlum.mat`에 저장된 캘리브레이션 휘도 테이블을 사용합니다. 자세한 내용은 논문 `http://lobes.usc.edu/Journals/JNM03.pdf`를 참고합니다.

### 테이블을 얻는 단계 (The steps to get the table)

1. VideoSwitcher를 회색조(grayscale) 모드로 전환합니다.
2. 화면 휘도를 정확하게 측정할 장비를 준비합니다(광도계(photometer) 또는 데이터 수집 시스템을 사용할 수 있습니다).
3. `b`가 `0:255`이고 `btrr`이 스위처의 청색 대 적색 비율일 때, RGB `[0 0 b]` 및 `[btrr 0 255]`에서 257개의 휘도 수준을 측정합니다.
4. 측정한 257개의 휘도를 변수 `callum`에 저장하고 다음과 같이 정규화합니다: `callum = callum / callum(257);`
5. 이를 구성 파일에 저장합니다. 캘리브레이션 테이블을 어디에 어떻게 저장할지는 아래 `'GetDefaultConfig'` 하위 함수의 도움말을 참고합니다.

```matlab
[btrr, lut] = PsychVideoSwitcher('GetDefaultConfig', win);
```

- 구성 파일에서 기본 `btrr` 매개변수와 `lut` 룩업 테이블을 가져와 반환합니다. 위의 MATLAB 변환 함수들에 사용할 스위처 매개변수를 얻기 위해 사용자가 직접 호출할 수 있습니다. 또한 VideoSwitcher를 출력 장치로 선택하면서 `btrr` 및/또는 `lut`에 대한 명시적 설정을 제공하지 않은 경우 이미징 파이프라인(`PsychImaging()` 명령)이 이를 자동으로 사용합니다.

  VideoSwitcher용 구성 파일은 `mypath = PsychtoolboxConfigDir('VideoSwitcher');`를 입력했을 때 얻는 경로의 폴더에 저장해야 합니다.

  특정 디스플레이 스크린 `screenid`(`Screen('Screens')`의 번호 체계와 동일) 전용 구성 파일을 저장할 수 있으며, 파일 이름은 `X`를 스크린 번호로 하여 `SettingsforScreen_X.mat`(예: `SettingsforScreen_0.mat`)로 지정합니다. 이를 통해 디스플레이 장치별 설정을 저장할 수 있습니다. 디스플레이에 특정되지 않은 설정이라면 `GlobalSettings.mat`라는 "전역(global)" 구성 파일에 저장할 수도 있습니다. 저장된 `.mat` 파일에는 최대 두 개의 변수가 포함되어야 합니다:

  - 변수 `btrr`: 사용 중인 스위처 및 디스플레이 구성에 대해 측정/캘리브레이션한 BTRR(Blue-To-Red-Ratio)을 저장합니다. 이 변수는 필수입니다.
  - 선택적 변수 `lut`: 바로 위 하위 함수(`'MapLuminanceToRGBCalibrated'`) 도움말에 설명된 257개 요소의 double 벡터 형태 휘도 캘리브레이션 데이터입니다.

  이러한 파일은 예를 들어 다음과 같이 입력해 생성할 수 있습니다:

  ```matlab
  btrr = 128;
  lut = ... % 캘리브레이션으로 생성한 룩업 테이블 벡터
  save 'GlobalSettings.mat' btrr lut
  ```

Psychtoolbox용 내부 도우미 함수 — 일반 사용자 코드에서 호출하면 안 됩니다!

```matlab
luttexid = PsychVideoSwitcher('GetLUTTexture', win, lut, btrr, shader);
```

- 청색 대 휘도(blue-to-luminance) 캘리브레이션 룩업 테이블 `lut`을 이미징 파이프라인용 룩업 테이블 텍스처로 변환하고 설정한 뒤, 그 텍스처 핸들 `luttexid`를 반환합니다. `btrr`은 필수 BTRR 값이고, `shader`는 사용되는 출력 포맷팅 셰이더의 GLSL 셰이더 핸들입니다.

```matlab
PsychVideoSwitcher(win);
```

- `win`이 숫자형 온스크린 창 핸들인 경우, 온스크린 창 `win`에 대한 녹색 채널 트리거 기능을 구현하기 위한 모든 연산을 수행합니다. 이 루틴은 트리거 생성을 위해 녹색 채널에 적절한 트리거 픽셀 값을 그리는 작업을 MOGL `glXXX()` 함수를 사용해 구현합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/PsychVideoSwitcher.m`
