# AdditiveBlendingForLinearSuperpositionTutorial — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AdditiveBlendingForLinearSuperpositionTutorial
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AdditiveBlendingForLinearSuperpositionTutorial — 선형 중첩용 가산 블렌딩 튜토리얼](../../docs/PsychDemos/AdditiveBlendingForLinearSuperpositionTutorial.md)

---

##### > Psychtoolbox > PsychDemos > PsychTutorials

```matlab
AdditiveBlendingForLinearSuperpositionTutorial([outputdevice='None'][, overlay=1][, colorclut=0][, doGainCorrection=0][, useVulkan=0]);
```

부동소수점 텍스처(floating point textures)를 소스 가중 가산 Alpha 블렌딩(source-weighted additive alpha blending)과 결합하여 이미지 패치의 선형 중첩(여기서는 두 개의 중첩된 격자(grating))을 만드는 방법을 보여 줍니다. 가산 Alpha 블렌딩을 사용하기 때문에 두 격자는 수학적으로 정확한 방식, 즉 픽셀별 휘도(luminance) 값의 덧셈과 뺄셈으로 서로 중첩됩니다. 이 데모는 최신 하드웨어에서 32비트 부동소수점 프레임버퍼(framebuffer)를 사용합니다. 이를 통해 수행되는 모든 연산과 최종 자극에서 유효 23비트 정밀도를 확보할 수 있으며, 이는 현존하는 어떤 디스플레이 장치의 분해능보다도 높습니다. 이전 세대 하드웨어(NVidia Geforce 8800 또는 ATI Radeon HD2000 이전)에서는 32 bpc 부동소수점 정밀도의 Alpha 블렌딩이 지원되지 않습니다. 따라서 이 데모는 Alpha 블렌딩이 동작하는 16 bpc 부동소수점 정밀도를 선택합니다. 이 경우 유효 정밀도는 11비트로 특수 디스플레이 장치가 표현할 수 있는 수준보다 약간 낮습니다. 하지만 최종 감마 보정(gamma correction)은 전체 23비트 정밀도로 수행되므로, 추가 비트를 활용해 올바른 디스플레이 선형화(linearization)를 수행할 수 있습니다.

이 데모는 또한 표준 8비트 정밀도 이상의 휘도 출력을 지원하는 고정밀 디스플레이 출력 장치(디스플레이 확장기, 그래픽 카드, 특수 디스플레이 모드)에 대한 Psychtoolbox 지원을 시연합니다. 기본값으로는 일반 그래픽 카드의 표준 8비트 프레임버퍼를 사용합니다.

그러나 첫 번째 선택 매개변수 `outputdevice`를 지정하면 PTB가 지원하는 모든 장치 중에서 원하는 모드를 선택할 수 있습니다.

- `'NoneNoGamma'`: `'None'`과 동일하게 표준 8비트 프레임버퍼를 사용하지만, PTB 이미징 파이프라인(imaging pipeline)이 제공하는 감마 보정을 비활성화합니다. 대개 원하는 설정은 아니지만, 감마 보정 없이 디스플레이가 얼마나 더 빠르게 동작하는지 테스트할 수 있습니다.
- `'PseudoGray'`: "비트 스틸링(Bit stealing)"이라고도 불리는 `PseudoGray` 디스플레이입니다. 이 기법은 영리한 색상 렌더링 트릭을 이용해 표준 8비트 그래픽 하드웨어에서도 최대 1,786단계의 서로 다른 휘도 수준을 지각할 수 있게 합니다. 참고 문헌과 자세한 내용은 `help CreatePseudoGrayLUT`를 확인하십시오.
- `'Native10Bit'`: 지원하는 모든 GPU에서 네이티브 10 bpc 프레임버퍼 지원을 활성화합니다. Linux에서는 약 2006년 이후의 모든 AMD GPU, 약 2010년 이후의 Intel GPU, 약 2008년 이후의 NVidia GPU가 이를 지원합니다. MS-Windows에서도 최신 NVidia Quadro 및 AMD Fire 전문가용 GPU에서 유사하게 동작합니다. Apple Silicon Mac에서도 동작합니다.
- `'Native11Bit'`: Linux에서 DCE-8~DCE-12 디스플레이 엔진을 탑재한 일부 ATI Radeon X1xxx / HDxxx GPU의 네이티브 약 11 bpc 프레임버퍼 지원을 활성화합니다. 이 특수 모드를 사용하면 해당 GPU는 색상 채널당 약 11비트(빨강 11비트, 초록 11비트, 파랑 10비트)를 지원합니다.
- `'Native16Bit'`: Linux에서 Vulkan 디스플레이 백엔드와 함께 사용하는 AMD GPU에서 최대 16 bpc 네이티브 프레임버퍼 지원을 활성화합니다. 16 bpc 프레임버퍼가 활성화되더라도 실제 비디오 출력 신호의 정밀도는 구체적인 GPU, 연결 방식, 디스플레이에 따라 달라집니다. 2023년 기준으로 "Sea Islands" AMD GPU 계열 및 이후 세대는 적합한 디스플레이에 HDMI 또는 DisplayPort로 최대 12 bpc 정밀도까지 출력할 수 있습니다. 이는 Vega GPU 계열까지 정상 동작합니다. 그러나 2025년 5월 기준으로, 현세대 AMD "Navi" GPU 계열("RDNA" GPU)에서도 이 지원이 계속 동작하는지, 아니면 최신 AMD Vulkan 드라이버 릴리스의 일부 버그가 이를 막고 있는지, 그리고 그 문제를 우회할 수 있는지는 불명확합니다.
- `'Native16BitFloat'`: 지원하는 운영체제와 그래픽 카드에서 네이티브 16비트 부동소수점(약 11비트 선형) 프레임버퍼 지원을 활성화합니다.
- `'VideoSwitcher'`: 특수 비디오 감쇠기(video attenuator)인 Xiangrui Li 등의 `VideoSwitcher`(`help PsychVideoSwitcher` 참조)를 표준 "단순(simple)" 모드로 활성화합니다.
- `'VideoSwitcherCalibrated'`: Xiangrui Li 등의 `VideoSwitcher`를 활성화하되, 보정된 룩업 테이블(calibrated lookup tables)을 사용하는 더 복잡하고(더 정확한?) 모드로 사용합니다(`help PsychVideoSwitcher` 참조).
- `'Attenuator'`: 룩업 테이블을 사용하여 표준 Pelli & Zhang 방식의 비디오 감쇠기 지원을 활성화합니다.

