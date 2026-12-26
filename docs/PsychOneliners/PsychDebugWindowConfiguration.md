# PsychDebugWindowConfiguration

- **원문 URL**: https://psychtoolbox.org/docs/PsychDebugWindowConfiguration
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 활성화·비활성화 절차, 투명도·마우스 통과 옵션, 타이밍 정확도 및 OS 제약사항)

## 개요

`PsychDebugWindowConfiguration`은 단일 모니터 환경에서 실험 스크립트를 쉽게 디버깅할 수 있도록 Psychtoolbox 온스크린 창을 반투명 모드로 전환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/PsychDebugWindowConfiguration.m`)

```matlab
PsychDebugWindowConfiguration([opaqueForHID=0], [opacity=0.5])
```

## 활성화 및 비활성화 방법

- **활성화**: 반드시 `Screen('OpenWindow', ...)`를 호출하기 **전에** `PsychDebugWindowConfiguration`을 호출해야 합니다.
- **비활성화**: MATLAB/Octave 명령 창에서 `clear Screen` 또는 `clear all`을 실행합니다.

## 매개변수

| 이름 | 기본값 | 설명 |
|---|---|---|
| `opaqueForHID` | `0` | `0`이면 마우스 클릭 등이 반투명 창을 통과해 뒤쪽 GUI 창으로 전달됩니다. `0`이 아닌 양수 값이면 온스크린 창이 마우스 포인터에 대해 불투명하게 동작해 클릭이 뒤쪽 GUI로 통과하지 않습니다. **`-1`로 설정하면 투명도만 다시 끄되, 모든 타이밍 테스트와 타임스탬프 측정 비활성화 상태는 유지**합니다. |
| `opacity` | `0.5` | 온스크린 창의 불투명도(`0.0`~`1.0`, 즉 0%~100%). 기본값 `0.5`는 50% 불투명(50% 투명) 상태입니다. |

## 중요 주의사항

- **실제 실험 및 타이밍 테스트 사용 금지**: 이 모드에서는 **자극 시작 시점(stimulus onset) 타이밍과 타임스탬프가 부정확해지고 그래픽 성능이 저하**됩니다. 개발·디버깅 용도로만 사용해야 합니다.
- **합성 창 관리자(compositing window manager) 필요**: Windows Vista/7/8 이상, macOS(원문 `MacOS/X`), 그리고 KDE·GNOME-2/3·Compiz·Unity 등 합성 데스크톱이 활성화된 대부분의 GNU/Linux 배포판에서만 정상적으로 동작합니다.
- **입력 장치 동작 제한**: 조건에 따라 키보드·마우스 입력이 Psychtoolbox 쪽이나 다른 실행 중인 애플리케이션 쪽에서 예상대로 동작하지 않을 수 있습니다.
- **[역주]** 원문 마지막 문단에 `"it may by impaired"`라는 오타(`"it may be impaired"`)와 구형 OS/데스크톱 명칭(`MacOS/X`, `Windows Vista`, `Compiz`, `Unity`)이 남아 있습니다.

## 관련 함수

- `Screen('OpenWindow')`, `Screen('Preference')`, `sca`
