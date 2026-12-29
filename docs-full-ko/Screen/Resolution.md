# Screen('Resolution') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-Resolution
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('Resolution') — 화면 해상도·주사율 조회 및 변경](../../docs/Screen/Resolution.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldResolution=Screen('Resolution', screenNumber [, newwidth][, newheight][, newHz][, newPixelSize][, specialMode]);
```

화면 `"screenNumber"`의 디스플레이 설정을 조회하거나 변경합니다.

현재 화면 해상도, 주사율(refresh rate), 픽셀 깊이(pixel depth) 설정이 담긴 구조체 `"oldResolutions"`를 반환합니다. 선택적으로 화면 해상도 `"newwidth"` × `"newheight"`, 주사율 `"newHz"`, 프레임버퍼 픽셀 깊이 `"newPixelSize"`에 대한 새 설정을 적용합니다. 유효하지 않거나 호환되지 않는 설정을 전달하면 오류가 발생합니다. 특히 색 깊이 `"newPixelSize"`는 일반적으로 기본값인 32 bpp 또는 24 bpp 외의 다른 값으로 설정하지 않는 것이 좋으며, 가급적 그대로 두는 것이 최선입니다. 다른 설정은 일부 시스템에서 알파 블렌딩(alpha-blending)을 저해할 수 있으며, 16 bpp 설정은 알파 블렌딩을 비활성화하고 색상 해상도를 채널당 5비트로 크게 낮춥니다. 8 bpp 설정은 MacOS/X에서 전혀 지원되지 않으며 다른 모든 시스템에서도 아티팩트를 유발합니다. CLUT 애니메이션을 사용할 때에도 32 bpp 크기를 사용하십시오. 이 함수는 모든 MS-Windows 환경에서 동작하지 않을 수 있으며 환경에 따라 결과가 다를 수 있습니다.

클래식 X-Server를 사용하는 Linux/X11에서는 단일 디스플레이 구성이거나 X-Screen당 디스플레이가 하나인 다중 X-Screen 구성에서만 이 함수가 일반적인 의미의 디스플레이 설정 전환을 수행합니다. X-Screen당 여러 디스플레이가 연결된 구성에서는 이 함수가 프레임버퍼의 전체 크기(즉, `'newwidth'`와 `'newheight'`)만 변경하며 나머지 매개변수는 별도 알림 없이 무시됩니다. 연결된 디스플레이에서 실제로 표시할 수 있는 크기보다 더 큰 X-Screen과 전체 화면 온스크린 창을 생성할 수 있으며, 동작 방식을 잘 이해하고 있다면 몇 가지 흥미로운 특수 기법에 활용할 수 있지만 상당한 혼란을 유발할 수도 있습니다. 이 함수는 단일 디스플레이 구성이나 (`Screen('Screens')`에 나열되는) 각 X-Screen마다 하나의 디스플레이가 할당된 구성에서 사용하는 것을 권장합니다. X-Screen당 여러 디스플레이가 연결된 Linux/X11 구성에서는 대신 `Screen('ConfigureDisplay')` 함수를 통해 해상도, 비디오 주사율, 패닝(panning) 등 각 개별 디스플레이의 비디오 설정을 조회하고 변경할 수 있습니다. 이를 통해 모든 디스플레이의 합산 해상도보다 더 큰 프레임버퍼를 두고 그 일부만 표시하거나, 모든 물리 디스플레이의 상대적 위치를 변경하거나, "미러 모드(mirror modes)", "좌우 나란히(side by side)", "상하 배치(on top of each other)" 디스플레이 구성을 설정하는 등 더 높은 유연성을 얻을 수 있습니다.

스크립트가 모든 창을 닫고 종료되거나 오류가 발생해 종료되면, Psychtoolbox는 디스플레이 제어판에서 설정된 시스템 디스플레이 해상도로 자동 복원합니다. `quit` 명령으로 MATLAB을 종료할 때도 시스템 기본 설정이 복원됩니다. 다중 디스플레이 Linux 구성에서는 디스플레이 설정이 자동으로 복원되지 않습니다. 또한 온스크린 창을 한 번도 열었다가 닫지 않고 이 명령만 호출한 경우에는 Psychtoolbox가 디스플레이 설정을 자동으로 복원하지 않습니다.

지원되는 모든 디스플레이 설정 조합 목록은 `Screen('Resolutions')` 명령으로 조회할 수 있습니다. `"specialMode"`는 자신이 무엇을 하는지 정확히 알지 못하는 한 건드려서는 안 되는 플래그이며, 그 때문에 이 문서에서도 용도를 설명하지 않습니다.

### 관련 항목 (See also)

[Screen('Resolutions')](Resolutions.md)
