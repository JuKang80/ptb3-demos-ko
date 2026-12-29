# Screen('NominalFrameRate') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-NominalFrameRate
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('NominalFrameRate') — 명목 주사율(Hz) 조회 및 전환](../../docs/Screen/NominalFrameRate.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
hz=Screen('NominalFrameRate', windowPtrOrScreenNumber [, mode=0][, reqFrameRate]);
```

컴퓨터의 비디오 드라이버가 보고하는 명목(nominal) 비디오 프레임률(Hz)을 반환하거나 설정합니다.

`'FrameRate'`는 `'NominalFrameRate'`의 별칭입니다. 기본적으로 이 함수는 운영체제가 보고하는 명목 프레임률을 가장 가까운 정수 값으로 반올림하여 반환합니다. 선택적 `'mode'` 플래그를 `1`로 설정하면 이를 지원하는 시스템(macOS 및 Linux)에서 가장 가까운 정수로 반올림하지 않고 부동소수점 정밀도로 프레임률을 반환합니다.

GNU/Linux/X11 전용: `'mode'` 플래그를 `2`로 설정하고 `'reqFrameRate'`를 지정하면 `Screen`은 `'reqFrameRate'` Hz에 가능한 한 가까운 프레임률로 빠르게 전환을 시도합니다. 유효하지 않은 설정은 거부되며 `-1`을 반환합니다. 실패 시에는 주사율을 전환할 수 없음을 알리기 위해 `0`이 반환됩니다. Linux 외의 시스템에서는 실패를 알리기 위해 항상 `0`이 반환됩니다. 프레임률 변경에 성공하면 새로 적용된 명목 프레임률이 배정밀도(`double`)로 반환됩니다.

참고(NOTE): 이 함수는 FreeSync 지원 디스플레이 장치를 구동하는 AMD 그래픽 카드에서 빠르고 거의 끊김 없는 비디오 주사율 전환을 가능하게 합니다. `'reqFrameRate'`는 디스플레이 장치가 지원하는 FreeSync 주사율 범위 내에 있어야 하며, 그렇지 않으면 별도 경고 없이 실패할 수 있습니다. 다른 그래픽 카드나 일반 고정 주사율 디스플레이에서는 동작할 수도 있고 동작하지 않을 수도 있으며, 동작하더라도 시간이 오래 걸리는 비디오 모드 설정(modesetting) 작업이 발생하여 최대 수 초 동안 화면이 검게 꺼질 수 있습니다.

현재의 한 가지 제한 사항은 다중 디스플레이 환경에서 시각 자극 창이 주 비디오 출력 모니터(primary video output monitor)의 디스플레이 영역을 완전히 또는 적어도 대부분 덮고 있어야 한다는 점입니다. `Screen('Flip', ...)`의 자극 제시 시각 스케줄링에 바로 그 모니터의 주사율이 할당되기 때문입니다. 그렇지 않으면 매 비디오 주사 주기마다 즉시 플립(immediate flip)하는 경우에만 신뢰할 수 있는 타이밍으로 동작합니다. 추가 배경 설명 및 설정 정보는 `'help VRRSupport'`를 참고하십시오.

제조 공차(manufacturing tolerances) 및 시스템 내 기타 노이즈 때문에 실제 모니터 주사 간격(refresh interval)은 이 함수가 반환하는 명목 값과 약간 다를 수 있습니다. 실제로 측정된 프레임률을 조회하려면 대신 `Screen('GetFlipInterval')`을 사용하십시오.

### 관련 항목 (See also)

[FrameRate](FrameRate.md), [GetFlipInterval](GetFlipInterval.md)
