# Screen('ConfigureDisplay')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-ConfigureDisplay
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('ConfigureDisplay')` 문서 전체 요약·재구성 (가상 화면의 개별 디스플레이 출력 설정 조회·변경 및 9개 `setting` 하위 모드 전체 설명). 단, `outputId` 인덱싱 기준, 일부 모드의 반환값 유무 및 `'Scanout'` 구조체의 정확한 읽기 필드명은 원문 미기재(`미확인`).

## 개요

`Screen('ConfigureDisplay')`는 가상 화면 `screenNumber`에 연결된 개별 디스플레이 출력 `outputId`의 설정(`setting`)을 조회하거나 변경합니다.

```matlab
oldSettings = Screen('ConfigureDisplay', setting, screenNumber, outputId [, newwidth][, newheight][, newHz][, newX][, newY]);
```

- **[역주]** 최상단 대표 시그니처는 `outputId`와 `'Scanout'` 인자 목록을 기준으로 표기되어 있으나, 아래 `'Dithering'`, `'RequestMinimumOutputPrecision'`, `'FineGrainedSwitchRefreshRate'` 등 일부 모드는 본문 예시처럼 각기 다른 인자 구성을 사용합니다.

## `setting`별 동작 및 인자

### 1. `'Brightness'` (화면 밝기 조회·설정)
- 연결된 디스플레이 장치의 밝기를 조회하거나 설정하고 이전 밝기 설정을 반환합니다. 많은 디스플레이·시스템에서는 지원되지 않습니다.
- **지원 여부 확인**: 밝기 값을 생략하고 호출하면 지원 시 원문 그대로 `>=` 밝기 값(`a >= brightness value`)을, 미지원 시 **`-1`**을 반환합니다.
  - **[역주]** 원문의 `"a >= brightness value"`에서 비교 기준 숫자(문맥상 `0` 또는 `0.0`)가 누락되어 있습니다.
- **범위 및 오류**: 밝기 값은 가장 어두움 **`0.0`**에서 가장 밝음 **`1.0`** 사이입니다. 미지원 시스템에서 밝기 설정을 시도하면 오류로 중단됩니다.

### 2. `'AutoBrightnessMode'` (자동 밝기 모드 설정)
- 지원 시스템에서 AutoBrightness 모드를 설정하지만, 원문 기준으로 **현재는 어느 환경에서도 동작하지 않습니다(`Doesn't work anywhere at the moment`)**.
- 새 모드를 지정하지 않고 호출하면 미지원 시 **`-1`**, 설정 가능으로 판단되면 **`2`**를 반환합니다.
- 미지원 시스템에서 설정을 시도하면 오류로 중단됩니다. 그 외에는 설정 시도를 확인하는 값 **`2`**를 반환하고 지정 모드 적용을 시도합니다.
  - **`1`**: AutoBrightness 활성화 시도
  - **`0`**: AutoBrightness 비활성화 시도
- 전환이 실제로 성공했는지, 또는 현재·이전 활성화 상태가 무엇인지에 대한 피드백은 제공되지 않습니다.

### 3. `'NumberOutputs'` (활성 출력 개수 조회)
- 지정한 `screenNumber`에 연결된 활성 개별 디스플레이 출력의 개수를 반환합니다.

### 4. `'Capture'` 및 `'Release'` (디스플레이 출력 독점 점유·해제)
- `'Capture'`는 `screenNumber`의 출력 `outputId`를 Psychtoolbox가 독점 사용하도록 점유하고, `'Release'`는 점유를 해제합니다.
- **자동 처리 및 수동 호출 금지 권고**: 전체 화면 **온스크린 창**을 열거나 닫을 때 자동으로 적용되므로 보통 직접 호출할 필요가 없으며, 잘못 호출하면 그래픽 오작동이나 화면·GUI 멈춤(freeze)이 발생해 MATLAB이나 Octave를 강제 종료해야만 제어권을 되찾을 수 있습니다.
- **주된 용도**: 원문 그대로 시각 자극 제시에 쓰이지 않는(즉, 전체 화면 **온스크린 창**으로 덮이지 않은, `ie., not covered ...`) 디스플레이의 모든 그래픽 연산·화면 갱신을 일시 차단해, 다른 실행 중인 앱이 그래픽 카드 자원을 차지하며 실험을 방해하지 못하게 막는 것입니다(`preventing them to take up`).
  - **[역주]** 원문에 `"ie.,"`(`i.e.,`의 첫 마침표 누락) 및 `"preventing them to take up"`(표준 어법은 `preventing them from taking up`)이 있습니다.
