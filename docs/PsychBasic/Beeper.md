# Beeper

- **원문 URL**: https://psychtoolbox.org/docs/Beeper
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Beeper` 문서 전체 요약·재구성 (함수 시그니처, 주파수·볼륨·지속시간 기본값, `Snd` 내부 의존성과 `PsychPortAudio` 병행 사용 시 `pahandle` 공유 안내, 함수명 유래 및 원문 변경 이력). 단, `'high'`/`'med'`/`'low'` 문자열에 매핑되는 정확한 주파수(Hz), 인자 없는 호출 허용 여부, 생성 파형 세부 사항 및 범위 초과 볼륨 처리 방식은 원문 미기재(`미확인`).

## 개요

`Beeper`는 간단한 비프음(beep sound)을 재생하는 함수입니다. 기본 설정은 **400 Hz**, 지속 시간 **0.15초**(`.15 sec`), 볼륨 **0.4**입니다. (공식 경로: `Psychtoolbox/PsychBasic/Beeper.m`)

```matlab
Beeper(frequency, [fVolume], [durationSec])
```

- MATLAB 6에 이미 `beep`이라는 내장 함수가 존재하기 때문에 충돌을 피하려고 `Beeper`라는 이름을 붙였습니다.
- **[역주]** 원문 상단 시그니처는 `function Beeper(frequency, [fVolume], [durationSec]);` 형태로 함수 선언문이 그대로 노출되어 있으며, `frequency`에는 대괄호가 없지만 바로 아래 문장에서는 기본값이 `400 Hz`라고 안내해 필수/선택 표기가 다소 어긋납니다.

## 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `frequency` | `400` Hz | 재생할 주파수(Hz) 숫자 또는 문자열 `'high'`, `'med'`, `'low'` |
| `fVolume` | `0.4` (선택) | `0`–`1` 범위로 정규화된 볼륨. **경고**: `1`은 최대 볼륨이며 매우 클 수 있음 |
| `durationSec` | `0.15`초 (선택) | 비프음 재생 지속 시간(초) |

## `PsychPortAudio`와의 병행 사용 주의사항

- `Beeper()`는 내부적으로 `Snd()`를 호출합니다.
- `Beeper()`(즉, `Snd()`)를 `PsychPortAudio`와 동시에 사용하려면 `"help Snd"`에 안내된 `pahandle` 공유 방법, 특히 **`Snd('Open', pahandle, 1)`** 호출 방식을 반드시 확인하고 적용해야 합니다.
- **[역주]** 원문 `"If you want to use Beeper() - and therefore Snd() in parallel with PsychPortAudio"`에서 삽입구(`- and therefore Snd() -`)의 닫는 대시가 누락되어 있습니다.

## 원문 기재 변경 이력 요약

- **2006-02-15 (`cburns`)**: `fVolume` 인자 추가 및 인자 순서 변경.
- **2006-02-02 (`cburns`)**: 기존 최대 볼륨(`soundsc()`)에서 시스템 볼륨에 맞게 크기를 낮추고 `sound()`로 전환한 뒤, `sound()` 함수의 지연 문제 때문에 즉시 반환하는 `Snd` 함수 사용으로 변경.
- **12/2/00 (`Backus`)**: 최초 버전 작성.
- **[역주]** 원문 변경 이력에 다음 오기·비표준 표기가 있습니다: (1) `"off it's mount!"`는 소유격 `its`의 오기입니다. (2) `"PsychToolbox"`는 공식 표기 `Psychtoolbox`(소문자 `t`)와 다릅니다. (3) `"Were experiencing delays with sound function"`은 주어(`We`)와 관사(`the`)가 생략된 메모체 문장입니다.

## 원문 미확인 사항

- `frequency`에 `'high'`, `'med'`, `'low'` 문자열을 전달했을 때 각각 매핑되는 정확한 주파수(Hz) 값: `미확인`
- 인자 없이 `Beeper()`만 호출했을 때 `frequency`가 기본값 `400` Hz로 동작하는지 여부: `미확인`
- 생성되는 비프음의 파형(사인파 여부, 페이드 인/아웃 적용 여부, 샘플레이트) 및 `fVolume`이 `0`–`1` 범위를 벗어날 때의 동작: `미확인`

## 관련 함수

- 원문 하단에 별도 `See also` 섹션은 기재되어 있지 않습니다(`미확인`). (본문에서 `Snd`, `PsychPortAudio` 언급)
