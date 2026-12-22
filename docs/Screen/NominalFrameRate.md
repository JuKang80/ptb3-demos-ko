# Screen('NominalFrameRate')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-NominalFrameRate
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('NominalFrameRate')` 문서 전체 요약·재구성 (`FrameRate` 별칭, `mode = 0 / 1 / 2` 동작 및 반환 코드, GNU/Linux/X11 동적 **주사율(refresh rate)** 전환 시 FreeSync·일반 디스플레이·다중 모니터 제약사항, `GetFlipInterval`과의 차이). 단, Windows에서 `mode = 1` 호출 시 동작, `mode` 범위 외 값 또는 `mode = 2`에서 `reqFrameRate` 생략 시 처리, 드라이버 미보고 환경에서의 반환값은 원문 미기재(`미확인`).

## 개요

`Screen('NominalFrameRate')`는 컴퓨터의 비디오 드라이버가 보고하는 명목(nominal) 비디오 **주사율(refresh rate)**을 Hz 단위로 반환하거나 설정합니다. `'FrameRate'`는 `'NominalFrameRate'`의 별칭(alias)입니다.

```matlab
hz=Screen('NominalFrameRate', windowPtrOrScreenNumber [, mode=0][, reqFrameRate]);
```

## 인자 및 `mode`별 동작

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | (필수) | 대상 창 핸들 또는 화면 번호 |
| `mode` | `0` | `0`: 정수 반올림 조회 / `1`: 부동소수점 정밀도 조회(지원 OS) / `2`: **주사율(refresh rate)** 전환 시도(GNU/Linux/X11 전용) |
| `reqFrameRate` | (선택) | `mode = 2`에서 전환을 요청할 목표 **주사율(refresh rate)** (Hz) |
| `hz` | — | 조회되거나 새로 설정된 명목 **주사율(refresh rate)** (Hz), 또는 오류/실패 코드(`-1`, `0`) |

- **`mode = 0` (기본값)**: 운영체제가 보고한 명목 **주사율(refresh rate)**을 가장 가까운 정수(closest integral value)로 반올림해 반환합니다.
- **`mode = 1`**: 이를 지원하는 시스템(**macOS** 및 **Linux**)에서 정수로 반올림하지 않고 부동소수점 정밀도(floating point precision)로 **주사율(refresh rate)**을 반환합니다.
- **`mode = 2` (GNU/Linux/X11 전용)**: `reqFrameRate`를 함께 지정하면 `reqFrameRate` Hz에 가능한 한 가까운 **주사율(refresh rate)**로 빠르게 전환을 시도합니다.
  - 잘못된 설정은 거부되며 **`-1`**을 반환합니다.
  - **주사율(refresh rate)** 전환에 실패하면 **`0`**을 반환합니다.
  - Linux 외 운영체제에서는 실패 신호로 항상 **`0`**을 반환합니다.
  - 원문 그대로 프레임률 변경에 성공하면(`"On successfull framerate change"`) 새로 적용된 명목 **주사율(refresh rate)**을 배정밀도(`double` precision)로 반환합니다.
    - **[역주]** 원문에 `"successfull"`로 `l`이 하나 더 들어간 오타가 있습니다(정확한 표기는 `"successful"`).

## 동적 주사율 전환(`mode = 2`) 주의사항 (NOTE)

- **AMD + FreeSync 디스플레이**: AMD 그래픽 카드로 FreeSync 지원 디스플레이를 구동할 때 빠르고 거의 끊김 없는(almost seamless) 비디오 **주사율(refresh rate)** 전환이 가능합니다. `reqFrameRate`는 해당 디스플레이가 지원하는 FreeSync **주사율(refresh rate)** 범위 내에 있어야 하며, 범위를 벗어나면 조용히 실패(silently fail)할 수 있습니다.
- **기타 그래픽 카드 / 고정 주사율 디스플레이**: 동작할 수도 있고 동작하지 않을 수도 있으며, 동작하더라도 시간이 오래 걸리는 비디오 모드 설정(modesetting)이 발생해 화면이 최대 수 초간 검게 꺼질(go blank) 수 있습니다.
- **다중 디스플레이 제약**: 현재 제약사항으로, 다중 디스플레이 환경에서는 시각 자극 창이 주(primary) 비디오 출력 모니터의 표시 영역을 완전히 또는 적어도 대부분 덮어야 합니다. 그 주 모니터의 **주사율(refresh rate)**이 `Screen('Flip', ...)`의 **자극 시작 시점**(`stimulus onset time`) 스케줄링에 할당되기 때문입니다. 그렇지 않으면 매 비디오 갱신 주기마다 즉시 `Flip`하는 경우에만 신뢰할 수 있는 타이밍으로 동작합니다. 추가 배경과 설정 방법은 `help VRRSupport`를 참조합니다.

## 실제 측정 주사율과의 차이

하드웨어 제조 공차와 시스템 내 기타 노이즈 때문에 실제 모니터 갱신 간격은 이 함수가 반환하는 명목값과 약간 다를 수 있습니다. 실제 측정된 **주사율(refresh rate)** / `Flip` 간격을 확인하려면 `Screen('GetFlipInterval')`을 사용해야 합니다.

## 원문 미확인 사항

- Windows에서 `mode = 1`을 지정했을 때의 반환 동작(정수 반올림 여부 등): `미확인`
- `mode`에 `0`, `1`, `2` 외 값을 전달하거나 `mode = 2`에서 `reqFrameRate`를 생략했을 때의 처리: `미확인`
- 비디오 드라이버가 명목 **주사율(refresh rate)**을 보고하지 못하는 환경에서의 `mode = 0` / `1` 반환값: `미확인`

## 관련 함수

- `FrameRate`, `GetFlipInterval`
