# Screen('GetFlipInfo') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetFlipInfo
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetFlipInfo') — 완료된 Flip 로그·상태 조회 (Linux 전용)](../../docs/Screen/GetFlipInfo.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
info = Screen('GetFlipInfo', windowPtr [, infoType=0] [, auxArg1]);
```

지정한 온스크린 창에서 완료된 플립(flip)들에 대한 다양한 정보를 담은 구조체를 반환합니다.

이 함수는 현재 오픈소스 그래픽 드라이버를 사용하는 Linux X11/GLX 환경 및 `presentation_feedback` 확장을 지원하는 Linux/Wayland 환경에서만 지원됩니다.

이 함수를 사용하면 `Screen('Flip')`, `Screen('AsyncFlipBegin')` 등으로 트리거된 모든 완료된 버퍼 스왑(bufferswap)에 대한 타임스탬프 및 기타 상태 정보의 로깅을 활성화할 수 있습니다. 플립이 완료될 때마다 작은 정보 구조체(info struct)가 내부 큐에 저장됩니다. 이 함수는 큐에서 해당 정보 구조체들을 가져오고, 이 정보 구조체들의 로깅을 활성화하거나 비활성화할 수 있게 해 줍니다. 로깅은 기본적으로 비활성화되어 있습니다.

`"windowPtr"`는 정보를 반환할 온스크린 창의 핸들입니다.

`"infoType"`을 생략하거나 `0`으로 설정하면 마지막으로 호출된 플립의 플립 핸들이 반환됩니다. 예를 들어 값 `53`이 반환되었다면, `info.SwapbuffersCount` 필드가 `53`인 정보 구조체에 해당 마지막 플립 호출의 정보가 담겨 있게 됩니다.

이를 통해 특정 플립과 반환된 로그 타임스탬프 및 기타 정보를 서로 연결할 수 있습니다.

`1`로 설정하면 플립 완료 정보의 로깅이 활성화됩니다.

`2`로 설정하면 플립 완료 정보의 로깅이 비활성화됩니다.

`3`으로 설정하면 저장된 플립 완료 정보 중 가장 오래된 항목이 구조체 `'info'`로 반환됩니다.

`4`로 설정하면, Wayland 및 Vulkan 디스플레이 백엔드를 사용하는 환경에 한해 타임스탬프 측정에 필요한 일부 수동 준비 작업을 수행합니다. 이는 사용자 스크립트에서 사용하는 용도가 아닙니다.

`5`로 설정하면, Wayland 및 Vulkan 디스플레이 백엔드를 사용하는 환경에 한해 가장 최근에 완료된 프레젠트(present)의 프레젠트 타임스탬프를 반환하며, 알 수 없는 경우 `0`을 반환합니다.

`info` 구조체는 다음 필드들을 포함합니다.

- `OnsetTime`: 완료된 `Screen('Flip')` 작업의 시각 자극 제시 시각(visual stimulus onset time)입니다.
- `OnsetVBLCount`: 플립이 완료되었을 때의 비디오 리프레시 주기 카운트(video refresh cycle count)입니다.
- `SwapbuffersCount`: 이 정보 구조체의 일련번호입니다. `'infoType'`이 `0`일 때 반환되는 핸들에 대응합니다.
- `SwapType`: 플립이 어떤 방식으로 실행되었는지를 나타냅니다. GPU가 선택한 전략에 대한 저수준 정보입니다.
- `BackendFeedbackString`: 디스플레이 백엔드(예: GLX vs. Wayland)에 특화된 추가 정보를 담은 문자열입니다.

참고(Note): 현재는 `'SwapType'` 필드에 `'Pageflip'` 문자열(또는 부분 문자열)이 포함된 플립만 신뢰할 수 있는 타이밍과 믿을 수 있는 타임스탬프를 가진 것으로 간주됩니다. Wayland 디스플레이 서버에서는 `'SwapType'`이 `'ImpreciseCopy'`인 경우에도 타이밍 자체는 양호하지만, 제시 시각 타임스탬프의 정밀도와 정확도는 다소 떨어질 가능성이 높습니다. `'ImprecisePageflip'` 역시 제시 시각 타임스탬프의 정밀도와 정확도가 약간 떨어지는 것으로 간주됩니다. 그 밖의 다른 유형의 `'Pageflip'`들은 시간 영역(time domain)에서 높은 품질을 제공합니다.

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md), [Flip](Flip.md), `NominalFrameRate`