- 모든 OS·동작 모드에서 지원되지 않으며, 미지원 구성에서 호출하면 아무 작업 없이 조용히 반환합니다.

### 5. `'Dithering'` (디지털 디더링 제어)
- 지원 GPU에서 디지털 디스플레이 디더링을 제어합니다. 현재 **Linux 및 OSX의 AMD 그래픽 카드**에서만 지원됩니다.
- `screenNumber`에 연결된 모든 비디오 출력에 적용되며, 4번째 인자 `ditherEnable`로 동작을 결정합니다.
  - **`0`**: 디더링 비활성화
  - **`0`이 아닌 값**: Psychtoolbox가 이전에 비활성화했다면 디더링을 다시 활성화합니다(`was previous disabled`). 비활성화 상태가 아니었다면 해당 값을 디더링 제어 레지스터에 직접 기록해 설정을 수정합니다(구체적 값의 의미는 GPU·제조사별로 다르며 전문가 전용).
- 호출 예시: `Screen('ConfigureDisplay', 'Dithering', screenNumber, ditherEnable);`
- **[역주]** 원문에서 항목명 `'Dithering'` 뒤 콜론(`:`)이 누락되었고, `"previous disabled"`(부사 `previously` 오타) 및 구 OS 명칭 `"OSX"`(현 macOS)가 쓰였습니다.

### 6. `'RequestMinimumOutputPrecision'` (최소 출력 비트 깊이 요청)
- **Linux/X11** 환경의 X-Screen 비디오 신호에 대해 최소 출력 비트 깊이 `minBpc`를 요청합니다.
- 그래픽 카드, 케이블, 디스플레이 장치, 가용 메모리 대역폭 등 하드웨어 제약으로 요청보다 낮은 정밀도가 적용될 수 있어 결과를 보장하지 않으며, 드라이버에 대한 정중한 요청(polite request) 수준으로 동작합니다.
- 호출 예시: `Screen('ConfigureDisplay', 'RequestMinimumOutputPrecision', screenNumber, minBpc);`
- **[역주]** 원문에서 항목명 `'RequestMinimumOutputPrecision'` 뒤 콜론(`:`)이 누락되었고, 부정관사 `"a X-Screen"`(`an X-Screen`)이 쓰였습니다.

### 7. `'FineGrainedSwitchRefreshRate'` (미세 주사율 즉시 전환)
- 지정한 `screenNumber`의 출력 `outputId`에 대해 비디오 **주사율(refresh rate)**을 전환합니다.
- **Linux/X11**에서 시각적 끊김을 최소화하면서 아주 짧은 시간(예: 최대 **1회** 비디오 주사 주기 이내)에 **1 Hz 미만 단위**까지 미세하게 **주사율(refresh rate)**을 전환하려 시도합니다(`Allow for very fine-grained ...`).
- 원문 그대로 일부 그래픽 카드와 Linux 커널에서 가변 주사율(Variable Refresh Rate) 지원 디스플레이(`(FreeSync.`)를 구동할 때만 원활하게 동작합니다.
  - **[역주]** 원문에 주어·동사 수 불일치(`"Allow for"` → `Allows for`)가 있으며, 공식 웹 페이지의 링크 파싱 오류(`<a href="(FreeSync), [GSync](GSync), DP adaptive sync">(FreeSync</a>.`) 때문에 본문에는 `(FreeSync.`만 표시되고 닫는 괄호와 `GSync, DP adaptive sync` 문구가 잘려 있습니다.
