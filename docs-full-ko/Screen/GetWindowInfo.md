# Screen('GetWindowInfo') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetWindowInfo
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetWindowInfo') — 창 상태·타이밍·GPU 정보 조회](../../docs/Screen/GetWindowInfo.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
info = Screen('GetWindowInfo', windowPtr [, infoType=0] [, auxArg1]);
```

지정한 온스크린 창에 대한 다양한 정보를 담은 구조체(`struct`)를 반환합니다.

`"windowPtr"`는 정보를 반환할 온스크린 창의 핸들입니다.

`"infoType"`을 생략하거나 `0`으로 설정하면 `'windowPtr'`에 대해 사용 가능한 모든 정보가 반환됩니다.

`-1`로 설정하면 온스크린 창의 OpenGL 컨텍스트만 활성화합니다(전문가 전용!).

`1`로 설정하면 연결된 디스플레이 장치의 래스터 빔 위치(rasterbeam position)만 반환합니다(지원되지 않는 경우 `-1`).

`2`로 설정하면 윈도 서버(window server)에 대한 정보를 반환합니다(지원되지 않는 경우 `-1`).

`3`으로 설정하면 `'auxArg1'`에 따라 저수준 윈도 서버 설정을 변경합니다. 자신이 무엇을 하고 있는지 정확히 알고 관련 PTB 소스 코드를 직접 읽은 경우가 아니라면 **절대** 사용하지 마십시오!

`4`로 설정하면 비동기 플립(asynchronous flip)의 현재 활성 상태를 단일 값으로 반환합니다. `Screen('AsyncFlipBegin')`이 호출되어 플립이 여전히 활성 상태인 경우(즉, 대응하는 `Screen('AsyncFlipEnd')` 또는 `Screen('AsyncFlipCheckEnd')`로 완료되지 않은 경우) `1`을 반환하며, 그렇지 않으면 `0`을 반환합니다. `infoType`을 `0`으로 하여 이 함수를 호출할 수 있는 것은 활성화된 비동기 플립이 없거나 이미징 파이프라인이 완전히 활성화된 경우뿐입니다. 따라서 비동기 플립이 활성 상태인지 확인하려면 특수한 `infoType` `4`를 사용해야 합니다.

`5`로 설정하면 렌더링 연산에 소요되는 GPU 시간 측정을 시작합니다. 타이머는 이 호출 이후의 다음 그리기 명령에서 시작됩니다. 타이머는 기본적으로 다음 `Screen('Flip')`, `Screen('AsyncFlipBegin')`, 또는 `Screen('DrawingFinished')` 호출 시 정지합니다. 측정된 시간에는 이미징 파이프라인이 수행하는 모든 후처리 연산을 포함하여, 다음 플립을 위한 최종 시각 자극 이미지를 준비하는 데 GPU가 소비한 모든 시간이 포함됩니다.

이미지 후처리에 소요된 시간을 제외하거나 특정 그리기 명령 집합에 걸린 시간만 측정하려면, `infoType`을 `6`으로 설정해 이 함수를 호출하여 타이머를 더 일찍 정지할 수 있습니다. 이 경우 이후의 그리기 명령이나 이미징 파이프라인 후처리는 제외하고 `infoType=5` 호출과 `infoType=6` 호출 사이에 소비된 GPU 시간만 보고됩니다.

측정 대상 GPU 연산이 완료되면 경과된 렌더링 시간은 `infoType=0`으로 호출했을 때 얻는 구조체의 `'GPULastFrameRenderTime'` 필드로 반환됩니다. GPU 렌더링의 비동기적 특성 때문에 타이머가 정지된 직후에는 측정 시간이 즉시 준비되지 않을 수 있습니다. 이 경우 `'GPULastFrameRenderTime'`이 `0`으로 반환되며, 나중에 `infoType=0` 조회를 다시 수행해야 합니다. 모든 GPU와 운영체제가 이 기능을 지원하는 것은 아닙니다. 기능이 지원되지 않는 경우 `info` 구조체 및 `infoType` `5` 또는 `6`의 모든 호출에서 `0`이 반환됩니다.

`'infoType'` `7`은 기본값 `'infoType'` `0`과 동일한 정보를 반환하지만, 창 `'windowPtr'`을 그리기 대상으로 설정하지 않고 OpenGL 컨텍스트도 활성화하지 않으며, 창을 그리기 대상으로 설정하지 않고도 안전하게 반환할 수 있는 정보만 반환합니다.

`'infoType'` `8`은 Linux에서 X-Screen의 기본 GPU가 `modesetting-ddx`를 사용하는 경우 `1`을 반환합니다.

`'infoType'` `9`는 특정 클라이언트와의 상호운용(interop)에 필요한 정보를 담은 구조체를 반환하며, 현재는 Linux와 Windows에서 OpenXR API와의 OpenGL 상호운용 요구 사항에 맞춰져 있습니다.

`'infoType'` `7`과 기본값 `'infoType'` `0`의 기본 `info` 구조체에는 온갖 정보가 들어 있습니다. 무엇이 반환되는지 확인하려면 출력을 직접 살펴보십시오. 이 정보의 대부분은 일반 사용자에게 직접 흥미로운 내용은 아니며, 주로 디스플레이 테스트 등 Psychtoolbox 자체에 속한 M-파일의 내부 용도로 제공됩니다.

## `info` 구조체에 포함된 필드

- `Beamposition`: 비디오 스캔아웃 주기(scanout cycle)의 현재 래스터 빔 위치입니다.
- `LastVBLTimeOfFlip`: 마지막으로 완료된 `Screen('Flip')` 연산의 VBL 타임스탬프이며, 알 수 없는 경우 `0`입니다.
- `TimeAtSwapRequest`: 저수준 스왑(swap) 명령을 제출하기 직전에 기록된 타임스탬프입니다. 마이크로 벤치마킹에 유용합니다.
- `TimePostSwapRequest`: 저수준 스왑 명령을 제출한 직후에 기록된 타임스탬프입니다. 마이크로 벤치마킹에 유용합니다.
- `VBLTimePostFlip`: VBLANK 타임스탬핑에서 얻은 선택적 플립 완료 타임스탬프입니다. 마이크로 벤치마킹에 유용합니다.
- `OSSwapTimestamp`: OS 내장 타임스탬핑에서 얻은 선택적 플립 완료 타임스탬프입니다. 마이크로 벤치마킹에 유용합니다.
- `GPULastFrameRenderTime`: `infoType=5`를 사용한 경우 GPU가 측정한 모든 렌더링 연산의 소요 시간입니다.
- `RawSwapTimeOfFlip`: 마지막으로 완료된 `Screen('Flip')` 연산의 원시(고정밀 타임스탬핑으로 보정되지 않은) 타임스탬프입니다.
- `LastVBLTime`: 마지막 수직 귀선(vertical blank)이 발생한 시스템 시각이며, 시스템이 이 속성 조회를 지원하지 않는 경우 `LastVBLTimeOfFlip`과 동일한 값입니다.
- `VBLCount`: (그래픽) 시스템 시작 이후 누적된 수직 귀선 간격(vertical blank interval) 횟수입니다. 시스템이 지원하지 않는 경우 `0`입니다. 현재 일부 GPU의 macOS 및 Linux에서만 지원됩니다.
- `VideoRefreshFromBeamposition`: 빔 위치 측정 방식으로 추정한 비디오 주사율 주기(refresh cycle)입니다.
- `GLVendor`, `GLRenderer`, `GLVersion`: OpenGL 구현의 제조사 이름, 렌더러 이름, 버전입니다.
- `GLDeviceUUID`: OpenGL 구현이 지원하는 경우 고유 장치 ID이며, 그렇지 않으면 빈 필드입니다.
- `StereoMode`: `Screen('OpenWindow', ...)` 호출에서 요청되어 현재 선택된 스테레오 모드입니다.
- `StereoDrawBuffer`: 스테레오 표시용 현재 그리기 버퍼입니다(`0` = 왼쪽 눈, `1` = 오른쪽 눈, 모노 모드에서는 `2` = 없음).
- `ImagingMode`: `Screen('OpenWindow', ...)` 호출에서 요청되어 현재 선택된 이미징 파이프라인 모드입니다.
- `MultiSampling`: `Screen('OpenWindow', ...)` 호출에서 요청되어 현재 선택된 멀티샘플 안티앨리어싱(multisample anti-aliasing) 모드입니다.
- `MissedDeadlines`: 내부 스킵 감지기(skip detector) 기준으로 놓친 `Screen('Flip')` 자극 제시 마감 시한(deadline) 횟수입니다.
- `FlipCount`: 플립 명령 실행 횟수, 즉 자극 업데이트의 총 횟수입니다.
- `GuesstimatedMemoryUsageMB`: 창 또는 텍스처의 추정 메모리 사용량(메가바이트 단위)입니다. 매우 부정확하거나 사용할 수 없을 수도 있습니다!
- `VBLStartLine`, `VBLEndline`: 수직 귀선 구간(vertical blanking interval)의 시작/끝 스캔라인입니다. `VBLEndline` 값은 모든 GPU에서 사용 가능하거나 유효한 것은 아닙니다.
- `SwapGroup`: 이 창이 할당된 스왑 그룹(swap group)의 ID입니다. 할당되지 않았으면 `0`입니다.
- `SwapBarrier`: 이 창의 스왑 그룹이 할당된 스왑 배리어(swap barrier)의 ID입니다. 할당되지 않았으면 `0`입니다.
- `SysWindowHandle`: 온스크린 창의 저수준 윈도잉 시스템 고유 창 핸들입니다.
- `SysWindowInteropHandle`: 온스크린 창의 저수준 윈도잉 시스템 고유 창 관련 보조 핸들입니다.
- `ExternalMouseMultFactor`: 일부 시스템에서(예: `RemapMouse.m`에 의해) 입력 좌표를 다시 매핑할 때 적용하는 스케일링 계수입니다.
- `VRRMode`: VRR 자극 제시 스케줄링에 실제 선택된 모드입니다(`1` = 자동은 실제 선택된 모드로 매핑됨): `0` = Off, `2` = Simple, `3` = `OwnScheduled`.
- `VRRStyleHint`: 현재 활성화된 VRR 자극 타이밍 스타일의 스타일 힌트 코드로, 즉 실험 패러다임의 타이밍 동작에 대해 어떤 가정을 하는지를 나타냅니다.
- `VRRLatencyCompensation`: `'OwnScheduled'` 모드에서 VRR 스케줄링 중 보상에 사용되는 평균 VRR 스왑버퍼 지연 시간의 현재 추정치입니다.

다음 설정들은 대부분의 일반적인 GPU에서 동작하는 내장 감지 휴리스틱(detection heuristic)에서 도출됩니다.

- `GPUCoreId`: 그래픽 카드 GPU 코어의 이름을 대략적으로 나타내는 기호 문자열입니다. 이 문자열은 공통 기능(및 고유 특성)을 기준으로 코어를 대략 분류하기 위해 임의로 지정되었습니다. 현재 정의된 값은 다음과 같습니다.
  - `R100` = 매우 오래된 ATI GPU, `R300` = 대략 Radeon 9000 이후의 GPU, `R500` = Radeon X1000 이상, `R600` = Radeon HD2000 이상.
  - `NV10` = 매우 오래된 NVidia GPU, `NV30` = NV30 이상, `NV40` = Geforce6000/7000 이상, `G80` = Geforce8000 이상.
  - 빈 `GPUCoreId` 문자열은 정의되지 않은 다른 코어를 의미합니다.
- `DisplayCoreId`: 디스플레이 엔진 / 디스플레이 GPU의 제조사(`NVidia`, `AMD`, `Intel` 또는 `'GPUCoreId'`와 동일)입니다. 하이브리드 그래픽 노트북에서는 `'GPUCoreId'`와 다를 수 있습니다.
- `BitsPerColorComponent`: 창/프레임버퍼의 유효 색 깊이(색상 채널 성분당 비트 수, bpc)입니다.
- `GLSupportsFBOUpToBpc`: `0` = 프레임버퍼 객체(FBO) 미지원. 그 외에는 지원하는 최대 bpc(`8`, `16`, `32`)입니다.
- `GLSupportsBlendingUpToBpc`: 하드웨어 가속 프레임버퍼 블렌딩(알파 블렌딩)에서 지원하는 최대 bpc입니다.
- `GLSupportsTexturesUpToBpc`: 텍스처에서 지원하는 최대 bpc(`8`, `16`, `32`)입니다.
- `GLSupportsFilteringUpToBpc`: 텍스처의 하드웨어 가속 선형 필터링(linear filtering)에서 지원하는 최대 bpc(`8`, `16`, `32`)입니다.
- `GLSupportsPrecisionColors`: `1` = 하드웨어가 PTB의 별도 지원 없이도 부동소수점 색상 모드에서 완벽한 32 bpc 색상을 래스터화할 수 있음을 완전히 신뢰할 수 있음. `0` = 정상 동작을 위해 PTB의 특수(더 느린) 지원이 필요함.
- `GLSupportsFP32Shading`: `1` = GPU의 모든 내부 연산이 IEEE 단정밀도 32비트 부동소수점으로 수행됨(즉, 매우 정확함).
- `GPUMinorType`: 제조사별 숫자 GPU ID입니다. 현재 NVidia에서는 칩 패밀리, AMD에서는 디스플레이 엔진 리비전을 나타냅니다. 알 수 없는 경우 `-1`입니다. 예고 없이 변경될 수 있습니다!

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md), [Flip](Flip.md), `NominalFrameRate`
