# PsychHDR — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHDR
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHDR — HDR(고동적범위) 디스플레이 출력 설정 및 런타임 제어](../../docs/PsychGLImageProcessing/PsychHDR.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

`PsychHDR` — HDR("High dynamic range", 고동적범위) 디스플레이에 대한 자극 표시를 지원하고 제어합니다.

이 드라이버는 특정 HDR 디스플레이의 특정 Psychtoolbox 온스크린 창에서 HDR 표시를 활성화하는 주요 설정 명령 `PsychImaging('AddTask', 'General', 'EnableHDR')`의 설정 코드와, 초기 설정 이후 사용자 스크립트에서 호출해 HDR 표시 동작을 수정할 수 있는 유틸리티 하위 함수를 모두 제공합니다.

HDR은 현재 OpenGL 및 Vulkan 렌더링 API와 효율적인 OpenGL-Vulkan 상호 운용(interoperation)을 모두 지원하는 그래픽 카드 + 운영체제 조합에서만 동작합니다. 또한 Vulkan 드라이버, 그래픽 카드, 디스플레이 장치가 고동적범위 표시를 위한 최소 HDR-10 표준을 지원해야 합니다.

### 2026년 3월 기준 적합한 그래픽 카드 (As of March 2026, these graphics cards would be suitable)

- 2026년 기준 최신 상태로 유지된 Microsoft Windows 10 이상 운영체제 환경의 최신 AMD(RX 500 "Polaris" 이상 권장) 및 NVidia(GeForce 1000 "Pascal" 이상 권장) 그래픽 카드.

- 최신 GNU/Linux(Ubuntu 22.04-LTS 이상 권장) 환경에서 AMD 오픈소스 Vulkan 드라이버 `"amdvlk"`를 사용하는 최신 AMD 그래픽 카드(위와 동일). 구형 Polaris 이전 그래픽 카드의 경우 테스트된 2020년 9월 릴리스 2020-Q3.5 드라이버를 설치합니다. 2023년 9월 릴리스 2023-Q3.3이 Navi 이전 GPU(Polaris 및 Vega)를 지원하는 가장 우수하고 마지막 릴리스였다는 점에 유의합니다. 그 이후 버전은 RDNA 그래픽 아키텍처를 사용하는 AMD Navi 이후 모델만 지원합니다.

### 다음 웹페이지에서 `amdvlk` 다운로드 및 설치 안내를 확인할 수 있습니다 (The following webpage has amdvlk download and installation instructions)

https://github.com/GPUOpen-Drivers/AMDVLK/releases

- 일부 NVidia 그래픽 드라이버(예: NVidia GeForce GTX 1650을 사용하는 MS-Windows 10 환경의 드라이버 버전 WHQL 591.74)에는 기본 설정에서 HDR이 더 이상 동작하지 않게 만드는 버그가 있습니다. 이 경우 NVidia 제어판의 "3D 설정 관리(Manage 3D settings)" 섹션에서 디스플레이 드라이버 설정을 변경해야 합니다. 구체적으로 `"Automatic"` 설정이 현재 깨져 있으므로 `"Vulkan/OpenGL present method"`를 `"Prefer layered on DXGI Swapchain"`으로 설정해야 합니다. 다만 이 설정은 기존 기본 설정에서 잘 동작하던 표준 SDR 자극의 시각 자극 타이밍을 저하시키거나 망가뜨릴 수 있습니다.

- 일부 Apple Mac 컴퓨터(예: AMD 그래픽이 탑재된 MacBookPro 2017 15인치 Retina)의 macOS 11 이상 및 Apple Silicon Mac에서는 현재 실험적이고 제한적인 HDR 지원을 제공합니다. 이는 원래 macOS 10.15.7 Catalina 최종 버전과 AMD Radeon Pro 560이 탑재된 MBP 2017에서 USB-C to DisplayPort 어댑터로 연결된 외부 HDR-10 모니터를 대상으로 제한적으로 테스트되었습니다. 간단한 테스트에서 콘텐츠 재현 정밀도는 Linux 및 Windows보다 떨어졌고, 제시 타이밍은 매우 나쁘고 신뢰할 수 없었으며 성능도 낮았습니다. 더 이상 Catalina의 HDR을 지원하지 않으며, 현재 지원되는 macOS 버전에서는 더 나아졌거나 나빠졌을 수 있으나 최근 재테스트는 수행되지 않았으므로 환경에 따라 결과가 다를 수 있습니다.

  전반적으로 HDR의 유연성과 기능은 Windows 10에 비해 매우 제한적이며 Linux와 비교하면 더욱 제한적입니다. macOS의 제한 때문에 HDR 디스플레이로부터 HDR 디스플레이 속성을 조회하는 기능은 지원되지 않습니다.

  Apple의 macOS OpenGL 구현에 있는 심각한 결함으로 인해 macOS에서의 HDR 동영상 재생 성능도 낮습니다.

  이 기능은 macOS의 Apple Metal EDR("Extended dynamic range") 지원을 사용합니다. macOS의 HDR 지원은 기껏해야 알파(alpha) 품질로 간주되므로 이 기능에 대한 지원은 제공하지 않습니다. 언제나 그렇듯 결과의 품질이 중요하다면 가급적 Linux 또는 Windows 10을 사용하는 것이 좋습니다.

### HDR 기능은 여러 데모에서 시연됩니다 (HDR functionality is demonstrated in multiple demos)

- `SimpleHDRDemo.m`: 기본 이미지 표시 및 렌더링을 위한 간단한 시작 예제.
- `HDRViewer.m`: 더 다양한 기능을 갖춘 정적 이미지 뷰어.
- `HDRTest.m`: Psychtoolbox가 지원하는 색도계(colorimeter)로 HDR 재현을 테스트하기 위한 데모.
- `MinimalisticOpenGLDemo.m`: 가장 기본적인 HDR OpenGL 렌더링을 위해 선택적 `'hdr'` 매개변수를 `1`로 설정해 실행.
- `PlayMoviesDemo.m`: HDR 동영상 재생을 위해 선택적 `'hdr'` 매개변수를 `1`로 설정해 실행.

기본 HDR 설정 및 구성을 위한 `PsychImaging('AddTask', 'General', 'EnableHDR');`와 세부 조정을 위한 `PsychHDR()` 외에도 유용한 도우미 함수가 있습니다. Radiance `.hdr` 또는 OpenEXR `.exr` 같은 일부 HDR 이미지 파일 형식을 읽는 `HDRRead()` 명령, 이미지나 이미지 스택의 HDR 정적 메타데이터 타입 1을 계산하는 `ComputeHDRStaticMetadataType1ContentLightLevels()`, 그리고 이미지를 원본 색 공간/색역(gamut)에서 대상 색 공간/색역으로 변환하는 `ConvertRGBSourceToRGBTargetColorSpace()`가 있습니다.

대부분의 경우 이 함수를 직접 호출하지 않고 Psychtoolbox가 `PsychImaging()` 함수에서 적절하게 호출합니다. 이 함수가 제공하는 하위 함수를 살펴보기 전에 먼저 `help PsychImaging`에서 `'EnableHDR'`과 관련된 섹션을 읽어 보시기 바랍니다.

## 사용자가 접근할 수 있는 명령과 의미 (User accessible commands and their meaning)

```matlab
oldVerbosity = PsychHDR('Verbosity' [, verbosity]);
```

- 드라이버 디버그 출력의 상세 출력 수준(`verbosity`)을 반환하고 선택적으로 설정합니다. `verbosity`는 새 상세 출력 수준입니다: `0` = 출력 없음(Silent), `1` = 오류만, `2` = 경고, `3` = 정보, `4` = 디버그, `5` 이상 = 더 높은 디버그 수준.

```matlab
isSupported = PsychHDR('Supported');
```

- 현재 환경에서 HDR 시각 자극 표시가 원칙적으로 지원되는지 여부를 반환합니다. `1` = 지원됨, `0` = 드라이버·하드웨어·운영체제 지원 없음.

```matlab
hdrProperties = PsychHDR('GetHDRProperties', window);
```

- 온스크린 창 `window`의 HDR 디스플레이 속성 정보를 담은 구조체 `hdrProperties`를 반환합니다. 가장 중요하게는 HDR 디스플레이 장치의 고유 색역(native color gamut)과 밝기 범위에 관한 정보를 반환합니다. `hdrProperties`에는 최소한 다음 필드가 존재합니다:
  - `Valid`: HDR 디스플레이 속성이 유효한지 여부. `0` = 아니오(디스플레이에서 데이터를 조회할 수 없음), `1` = 예(디스플레이에서 데이터를 조회했으며 실제 디스플레이 HDR 성능 및 속성을 나타내는 것으로 간주됨).
  - `HDRMode`: `0` = 없음(SDR), `1` = BT-2020 색 공간, 10bpc 색 정밀도, ST-2084 PQ(Perceptual Quantizer) EOTF가 적용된 기본 HDR-10 활성화.
  - `LocalDimmingControl`: `0` = 아니오, `1` = 로컬 디밍(local dimming) 제어 지원.
  - `MinLuminance`: 지원되는 최소 휘도(nits 단위).
  - `MaxLuminance`: 지원되는 최대 피크/버스트 휘도(nits 단위). 이는 대개 장시간에 걸쳐 디스플레이 표면의 작은 영역(예: 픽셀 면적의 10%)에서만 달성할 수 있으며, 전체 디스플레이에서는 몇 초 동안만 유지할 수 있는 경우가 많습니다.
  - `MaxFrameAverageLightLevel`: 지속 가능한 최대 지원 휘도(nits 단위).
  - `MaxContentLightLevel`: 권장 최대 콘텐츠 광량 수준(nits 단위).
  - `ColorGamut`: 1, 2, 3열에 빨강·초록·파랑 원색의 CIE-1931 2D 색도 좌표를, 4열에 백색점(white-point) 좌표를 인코딩한 2×4 행렬.

```matlab
oldlocalDimmmingEnable = PsychHDR('HDRLocalDimming', window [, localDimmmingEnable]);
```

- 창 `window`와 연결된 디스플레이의 HDR 로컬 백라이트 디밍(local backlight dimming) 활성화 설정을 반환하거나 설정합니다.

  이 함수는 창 `window`와 연결된 HDR 디스플레이 모니터에서 동적 명암 제어를 위해 현재 설정된 HDR 로컬 백라이트 디밍 설정을 반환합니다.

  반환 인자 `oldlocalDimmmingEnable`은 현재 설정입니다. 선택적 `localDimmingEnable`은 적용할 새 설정입니다. 이 기능은 디스플레이와 디스플레이 드라이버가 `VK_AMD_display_native_hdr` Vulkan 확장을 지원하는 경우에만 동작합니다. 2020년 7월 기준으로 Windows 10에서 AMD 그래픽 카드를 전체 화면 모드로 사용할 때 "AMD FreeSync2 HDR 호환(compliant)" HDR 모니터에서만 이를 지원합니다.

  `hdrProperties = PsychHDR('GetHDRProperties', window);` 함수를 사용하면 현재 구성이 이 기능을 지원하는지 조회할 수 있습니다. 명목상 지원되는 구성에서 이 함수는 항상 코드가 선택한 `localDimmingEnable` 설정을 보고한다는 점에 유의합니다. 운영체제가 이에 대한 피드백을 제공하지 않으므로 드라이버는 디스플레이에서 모드 변경이 실제로 수락되었는지 감지할 방법이 없습니다. 이미 최소 한 종의 "호환" 모니터 모델은 이 설정을 무시하는 것으로 알려져 있으며, 이것이 AMD 드라이버 버그인지 모니터 펌웨어 버그인지는 알려져 있지 않습니다. 주의해서 사용해야 하며, 모니터 자체에서 이 설정을 수동으로 제어하는 편이 더 안전한 선택일 수 있습니다.

```matlab
% a) 개별 매개변수 형식
oldHdrMetadata = PsychHDR('HDRMetadata', window, metadataType [, maxFrameAverageLightLevel][, maxContentLightLevel][, minLuminance][, maxLuminance][, colorGamut]);
% b) 구조체 형식
oldHdrMetadata = PsychHDR('HDRMetadata', window [, newHdrMetadata]);
```

- 제시 창 `window`의 HDR 메타데이터를 반환하거나 설정합니다.

  이 함수는 창 `window`와 연결된 HDR 디스플레이로 현재 전송 중인 HDR 메타데이터를 반환합니다. 또한 선택적으로 다음에 제시될 시각 자극 이미지(즉, 다음 `Screen('Flip')`의 성공적 완료 시점)부터 디스플레이로 전송할 새 HDR 메타데이터를 정의할 수 있습니다.

  필수 매개변수 `metadataType`은 HDR 메타데이터를 반환하거나 설정할 형식을 지정합니다.

  반환 인자 `oldHdrMetadata`는 현재 메타데이터 정보를 담은 구조체입니다. 선택적으로 위에 표시된 두 가지 형식 a) 또는 b) 중 하나로 디스플레이에 전송할 새 메타데이터를 정의할 수 있습니다. 즉, a) 개별 매개변수로 전달하거나, b) `newHdrMetadata` 구조체로 전달합니다. 개별 매개변수 형식 a)를 사용해 새 설정을 지정하면서 일부 선택적 매개변수 값을 생략하거나 빈 배열 `[]`로 두면 해당 값들은 현재/기존 값으로 유지됩니다. 구조체 형식 b)를 사용하는 경우에는 `oldHdrMetadata`로 반환된 구조체와 동일한 필드를 포함하고 지정된 `MetadataType`의 모든 필드가 올바르게 정의된 비어 있지 않은 `newHdrMetadata` 구조체를 전달해야 하며, 그렇지 않으면 오류가 발생합니다. 형식 b)는 `oldHdrMetadata`를 조회한 뒤 일부 값만 수정해 `newHdrMetadata`로 다시 전달할 때 편리합니다. HDR 동영상 재생의 경우 `Screen('OpenMovie')`도 선택적으로 `newHdrMetadata`로 전달하기 적합한 형식의 `hdrStaticMetaData` 구조체를 반환합니다.

