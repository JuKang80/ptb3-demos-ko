# Screen('ConfigureDisplay') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-ConfigureDisplay
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('ConfigureDisplay') — 개별 디스플레이 출력 설정 조회·변경](../../docs/Screen/ConfigureDisplay.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldSettings = Screen('ConfigureDisplay', setting, screenNumber, outputId [, newwidth][, newheight][, newHz][, newX][, newY]);
```

화면 `'screenNumber'`의 디스플레이 출력 `'outputId'`에 대한 `'setting'`을 조회하거나 변경합니다.

이 함수를 사용하면 가상 화면(virtual screen)에 연결된 각 개별 디스플레이 출력을 구성할 수 있습니다.

선택적으로 해당 출력에 새 설정을 적용합니다.

하위 함수 매개변수 `'setting'`에 사용할 수 있는 값은 다음과 같습니다.

`'Brightness'`: 연결된 디스플레이 장치의 밝기를 반환하거나 설정합니다. 많은 디스플레이와 시스템에서는 이 기능을 지원하지 않습니다. 사용 중인 시스템이 밝기 조회 및 설정을 지원하는지 확인하려면, 밝기 값을 지정하지 않고 이 하위 함수를 호출합니다. 이 함수는 `0` 이상의 밝기 값을 반환하거나, 시스템이 밝기 제어를 지원하지 않는 경우 `-1`을 반환합니다. 밝기 제어를 지원하지 않는 시스템에서 밝기를 설정하려고 시도하면 이 함수는 오류와 함께 중단됩니다. 밝기 값은 가장 어두운 `0.0`부터 가장 밝은 `1.0`까지의 범위입니다. 이전 밝기 설정을 반환합니다.

`'AutoBrightnessMode'`: 지원되는 시스템에서 AutoBrightness 모드를 설정합니다. 현재는 어느 환경에서도 동작하지 않습니다. 새 모드를 지정하지 않고 이 함수를 호출하면, 시스템에서 AutoBrightness 설정을 지원하지 않는 경우 `-1`을 반환하며, 그렇지 않으면 AutoBrightness 설정이 가능할 것임을 확인하는 값 `2`를 반환합니다.

AutoBrightness를 지원하지 않는 시스템에서 이를 설정하려고 시도하면 이 함수는 오류와 함께 중단됩니다. 그렇지 않으면 AutoBrightness 모드 설정을 시도했음을 확인하는 값 `2`를 반환한 뒤, 지정한 모드 설정을 시도합니다. 모드 `1`은 지정한 출력에서 AutoBrightness를 활성화하려고 시도하며, 모드 `0`은 비활성화하려고 시도합니다. AutoBrightness 전환이 실제로 성공했는지, 또는 AutoBrightness의 현재·이전 활성화 상태가 무엇인지에 대한 피드백은 제공되지 않는다는 점에 유의하십시오.

`'NumberOutputs'`: 지정한 화면 `'screenNumber'`에 연결된 활성 개별 디스플레이 출력의 개수를 반환합니다.

`'Capture'`: 화면 `'screenNumber'`의 출력 `'outputId'`를 Psychtoolbox 전용으로 독점 점유(capture)합니다.

`'Release'`: 화면 `'screenNumber'`의 출력 `'outputId'`에 대한 Psychtoolbox의 독점 점유를 해제(release)합니다.

`'Capture'`와 `'Release'`는 디스플레이에 전체 화면 온스크린 창을 열거나 닫을 때마다 필요에 따라 해당 디스플레이 출력에 자동으로 적용됩니다. 일반적으로 사용자가 이 함수들을 직접 호출할 필요는 없으며, 실제로 직접 호출하지 않는 것이 좋습니다. 이 함수들을 잘못 사용하면 그래픽 오작동이 발생하거나 디스플레이 또는 GUI가 멈춰서, 디스플레이 제어권을 되찾기 위한 최후의 수단으로 MATLAB이나 Octave를 강제 종료해야 할 수 있기 때문입니다.

이 기능들의 주된 목적은 시각 자극 제시용으로 사용되지 않는 디스플레이(즉, 전체 화면 온스크린 창으로 덮여 있지 않은 디스플레이)에서 모든 그래픽 연산이나 디스플레이 업데이트를 일시적으로 차단하는 것입니다. 이를 통해 실행 중인 다른 애플리케이션이 그래픽 카드의 귀중한 리소스를 점유하여 실험 스크립트에 간섭하는 일을 방지합니다. 디스플레이 캡처는 모든 운영체제와 모든 동작 모드에서 지원되는 것은 아닙니다. 지원되지 않는 구성에서 호출되면 조용히 반환하며 아무 작업도 수행하지 않습니다.

`'Dithering'`: 지원되는 GPU에서 디지털 디스플레이 디더링(dithering)을 제어합니다. 현재 Linux와 OSX의 AMD 그래픽 카드에서만 지원됩니다. `'screenNumber'`는 화면 `'screenNumber'`에 연결된 모든 비디오 출력에 해당 설정을 적용합니다. 다음 설정은 `'ditherEnable'` 플래그입니다. 값이 `0`이면 디더링을 비활성화합니다. `0`이 아닌 값을 지정하면 Psychtoolbox에 의해 이전에 비활성화되었던 디더링을 다시 활성화합니다. 디더링이 비활성화되어 있지 않았다면, 대신 지정한 값이 디더 제어 레지스터(dither control register)에 직접 기록되어 디더링 설정을 변경합니다. 특정 값의 의미는 GPU와 제조사에 따라 다르며 전문가에게만 유용합니다.

호출 예시:

```matlab
Screen('ConfigureDisplay', 'Dithering', screenNumber, ditherEnable);
```

`'RequestMinimumOutputPrecision'`: Linux/X11 환경의 X-Screen에서 비디오 신호에 대한 특정 최소 출력 비트 깊이 `'minBpc'`를 요청하려고 시도합니다. 현재 Linux/X11에서만 지원되며, 그래픽 카드·케이블·디스플레이 장치·가용 메모리 대역폭 등의 다양한 하드웨어 제약으로 인해 요청한 것보다 낮은 정밀도로 동작할 수 있으므로 요청한 최소 정밀도가 보장되지는 않습니다. 결국 이는 그래픽 드라이버에 대한 정중한 요청일 뿐입니다.

호출 예시:

```matlab
Screen('ConfigureDisplay', 'RequestMinimumOutputPrecision', screenNumber, minBpc);
```

`'FineGrainedSwitchRefreshRate'`: 화면 `'screenNumber'`의 지정한 출력 `'outputId'`에 대한 비디오 주사율(refresh rate)을 전환합니다.

Linux/X11에서 이 함수는 시각적 끊김이 전혀 없거나 최소한만 발생하도록 아주 짧은 시간(예: 최대 1 비디오 리프레시 주기 이내) 안에 출력의 비디오 주사율을 매끄럽게 전환하려고 시도합니다. 1 Hz 미만의 소수 단위 등 매우 세밀한 주사율 선택을 허용합니다. 이는 일반적으로 Variable Refresh Rate 지원 디스플레이(FreeSync, GSync, DP adaptive sync)를 구동하는 일부 그래픽 카드와 Linux 커널 조합에서만 잘 동작합니다.

현재 한 가지 제약이 있는데, 다중 디스플레이 구성에서는 시각 자극용 창이 주 비디오 출력(primary video output) 모니터의 디스플레이 영역을 완전히 또는 적어도 대부분 덮고 있어야 합니다. 오직 해당 모니터의 주사율만이 `Screen('Flip', ...)`의 자극 제시 시각 스케줄링에 할당되기 때문입니다. 그렇지 않으면 매 비디오 리프레시 주기의 즉시 플립(immediate flip)만 신뢰할 수 있는 타이밍으로 동작합니다. 추가 배경 지식과 설정 정보는 `help VRRSupport`를 참고하십시오.

2025년 기준으로 이 기능은 FreeSync를 지원하는 AMD 그래픽 카드와 DisplayPort로 연결된 디스플레이 장치에서 동작합니다. 다른 그래픽 카드나 디스플레이 장치(HDMI VRR 포함!)에서는 빠르고 매끄러운 전환이 허용되지 않을 수 있습니다.

호출 예시:

```matlab
actualHz = Screen('ConfigureDisplay', 'FineGrainedSwitchRefreshRate', screenNumber, outputId, requestedHz);
```

`'ResetX11ScreenResources'`: `'screenNumber'`와 연결된 X-Screen과 관련된 `Screen` 내부 리소스 데이터 구조를 초기화하고 다시 조회합니다. 기본적으로 이는 XWayland 환경에서 실행 중일 때만 수행되며, 옵션 `'outputId'`를 `1`로 설정하면 일반 환경에서도 수행됩니다. `2`로 설정하면 지정한 `'screenNumber'`에 대한 부분 업데이트에 그치지 않고 모든 디스플레이 리소스를 전면 재탐지합니다 — 이 옵션은 훨씬 더 위험하므로 각별히 주의해야 합니다!

`'Scanout'`: 화면 `'screenNumber'`의 지정한 출력 `'outputId'`에 대한 스캔아웃(scanout) 매개변수를 조회하거나 설정합니다. 해당 출력의 현재 설정을 담은 구조체 `'oldSettings'`를 반환합니다. Linux에서만 지원됩니다.

다음의 선택적 매개변수를 반환하고 입력으로 받습니다.

- 디스플레이 해상도 `"newwidth"` × `"newheight"`, 그리고 공칭 주사율 `"newHz"`.
- 패닝(Panning) `('newX', 'newY')` — 프레임버퍼 내에서 디스플레이 좌측 상단 모서리의 위치.

읽기 전용 속성:

- 연결된 디스플레이가 보고하는 밀리미터 단위 디스플레이 크기 `"displayWidthMM"` × `"displayHeightMM"`.
- 비디오 출력 이름 `"name"`.
- 비디오 출력 핸들 `"outputHandle"`. Linux/X11에서는 연결된 RandR 비디오 출력의 숫자형 XID입니다.

유효하지 않거나 호환되지 않는 설정을 전달하면 오류가 발생합니다.

### 관련 항목 (See also)

`Screen('Resolutions')`, `Screen('Resolution')`