다음으로 Cambridge Research Systems Bits++ 박스의 다양한 동작 모드를 지원합니다.

- `'Mono++'`: 14비트 단색(mono) 출력 모드를 사용합니다. 두 번째 선택 플래그 `overlay`가 `1`(기본값)이면 컬러 인덱스 오버레이(color index overlay)를 함께 사용하고, 그렇지 않으면 오버레이 없이 사용합니다.
- `'Color++'`: 색상 성분당 14비트(14 bits per color component) 모드를 사용합니다.

다음으로 VPixx Technologies DPixx(DataPixx) 박스의 다양한 동작 모드를 지원합니다.

- `'M16'`: 16비트 단색 출력 모드를 사용합니다. 두 번째 선택 플래그 `overlay`가 `1`(기본값)이면 컬러 인덱스 오버레이와 함께, 그렇지 않으면 오버레이 없이 사용합니다.
- `'C48'`: 색상 성분당 16비트 모드를 사용합니다.
- `'DualPipeHDR'`: 듀얼 파이프라인(dual-pipeline) HDR 디스플레이 장치로의 실험적 출력을 사용합니다.

세 번째 선택 매개변수 `colorclut`을 제공하면 컬러 룩업 테이블(CLUT) 기반의 색상 보정/매핑, 즉 휘도 값을 프레임버퍼의 RGB 값(또는 해당되는 경우 강도 값)으로 매핑하는 방식을 사용합니다. 0이 아닌 값을 지정하면 서로 다른 CLUT가 선택됩니다. 자세한 설명은 코드를 확인하십시오. 이는 원하는 경우 단순한 거듭제곱 법칙(power-law) 감마 보정 대신 CLUT 기반 색상/강도 보정을 사용할 수 있음을 시연하기 위한 것입니다.

네 번째 선택 매개변수 `doGainCorrection`을 `1`로 설정하면 픽셀별 디스플레이 이득 보정(per-pixel gain correction), 즉 비네팅 보정(vignetting correction) 사용법을 시연합니다. 디스플레이 왼쪽 가장자리에서 오른쪽 가장자리로 갈수록 선형적으로 증가하는 이득(gain) 계수로 각 픽셀의 밝기를 변조합니다. 이 기능의 자세한 내용은 `help VignettingCorrectionDemo`를 참조하십시오.

다섯 번째 선택 매개변수 `useVulkan`을 `1`로 설정하면 표준 OpenGL 기반 디스플레이 백엔드 대신 Vulkan 기반 디스플레이 백엔드 사용을 시도합니다. 시스템 요구 사항과 주의 사항은 `help PsychVulkan`을 참조하십시오. Linux의 AMD 그래픽 카드에서 `Native16Bit` 또는 `Native16BitFloat` 모드를 사용하려면 `useVulkan`을 `1`로 설정해야 합니다.

이 데모는 화면 중앙에 중첩된 두 개의 사인파 격자(sine wave gratings)를 표시합니다. 위/아래 방향키로 두 번째 격자를 서브픽셀(subpixel) 단위로 위아래 이동할 수 있습니다. 왼쪽/오른쪽 방향키로 두 번째 격자의 대비(contrast)를 조절할 수 있습니다. 마우스로 두 번째 격자를 움직일 수 있으며, 마우스 버튼을 눌러 시계 방향 또는 반시계 방향으로 회전시킬 수 있습니다. `'i'`와 `'d'` 키로는 감마 보정 알고리즘에 사용되는 "인코딩 감마(encoding gamma)" 계수를 변경할 수 있습니다. `ESC` 키를 누르면 데모가 종료됩니다. 실제로는 `ESC` 키를 누른 뒤 그래픽 카드의 자극 변환 속도를 측정하기 위해 몇 초간 벤치마크 실행이 수행됩니다.

`'VideoSwitcher'` 모드에서는 `VideoSwitcher` 장치에서 트리거 신호를 생성하는 방법을 보여 주기 위해 수직으로 움직이는 연녹색 동기화 선(sync line)도 함께 그립니다.

이미징 파이프라인(GLSL 셰이더 및 부동소수점 프레임버퍼)을 지원하는 하드웨어가 필요합니다. ATI Radeon X1000 이후 및 Geforce 6000 이후 모델에서 잘 동작하며, Radeon HD 시리즈나 NVidia Geforce 8 / 9 시리즈 이후와 같은 DirectX10 하드웨어에서는 더욱 잘 동작합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychTutorials/AdditiveBlendingForLinearSuperpositionTutorial.m`
