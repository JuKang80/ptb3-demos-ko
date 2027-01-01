# BitsPlusPlus — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusPlus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusPlus — CRS Bits++/Bits# 14비트 고정밀 출력 인터페이스](../../docs/PsychGLImageProcessing/BitsPlusPlus.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
BitsPlusPlus(cmd [, arg1][, arg2, ...])
```

14비트 비디오 컨버터를 통해 아날로그 디스플레이에 고정밀 자극을 출력하기 위한 Cambridge Research Systems Bits++ 및 Bits# 박스용 Psychtoolbox 인터페이스입니다.

이 함수는 CRS의 Bits++ / Bits# 박스를 설정하고 연동하는 데 사용합니다. 저수준 GLSL Psychtoolbox 함수를 감싸는 MATLAB 래퍼(wrapper)입니다. 이 함수는 Psychtoolbox 이미징 파이프라인과 14비트를 초과하는 정밀도의 프레임버퍼(즉, 16 bpc 고정소수점 프레임버퍼 또는 부동소수점 프레임버퍼)를 지원하는 그래픽 하드웨어에 의존합니다. 필요한 기능을 갖춘 그래픽 카드 목록은 Psychtoolbox Wiki에서 확인할 수 있습니다.

이 함수는 기존 MATLAB 기반 Bits++ Toolbox를 대체합니다. 기존 툴박스는 본질적으로 모든 그래픽 카드에서 동일한 기능을 제공하지만 사용하기 더 어렵고 훨씬 느리며 PTB에 완전히 통합되어 있지 않아, 구형 Bits++ 툴박스를 사용할 때는 PTB의 고급 그리기 및 이미지 처리 함수를 온전히 활용할 수 없습니다.

고급 Bits# 명령과 USB 연결을 통해 Bits#와 통신하고 편리하게 제어하는 방법은 아래 Bits# 도움말 섹션을 참고합니다.

`cmd`는 `BitsPlusPlus`가 실행할 명령입니다. `cmd`에는 다음 중 하나를 지정할 수 있습니다:

Bits++ 모드로 실행 중일 때 선형 항등 매핑(linear identity mapping) CLUT를 Bits++에 로드합니다:

```matlab
BitsPlusPlus('LoadIdentityClut', window);
```

항등 CLUT로의 갱신을 예약합니다. 다음에 `Screen('Flip', window);`를 호출할 때 실제로 항등 CLUT가 Bits++에 업로드됩니다.

```matlab
BitsPlusPlus('UseFE1StereoGoggles', window, enable [, shutterState=0]);
```

`enable`이 `1`이면 Bits 디스플레이 장치에 연결된 CRS FE1 스테레오 고글 사용을 활성화합니다. `enable`이 `0`이면 고글 사용을 다시 비활성화하고, 양쪽 셔터가 모두 열린 상태(`shutterState = 0`) 또는 모두 닫힌 상태(`shutterState = 1`)의 대기 상태(resting state)로 전환합니다.

### 다음 Screen('Flip') 실행을 위한 Bits++ DIO 명령 예약 (Schedule a Bits++ DIO command for execution on next Screen('Flip'))

```matlab
BitsPlusPlus('DIOCommand', window, repetitions, mask, data, command [, xpos, ypos]);
```

Bits++ DIO 명령(`mask`, `data`, `command`)을 실행하기 위해 위치 `(xpos, ypos)`에 적절한 T-Lock 제어 코드를 그립니다.

여러 코드를 한 번에 지정할 수 있습니다. `mask`, `data`, `command`, `xpos`, `ypos`가 `num`개의 행을 가진 행렬 또는 벡터이면, `num`개의 각 행이 하나의 T-Lock 코드를 정의합니다. `mask`, `command`, `xpos`, `ypos`가 스칼라이고 `data`가 1행 벡터이면 해당 T-Lock 라인 하나만 그려집니다.

각 DIO 명령의 인자 조건은 다음과 같습니다:
- `mask`는 8비트 정수 값이어야 합니다.
- `command`는 8비트 정수 값이어야 합니다.
- `data`는 248개 원소로 구성된 바이트(byte) 행 벡터여야 합니다.

각 값의 의미에 대한 설명은 Bits++ 매뉴얼을 참고합니다.

`xpos`와 `ypos`는 선택 사항입니다. 기본적으로 T-Lock 코드는 출력 이미지의 3번째 픽셀 행에 그려지므로, CLUT 갱신용 T-Lock 코드와 충돌하지 않습니다.

DIO 명령은 다음 `Flip` 명령 실행 시 효력이 발생합니다. T-Lock 코드는 연속된 `repetitions`회의 `Screen('Flip')` 호출 동안 그려집니다. `repetitions`를 `-1`로 설정하면 `BitsPlusPlus('DIOCommandReset', window);`를 호출해 중지할 때까지 코드가 계속 그려집니다.

### DIO T-Lock 코드 블리팅 비활성화 (Disable use of the DIO T-Lock code blitting)

```matlab
BitsPlusPlus('DIOCommandReset', window);
```

T-Lock 명령 코드의 블리팅(blitting)을 즉시 중단합니다. 다시 사용하려면 `BitsPlusPlus('DIOCommand', ...);`를 통해 코드를 새로 지정해야 합니다.

### 연결된 CRS 장치 1대 또는 2대 처리 관리 (Manage treatment of one or two connected CRS devices)

```matlab
BitsPlusPlus('SetDualDevices', mode);
```

`mode`를 기본값인 `0`으로 설정하면 CRS 장치가 1대 연결되어 있다고 가정합니다.

`mode`를 `1`로 설정하면 듀얼 디스플레이 스테레오/양안 자극 제시를 위해 CRS 장치 2대(예: Display++ 또는 Bits# 장치 2대)가 연결되어 있다고 가정하고 이에 맞게 동작을 조정합니다. 스테레오 모드 `4`, `5`, `10`에서 Bits++ 및 Mono++ 디스플레이 모드일 때 연결된 두 디스플레이 장치 모두에 동일한 CLUT를 적용합니다.

`Screen('OpenWindow', ...)`와 마찬가지로 Bits++ 디스플레이에 전체 화면 창을 열고 모든 초기화를 수행합니다:

아래 명령들은 모든 적절한 매개변수로 `Screen('OpenWindow')`를 실행한 뒤 Bits++ 초기화 루틴을 이어서 수행합니다. 이들은 `Screen('OpenWindow')`를 완전히 대체할 수 있는 드롭인(drop-in) 함수로, `Screen()`과 정확히 동일한 인자를 받고 반환하며 필요할 경우 모든 매개변수를 Bits++의 제약 조건에 맞게 조정합니다.

### Bits++ 모드 활성화 (Activate Bits++ mode)

```matlab
[win, winRect] = BitsPlusPlus('OpenWindowBits++', screenid, ...);
```

표준 채널당 8비트 프레임버퍼를 사용해 Bits++ 화면 `screenid`에 온스크린 창을 엽니다. Bits++의 T-Lock 시스템이 정상 작동하고 자극 이미지에 삽입된 명령을 Bits++가 인식할 수 있도록 그래픽 하드웨어의 감마 테이블에 항등 감마 테이블(identity gamma table)을 로드합니다. Psychtoolbox는 디스플레이 화면의 맨 위 행에 T-Lock 제어 라인을 자동으로 삽입하며, 이 라인에는 Bits++ 디스플레이 모드에서 사용할 256개 항목, 채널당 14비트 CLUT가 인코딩됩니다. 표준 PTB 명령인 `Screen('LoadNormalizedGammaTable', win, newclut, 2);`를 사용해 언제든지 Bits++ CLUT를 변경할 수 있습니다. `newclut`는 다음 `Screen('Flip')` 호출 시 Bits++에 업로드되어 자극 갱신과 동기화된 CLUT 갱신을 가능하게 합니다. `newclut`는 값이 `0.0`~`1.0` 범위인 256행×3열 행렬이어야 하며, `0.0`은 CLUT 색상 값 `0`에, `1.0`은 Bits++ 최대 출력 색상 값 `16383`에 매핑됩니다.

이 모드는 모든 OpenGL 그래픽 하드웨어에서 동작합니다.

### Mono++ 모드 활성화 (Activate Mono++ mode)

```matlab
[win, winRect] = BitsPlusPlus('OpenWindowMono++', screenid, ...);
```

순수 휘도(회색조, grayscale) 이미지를 표시하기 위해 Bits++ 화면 `screenid`에 온스크린 창을 엽니다. 프레임버퍼는 기본적으로 32비트 부동소수점 정밀도 해상도를 가집니다. 즉, 픽셀 휘도 값은 `0.0`과 `1.0` 사이의 부동소수점 숫자로 지정해야 합니다. `0.0`은 검은색(Bits++ 장치의 출력 강도 `0`)에 매핑되고, `1.0`은 흰색(Bits++ 장치의 최대 출력 강도 `16383`)에 매핑됩니다. `0.0`과 `1.0` 사이의 강도 범위는 Psychtoolbox 내부에서 23비트 해상도(즉, 800만 단계 이상의 휘도)로 표현 및 처리됩니다. Bits++는 표시 시 이 범위를 14비트, 즉 16,384단계의 휘도로 분해할 수 있습니다. 이 모드는 어떠한 감마 테이블이나 CLUT 테이블과도 호환되지 않습니다. 이 모드가 활성화된 동안 그래픽 하드웨어의 감마 테이블과 Bits++ 내부 CLUT는 모두 항등 매핑(identity mapping)으로 설정됩니다. 그래픽 하드웨어 요구 사항과 Bits++ 사용에 관한 기타 유용한 팁은 Color++ 섹션 아래의 참고 사항을 읽어보시기 바랍니다.

이 하위 함수를 `'OpenWindowMono++WithOverlay'`로 호출하면 Bits++의 오버레이 평면(overlay plane)이 활성화되며, 해당 오버레이 평면의 이미지를 그리기 위한 추가 오버레이 창이 생성됩니다.

```matlab
[overlaywin, overlaywinRect] = BitsPlusPlus('GetOverlayWindow', win);
```

- 온스크린 휘도 창과 연결된 `overlaywin` 창의 핸들을 반환합니다:

  `overlayWin`은 온스크린 창 `win`의 오버레이와 연결된 오버레이 창의 핸들입니다. 오버레이 창은 표준 오프스크린 창이므로 오프스크린 창으로 할 수 있는 모든 작업을 수행할 수 있습니다. 유일한 차이점은 이 창이 순수 인덱스 창(pure index window)이라는 점입니다. 즉, `0`에서 `255` 사이의 색상 값을 쓸 수 있는 단일 "색상 채널"만 가집니다. 값 `1`~`255`는 Bits++ 오버레이 평면의 해당 색상 인덱스에 매핑됩니다. `0` 값은 투명(transparent)을 의미하며 온스크린 창의 내용이 보입니다. 양의 0이 아닌 색상 값은 오버레이 모드에서 사용 가능한 255개 인덱스에 매핑되며, 이 인덱스들은 Bits++ CLUT를 통해 색상으로 매핑됩니다. 인덱스와 CLUT 색상 간의 매핑은 `Screen('LoadNormalizedGammaTable', win, clut, 2);` 명령으로 정의할 수 있습니다.

  오버레이 이미지의 갱신은 `Screen('Flip')` 갱신에 동기화됩니다. 오버레이 창에 그리면 변경된 오버레이 이미지가 `Screen('Flip')` 시점에 변경된 온스크린 창 내용과 동기화되어 표시됩니다. 오버레이 평면은 Flip 이후 배경색(또는 투명색)으로 자동 초기화되지 않고 여러 Flip에 걸쳐 내용이 유지됩니다. `Screen('FillRect')` 명령으로 직접 지워 주어야 합니다.

### Color++ 모드 활성화 (Activate Color++ mode)

```matlab
[win, winRect] = BitsPlusPlus('OpenWindowColor++', screenid, ...);
```

색상 성분당 14비트, 총 42bpp 컬러 이미지를 표시하기 위해 Bits++ 화면 `screenid`에 온스크린 창을 엽니다. 프레임버퍼는 기본적으로 각 색상 성분에 대해 32비트 부동소수점 정밀도 해상도를 가집니다. 즉, (Red, Green, Blue) 색상 픽셀 성분 값은 `0.0`과 `1.0` 사이의 부동소수점 숫자로 지정해야 합니다. `0.0`은 해당 채널의 Bits++ 장치 최소 출력 강도에 매핑되고, `1.0`은 해당 채널의 최대 출력 강도 `16383`에 매핑됩니다. `0.0`과 `1.0` 사이의 색상 강도 범위는 Psychtoolbox 내부에서 약 23비트의 유효 해상도(즉, 색상 채널당 800만 단계 이상의 색상)로 표현 및 처리됩니다. Bits++는 표시 시 이 범위를 14비트, 즉 16,384단계의 색상으로 분해할 수 있습니다. 이 모드는 어떠한 감마 테이블이나 CLUT 테이블과도 호환되지 않습니다. 이 모드가 활성화된 동안 그래픽 하드웨어의 감마 테이블과 Bits++ 내부 CLUT는 모두 항등 매핑으로 설정됩니다. 그래픽 하드웨어 요구 사항과 Bits++ 사용에 관한 기타 유용한 팁은 아래 참고 사항을 읽어보시기 바랍니다.

Color++ 모드를 사용하려면 먼저 `BitsPlusPlus('SetColorConversionMode', mode);`를 호출하여 프레임버퍼를 샘플링하고 출력 색상 값으로 변환하는 모드를 선택해야 합니다. 이 필수 매개변수에 대한 설명은 `help PsychImaging`의 Bits+ 또는 Datapixx 장치용 `'Color++'` 또는 `'EnableDataPixxC48Output'` 모드 섹션을 참고합니다. 2010년 9월 22일 이전의 모든 PTB-3 버전에서는 이 설정이 `0`이었습니다.

온스크린 창 `win`에 설정된 모드는 다음 호출로 조회할 수 있습니다:

```matlab
mode = BitsPlusPlus('GetColorConversionMode', win);
```

### Mono++ 및 Color++ 모드 공통 참고 사항 (Notes for both Mono++ and Color++ mode)

Mono++ 및 Color++ 모드에서 PTB는 (일반적인) `0`~`255` 범위 대신 `0.0`~`1.0` 범위의 색상 값을 기대합니다. `0.0`~`1.0` 범위는 8 bpc 출력 장치와 강하게 결부된 `0`~`255` 범위보다 높은 동적 범위(HDR)/고정밀 출력 장치에 훨씬 자연스럽게 맞습니다. 또한 `0`~`1`은 OpenGL의 "자연스러운" 네이티브 색상 범위이므로 그래픽 하드웨어가 이 범위의 색상을 더 빠르게 처리할 수 있습니다. `Screen('ColorRange')` 명령(사용법은 온라인 도움말 참고)을 사용해 입력 색상의 출력 강도 매핑을 변경할 수 있지만, 코드의 일관성을 유지하고 일부 그래픽 하드웨어에서 발생할 수 있는 부작용을 피하기 위해 기본 `0.0`~`1.0` 색상 범위를 사용하는 것을 강력히 권장합니다.

표준 `Screen('MakeTexture')` 호출을 통해 표준 8bpc(256 색상/강도 단계) 컬러/휘도 텍스처를 PTB에 그대로 전달할 수도 있습니다. Quicktime 동영상 재생 엔진이나 비디오 캡처 엔진이 전달하는 이미지와 마찬가지로 하드웨어가 이러한 8bpc 이미지를 OpenGL의 네이티브 색상 범위로 자동 변환합니다. 높은 동적 범위와 높은 색 깊이의 이미지를 제공하려면 MATLAB `double` 행렬로 `Screen('MakeTexture')`에 전달하고 선택적 플래그 `floatprecision`을 `1` 또는 `2`로 설정합니다. 예: `hdrtex = Screen('MakeTexture', win, myHDRImage, [], [], 2);`

`floatprecision` 플래그를 `1`로 선택하면 Psychtoolbox는 해당 이미지를 10비트 + 부호 1비트의 내부 정밀도로 표현합니다. `floatprecision` 플래그를 `2`로 선택하면 PTB는 이미지를 23비트 + 부호 1비트의 내부 정밀도로 표현합니다. `-0.5`와 같은 음수 색상 값도 제공할 수 있습니다. 이것이 어디에 쓰이는지 궁금하다면 크기, 방향, 대비를 제어하고 정확한 선형 중첩(linear superposition)을 수행하면서 휘도 격자(luminance grating)를 매우 빠르게 그리는 예시가 담긴 튜토리얼 스크립트 `'AdditiveBlendingForLinearSuperpositionTutorial.m'`을 주의 깊게 살펴보시기 바랍니다.

기본적으로 PTB는 그리기에 32비트 부동소수점 프레임버퍼를 사용합니다. 즉, 현존하는 어떤 고동적범위/고해상도 디스플레이 장치에 필요한 것보다도 훨씬 높은 정밀도를 제공합니다. 이러한 초고정밀도의 단점은 NVidia Geforce 8000 시리즈(및 이후) 그래픽 카드 또는 ATI Radeon HD2000/3000 시리즈(및 이후) 그래픽 카드를 사용하지 않는 한 이 모드에서 알파 블렌딩(alpha-blending)이 지원되지 않는다는 점입니다. 구형 또는 기타 하드웨어에서 알파 블렌딩이 필요하다면 `imagingmode` 인자에 선택적 플래그 `'kPsychNeed16BPCFloat'`를 지정합니다. 이렇게 하면 프레임버퍼의 유효 정확도가 10비트 정밀도로 줄어들지만 빠른 알파 블렌딩이 가능해집니다. 10비트 정밀도는 Bits++가 제공할 수 있는 14비트보다 4비트 적지만, 감마 보정 셰이더를 사용해 여분의 `14 - 10 = 4`비트를 디스플레이 감마 보정에 활용할 수 있습니다.

### 감마 및 색상 보정 (Gamma- and color correction)

Mono++ 및 Color++ 모드에서는 그래픽 카드와 Bits+ 박스의 하드웨어 감마 테이블을 감마 보정이나 색상 보정에 사용할 수 없습니다. 그러나 PTB는 이 목적을 위해 훨씬 더 강력하고 유연한 색상 보정 시스템을 제공합니다. 표준 감마 보정에 대한 자세한 설명과 사용 예시는 `help PsychColorCorrection`을 참고합니다.

그래픽 하드웨어 요구 사항: Mono++ 및 Color++ 모드는 Psychtoolbox 이미징 파이프라인과 부동소수점 프레임버퍼 사용을 필요로 합니다. 최소 요구 사항은 ATI Radeon X1000 시리즈 또는 NVidia Geforce-6800 시리즈 및 이후 그래픽 하드웨어입니다. 최상의 결과를 위해 현재는 NVidia Geforce-8000 시리즈 또는 ATI Radeon HD-2000/3000 하드웨어를 권장합니다. 다만 이 함수들은 ATI Radeon X1600 및 NVidia Geforce-7800 하드웨어에서도 성공적으로 테스트되었습니다.

이 함수가 지원하는 모든 Bits++ 모드는 플러그 앤 플레이(Plug & Play) 방식으로 동작해야 하며, 여기서 언급한 사항 외에 자극 코드를 수정하지 않고도 표준 8 bpc 디스플레이와 동일하게 Psychtoolbox의 모든 기능을 Bits++의 더 높은 14 bpc 품질로 온전히 활용할 수 있습니다. 그렇지 않다면 문서 누락이거나 버그이므로 보고해 주시기 바랍니다.

### BITS# 전용 함수 (BITS# specific functions)

USB로 연결된 Bits# 장치는 시스템에 추가 직렬 포트(serial port)로 나타납니다. 이 드라이버는 해당 직렬 포트를 통해 장치와 직렬 포트 연결을 수립하여 Bits#와 통신합니다. Bits#의 존재는 `BitsPlusPlus('OpenBits#')` 함수를 호출하면서 직렬 포트 장치 사양 `portSpec`을 전달하거나, 매개변수 없이 `BitsPlusPlus('OpenBits#')`만 호출하여 알릴 수 있습니다. 매개변수 없이 호출하면 드라이버는 `[PsychtoolboxConfigDir 'BitsSharpConfig.txt']`라는 이름의 구성 파일이 존재하는지 확인합니다. 이 파일이 있으면 Bits# 장치를 사용하는 것으로 간주하고, 없으면 모든 장치를 Bits+ 장치로 취급합니다. 해당 텍스트 구성 파일의 첫 번째 줄에 직렬 포트 장치 파일 이름이 적혀 있으면 그 이름의 직렬 포트 장치를 통신에 사용하며, 그렇지 않으면 드라이버가 통신에 적합한 직렬 포트를 자동 감지하려고 시도합니다. 이러한 장치가 여러 대 있다면 구성 파일에 직렬 포트 이름을 여러 줄로 추가한 뒤, 파일 내 줄 번호 인덱스를 `portSpec`으로 지정하여 특정 장치를 선택할 수 있습니다. `portSpec=1`은 파일의 1번째 줄을, `portSpec=2`는 2번째 줄을 사용해 장치를 찾습니다.

```matlab
[handle, portHandle] = BitsPlusPlus('OpenBits#' [, portSpec]);
```

연결된 Bits# 장치에 대한 직렬 포트 제어 연결을 열고, 성공 시 0이 아닌 `handle`을, 해당 장치가 없거나 열 수 없으면 `0`을 반환합니다. 성공적으로 열리면 저수준 `portHandle`도 함께 반환되며, 이를 통해 내부 동작을 잘 아는 사용자가 `IOPort`로 직렬 포트 제어 연결에 직접 접근할 수 있습니다.

참고: 현재 구현에서는 한 번에 하나의 장치에만 연결할 수 있으므로, 현재로서는 반환되는 `handle`의 활용도가 크지 않습니다.

`portSpec` 매개변수는 선택 사항이며 연결에 사용할 직렬 포트(장치 파일) 이름이나 CRS 장치의 인덱스를 정의합니다. 생략하면 구성 파일에서 이름을 가져오거나 자동 감지합니다. 문자열로 지정하면 해당 문자열이 직렬 포트 장치 파일을 정의합니다. 숫자 인덱스로 지정하면 포트 이름 문자열을 가져올 구성 파일 내 줄을 선택합니다(예: 인덱스 `1` = 1번째 줄, `2` = 2번째 줄...).

모든 Bits# 전용 함수를 사용하기 전에 이 함수를 먼저 호출해야 하며, 그렇지 않으면 해당 함수들이 아무 동작도 하지 않거나(no-op) 실패합니다. 동일한 장치에 대해 이 함수를 여러 번 호출할 수 있습니다. 첫 번째 호출 시에만 연결을 열며, 이후 호출에서는 장치에 대한 클라이언트 참조 횟수(reference count)만 증가시킵니다.

```matlab
rc = BitsPlusPlus('Close' [, handle]);
```

Bits# 장치 `handle`의 참조 횟수를 감소시키며, 횟수가 0이 되면(즉, 더 이상 연결을 사용하는 클라이언트가 없으면) 장치에 대한 직렬 연결을 닫습니다. `handle`을 생략하면 현재 열려 있는 모든 장치에 대해 `'Close'` 호출을 실행합니다.

```matlab
rc = BitsPlusPlus('ResetOnWindowClose');
```

`'Close'`와 동일하지만, 먼저 디스플레이를 "GUI 친화적인(GUI friendly)" Bits++ 비디오 모드로 되돌립니다. 최소한 `PsychImaging()`을 사용해 장치를 제어한 경우에는 Bits# 자극용 온스크린 창이 닫힐 때 `Screen()`에서 보통 자동으로 호출됩니다.

```matlab
rc = BitsPlusPlus('CheckGPUSanity', window, xoffset [, injectFault=0]);
```

GPU 항등 감마 테이블과 DVI-D 디스플레이 인코더에 대한 온라인 테스트를 수행합니다. 잘못된 항등 감마 테이블 문제를 교정하려고 시도하며, 최소한 (시)공간적 디스플레이 디더링(spatio-temporal display dithering) 문제를 감지합니다. 완전히 성공하면 `rc == 0`, 실패하면 `rc > 0`을 반환합니다. 선택적 `injectFault` 매개변수를 `1`로 설정하면 일부러 변형된 감마 테이블을 GPU에 로드하여, 감마 테이블 보정 코드가 잘못된 테이블로부터 얼마나 잘 복구하는지 테스트합니다.

```matlab
pixels = BitsPlusPlus('GetVideoLine', nrPixels, scanline);
```

Bits# 장치로 구동되는 비디오 디스플레이의 `scanline` 비디오 스캔라인에서 맨 앞(가장 왼쪽) `nrPixels`개의 픽셀을 반환합니다. `pixels`는 빨강(R), 초록(G), 파랑(B) 픽셀 색상 값을 위한 3개 행과 `nrPixels`개 열로 구성된 `uint8` 행렬이며, 각 열의 3개 원소는 해당 스캔라인(`y` 위치)의 해당 열(`x` 위치)에 대응하는 픽셀의 `r, g, b` 색상 값을 인코딩합니다. 이 값들은 Bits#와의 USB-직렬 연결을 통해 다시 읽어 오며, 장치는 DVI-D 링크를 통해 수신한 픽셀 데이터를 그대로 되돌려 보냅니다.

```matlab
BitsPlusPlus('SwitchToBits++');
```

Bits#를 Bits++ 모드로 전환합니다.

```matlab
BitsPlusPlus('SwitchToMono++');
```

Bits#를 Mono++ 모드로 전환합니다.

```matlab
BitsPlusPlus('SwitchToColor++');
```

Bits#를 Color++ 모드로 전환합니다.

```matlab
BitsPlusPlus('SwitchToStatusScreen');
```

Bits#를 상태 화면(Status screen) 표시로 전환합니다.

```matlab
BitsPlusPlus('MassStorageMode');
```

Bits#를 `MassStorageMode`로 전환합니다. 이 명령은 장치에 대한 모든 클라이언트 연결을 강제로 닫고, USB 직렬 포트 연결과 드라이버를 종료합니다. 이후 Bits#는 USB 대용량 저장 장치 모드(USB mass storage mode)로 전환되어 구성 파일 편집, 펌웨어 또는 EDID 업데이트 등을 위해 USB 플래시 드라이브처럼 접근할 수 있습니다. 장치에 다시 연결할 수 있는 모드로 되돌리려면 전원을 껐다가 다시 켜야(power-cycle) 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/BitsPlusPlus.m`