### 구조체 및 새 설정에 정의된 필드 (The following fields in the struct and as new settings are defined)

- `MetadataType`: 전송하거나 조회할 메타데이터 유형입니다. 현재는 값 `0`만 지원되며, 이는 HDR 표준 CTA-861-3 / CTA-861-G(콘텐츠 광량 수준) 및 SMPTE 2086(마스터링 디스플레이 색 속성, 즉 색 볼륨)에서 사용하고 규정하는 "정적 HDR 메타데이터 타입 1(Static HDR metadata type 1)"을 정의합니다.

콘텐츠 광량 수준 속성인 `MaxFrameAverageLightLevel`과 `MaxContentLightLevel`은 시작 시 기본값이 `0`이며, 이는 디스플레이 장치에 해당 값이 알 수 없음(unknown)을 알립니다. 전체 세션에 걸친 최댓값을 사전에 알 수 없는 동적 렌더링 콘텐츠에 합리적인 가정입니다.

- `MaxFrameAverageLightLevel`: 시각 콘텐츠의 최대 프레임 평균 광량 수준(nits 단위, 범위 `0`~`65535` nits).
- `MaxContentLightLevel`: 시각 콘텐츠의 최대 광량 수준(nits 단위, 범위 `0`~`65535` nits).

다음 마스터링 디스플레이 속성(색 볼륨)은 연결된 제시용 HDR 디스플레이 모니터에서 조회할 수 있는 경우 해당 모니터의 속성을 기본값으로 사용합니다. 적절히 마스터링된 동영상 콘텐츠나 이미지 파일처럼 실제 마스터링 데이터를 사용할 수 있는 경우에는 실제 마스터링 디스플레이의 속성으로 덮어쓰는 것이 바람직합니다.

- `MinLuminance`: 마스터링 디스플레이의 지원 최소 휘도(nits 단위, 범위 `0`~`6.5535` nits).
- `MaxLuminance`: 마스터링 디스플레이의 지원 최대 휘도(nits 단위, 범위 `0`~`65535` nits).
- `ColorGamut`: 1, 2, 3열에 빨강·초록·파랑 원색의 CIE-1931 2D 색도 좌표를, 4열에 백색점의 위치를 인코딩한 2×4 행렬입니다. 시각 콘텐츠가 제작된 색 공간과 색역을 정의합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/PsychHDR.m`