- **다중 디스플레이 제약**: 시각 자극 창이 주(primary) 비디오 출력 모니터 영역을 전부 또는 대부분 덮고 있어야 합니다. 해당 모니터의 **주사율(refresh rate)**만 `Screen('Flip', ...)`의 **자극 시작 시점** 예약에 할당되기 때문이며, 그렇지 않으면 매 비디오 주사 주기마다 즉시 `Flip`하는 경우에만 신뢰할 수 있는 타이밍을 얻습니다. 추가 배경·설정 정보는 `help VRRSupport`를 참고합니다.
- **`2025`년 기준 지원 환경**: FreeSync 지원 AMD 그래픽 카드와 DisplayPort 연결 디스플레이 장치에서 동작합니다. 다른 그래픽 카드나 디스플레이(HDMI VRR 포함)에서는 빠르고 매끄러운 전환이 지원되지 않을 수 있습니다.
- 호출 예시: `actualHz = Screen('ConfigureDisplay', 'FineGrainedSwitchRefreshRate', screenNumber, outputId, requestedHz);`

### 8. `'ResetX11ScreenResources'` (X11 화면 리소스 재조회)
- `screenNumber`와 연결된 X-Screen의 `Screen` 내부 리소스 데이터 구조를 초기화하고 다시 조회합니다.
- 기본 동작은 **XWayland**에서 실행 중일 때만 수행되며, `outputId`를 **`1`**로 지정하면 일반 환경에서도 실행됩니다.
- `outputId`를 **`2`**로 설정하면 해당 `screenNumber`의 부분 갱신이 아니라 모든 디스플레이 리소스를 전면 재탐지하며, 원문은 이를 위험성이 더 크다는 의미의 관용 표현(`here be even more dragons!`)으로 경고합니다.

### 9. `'Scanout'` (스캔아웃 파라미터 조회·설정, Linux 전용)
- **Linux에서만 지원**되며, `screenNumber`의 출력 `outputId`에 대한 스캔아웃 설정을 조회하거나 변경하고 현재 설정이 담긴 구조체 `oldSettings`를 반환합니다. 유효하지 않거나 호환되지 않는 설정을 전달하면 오류가 발생합니다.
- **조회·설정 가능한 선택 파라미터**:
  - 디스플레이 해상도 `newwidth` × `newheight` 및 공칭 **주사율(refresh rate)** `newHz`
  - 패닝(panning) `('newX', 'newY')`: 프레임버퍼 내에서 디스플레이 좌상단 모서리의 위치
- **읽기 전용(Readonly) 속성**:
  - 연결된 디스플레이가 보고하는 물리 크기(mm 단위): `displayWidthMM` × `displayHeightMM`
  - 비디오 출력 이름: `name`
  - 비디오 출력 핸들: `outputHandle` (Linux/X11에서는 대응하는 RandR 비디오 출력의 숫자 XID)

## 원문 미확인 사항

- `outputId`의 번호 시작 기준(`0`부터인지 `1`부터인지) 및 `'NumberOutputs'` 호출 시 `outputId` 생략 가능 여부: `미확인`
- `'Brightness'`·`'AutoBrightnessMode'`에서 새 값을 지정해 호출할 때의 정확한 인자 순서 및 시그니처: `미확인`
- `'Capture'`, `'Release'`, `'Dithering'`, `'RequestMinimumOutputPrecision'`, `'ResetX11ScreenResources'` 호출 시 `oldSettings` 반환값 유무 및 형식: `미확인`
- `'Scanout'` 반환 구조체 `oldSettings`에서 `newwidth`·`newheight`·`newHz`·`newX`·`newY`에 대응하는 정확한 읽기 필드명: `미확인`

## 관련 함수

- `Screen('Resolutions')`, `Screen('Resolution')`
  - **[역주]** 원문 `See also` 목록 끝에 세미콜론(`;`)이 붙어 있습니다.
