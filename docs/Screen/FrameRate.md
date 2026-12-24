# Screen('FrameRate')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FrameRate
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('FrameRate')` 문서 전체 요약·재구성 (`NominalFrameRate` 별칭 관계, `mode` `0`·`1`·`2`별 조회·전환 동작 및 반환 코드, GNU/Linux/X11 FreeSync 전환 주의사항, 다중 디스플레이 제약, 실측 간격 조회용 `GetFlipInterval` 비교). 단, 미지원 OS에서의 `mode = 1` 반환값, `mode` 범위 외 입력 처리, Wayland 환경 지원 여부는 원문 미기재(`미확인`).

## 개요

`Screen('FrameRate')`는 `Screen('NominalFrameRate')`의 **별칭(alias)**으로, 컴퓨터 비디오 드라이버가 보고하는 공칭(nominal) 비디오 프레임 레이트(Hz 단위 **주사율(refresh rate)**)를 조회하거나, 지원 환경에서 전환을 시도합니다.

```matlab
hz=Screen('NominalFrameRate', windowPtrOrScreenNumber [, mode=0][, reqFrameRate]);
```

- **[역주]** 공식 문서 제목은 `Screen('FrameRate')`이지만 시그니처에는 원 이름인 `Screen('NominalFrameRate', ...)`가 표기되어 있습니다(본문에서 `'FrameRate'`가 `'NominalFrameRate'`의 별칭임을 명시). 또한 문서 전반에 `"frame rate"`와 `"framerate"` 띄어쓰기가 혼용되어 있습니다.

## 인자 및 모드별 동작

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | (필수) | 공칭 **주사율(refresh rate)**을 조회하거나 변경할 대상 창 핸들 또는 화면 번호 |
| `mode` | `0` | `0`: 정수 반올림 조회, `1`: 부동소수점 정밀도 조회, `2`: `reqFrameRate`로 전환 시도(GNU/Linux/X11 전용) |
| `reqFrameRate` | (선택, `mode = 2`에서 사용) | 전환을 요청할 목표 **주사율(refresh rate)**(Hz) |
| `hz` | — | 조회된 공칭 **주사율(refresh rate)**(Hz), 전환 성공 시 변경된 공칭 값(배정밀도), 잘못된 설정 시 `-1`, 전환 실패 시 `0` |

- **`mode = 0` (기본값)**: 운영체제가 보고한 공칭 프레임 레이트를 가장 가까운 정수로 반올림해 반환합니다.
- **`mode = 1`**: 부동소수점 조회를 지원하는 시스템(`macOS`와 `Linux`)에서 정수 반올림 없이 부동소수점 정밀도로 공칭 프레임 레이트를 반환합니다.
- **`mode = 2` (GNU/Linux/X11 전용)**: `reqFrameRate`를 함께 지정하면 `Screen`이 `reqFrameRate` Hz에 가능한 한 가까운 프레임 레이트로 빠르게 전환을 시도합니다.
  - 잘못된 설정은 거부되며 **`-1`**을 반환합니다.
  - 원문 그대로 전환 실패 시 갱신 전환 불가를 알리는 **`0`**을 반환합니다(`"On failure, 0 is returned to signal inability to switch refresh."`). Linux 이외의 시스템에서는 항상 **`0`**을 반환합니다.
    - **[역주]** 원문 `"switch refresh."`는 `"switch refresh rate."`에서 `"rate"`가 생략된 축약 표기입니다.
  - 원문 그대로 전환 성공 시(`"On successfull framerate change"`) 변경된 새 공칭 프레임 레이트를 배정밀도(double precision)로 반환합니다.
    - **[역주]** 원문에 `"successfull"`(철자 오류; 올바른 표기는 `"successful"`)이 쓰였습니다.

## `mode = 2` 전환·FreeSync·다중 디스플레이 제약

- **AMD + FreeSync 디스플레이**: AMD 그래픽 카드로 FreeSync 지원 디스플레이를 구동할 때 빠르고 거의 끊김 없는 **주사율(refresh rate)** 전환이 가능합니다. 단, `reqFrameRate`는 해당 디스플레이가 지원하는 FreeSync **주사율(refresh rate)** 범위 안이어야 하며, 범위를 벗어나면 오류 알림 없이 조용히 실패(silently fail)할 수 있습니다.
- **기타 GPU 또는 고정 주사율 디스플레이**: 다른 그래픽 카드나 일반 고정 **주사율(refresh rate)** 디스플레이에서는 동작할 수도 있고 동작하지 않을 수도 있으며, 동작하더라도 시간이 오래 걸리는 비디오 모드 설정(modesetting)이 일어나 화면이 최대 수 초간 검게 꺼질 수 있습니다.
- **다중 디스플레이 제약**: 현재 다중 디스플레이 구성에서는 시각 자극 창이 **기본(primary) 비디오 출력 모니터**의 화면 영역을 완전히 또는 최소한 대부분 덮고 있어야 합니다. 해당 모니터의 **주사율(refresh rate)**이 `Screen('Flip', ...)`의 **자극 시작 시점** 예약에 할당되기 때문이며, 그렇지 않으면 매 비디오 갱신 주기마다 즉시 수행하는 `Flip`만 신뢰할 수 있는 타이밍으로 동작합니다. 추가 배경과 설정 방법은 `help VRRSupport`를 참고합니다.

## 공칭 값과 실측 값의 차이

제조 공차(manufacturing tolerances)와 시스템 내 기타 노이즈 때문에 실제 모니터 갱신 간격은 이 함수가 반환하는 공칭 값과 약간 다를 수 있습니다. 원문은 실제 측정된 프레임 레이트를 조회하려면 대신 `Screen('GetFlipInterval')`을 사용하라고 안내합니다.

- **[역주]** 원문은 `"To query the real, measured framerate use Screen('GetFlipInterval') instead."`라고 서술하지만, `Screen('GetFlipInterval')`은 초당 프레임 수(Hz) 자체가 아니라 실제 `Flip` 간격(초, **주사율(refresh rate)**의 역수)을 반환합니다. 실측 주사율(Hz)이 필요하다면 반환된 간격의 역수(`1 / ifi`)로 환산해야 합니다.

## 원문 미확인 사항

- `mode = 1`을 미지원 OS(예: Windows)에서 호출했을 때의 반환값(정수 반올림 값인지 `0`인지 여부): `미확인`
- `mode`에 `0`, `1`, `2` 이외의 값을 전달하거나 `mode = 2`에서 `reqFrameRate`를 생략했을 때의 동작: `미확인`
- Wayland 등 X11이 아닌 Linux 디스플레이 서버에서의 `mode = 2` 지원 여부(원문은 `GNU/Linux/X11 only`로만 기재): `미확인`
- `windowPtrOrScreenNumber`에 오프스크린 창이나 **텍스처** 핸들을 전달했을 때의 동작: `미확인`

## 관련 함수

- `FrameRate` *(원문 `See also`에 `NominalFrameRate` 대신 자기 자신이 포함됨)*
- `GetFlipInterval`
