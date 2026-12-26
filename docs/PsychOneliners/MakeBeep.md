# MakeBeep

- **원문 URL**: https://psychtoolbox.org/docs/MakeBeep
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 주파수·길이·샘플링 레이트 매개변수 및 기본 사용 예시)

## 개요

`MakeBeep`은 지정한 주파수(`freq`, Hz)와 지속 시간(`duration`, 초)의 순음(pure tone) 비프음 파형 배열을 생성하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/MakeBeep.m`)

```matlab
[beep, samplingRate] = MakeBeep(freq, duration, [samplingRate])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `freq` | 입력 | 생성할 순음의 주파수(단위: Hz) |
| `duration` | 입력 | 생성할 소리의 지속 시간(단위: 초) |
| `samplingRate` | 선택 입력 / 반환 | 샘플링 주파수(Hz). 생략하면 기본값으로 `Snd('DefaultRate')`가 사용되며, 실제 사용된 샘플링 레이트가 두 번째 출력 인자로 반환됩니다. |
| `beep` | 반환 | `Snd` 등에서 재생할 수 있는 순음 파형 배열 |

## 사용 예시

```matlab
beep = MakeBeep(freq, duration);
Snd('Open');
% ... 다른 작업 수행 ...
Snd('Play', beep);
```

- **[역주]** 공식 원문 예시는 간편 재생 함수인 `Snd`와 함께 사용하는 방식을 보여 주지만, 밀리초 이하의 정밀한 청각 자극 타이밍이 필요한 현대 PTB-3 실험에서는 `MakeBeep`으로 생성한 파형 배열을 `PsychPortAudio('FillBuffer', ...)`에 넣어 재생하는 것이 권장됩니다. 이때 `PsychPortAudio` 장치의 실제 샘플링 레이트를 `MakeBeep`의 세 번째 인자로 일치시켜 전달해야 음높이와 길이가 정확합니다.

## 관련 함수

- `Snd`, `Beeper`, `PsychPortAudio('FillBuffer')`, `PsychPortAudio('Open')`
