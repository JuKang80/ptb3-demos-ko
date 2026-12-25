# VideoRefreshFromMeasurement

- **원문 URL**: https://psychtoolbox.org/docs/VideoRefreshFromMeasurement
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `VideoRefreshFromMeasurement` 문서 전체 요약·재구성 (함수 시그니처, 인자 및 기본값 `samples=600`, 초 단위 리프레시 간격 반환, macOS 저수준 수직 귀선(vertical retrace) 인터럽트 → 빔 위치 측정 → `Screen('GetFlipInterval')` 3단계 폴백 보정 전략). 단, Linux·Windows에서의 초기 단계 분기 방식, 각 폴백 경로별 `samples` 반영 방식 및 허용 범위, 잘못된 창 핸들 입력 시 동작은 원문 미기재(`미확인`).

## 개요

`VideoRefreshFromMeasurement`는 **온스크린 창**이 표시되는 디스플레이의 비디오 리프레시 간격(refresh interval, 즉 **주사율(refresh rate)**의 역수인 프레임 지속 시간)을 가능한 한 견고하고 정확하게 측정하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/VideoRefreshFromMeasurement.m`)

```matlab
ifi = VideoRefreshFromMeasurement(window [, samples=600]);
```

- 측정된 리프레시 지속 시간(`ifi`)을 **초(seconds)** 단위로 반환합니다.
- 원문 그대로 첫 문장은 `"Measure video refresh interval for onscreen windows display with a method that is supposed to be as robust and accurate as possible."`로 기술되어 있습니다.
- **[역주]** 원문 `"for onscreen windows display"`에서 소유격 아포스트로피가 누락되어 있습니다(`onscreen window's display`가 맞습니다).

## 인자 및 반환값

| 항목 | 구분 / 기본값 | 설명 |
|---|---|---|
| `window` | 입력 (필수) | 대응하는 디스플레이를 측정할 **온스크린 창** 핸들 |
| `samples` | 입력 (선택, 기본값 `600`) | 측정에 반영할 리프레시 샘플 수 |
| `ifi` | 반환값 | 추정된 비디오 리프레시 지속 시간(초 단위) |

## 계층적 보정 전략 (Fallback 순서)

이 루틴은 여러 보정 전략 중 더 정확한 방식을 우선 시도하고, 시스템이 해당 방식을 지원하지 않으면 덜 정확한 방식으로 순차 폴백(fallback)합니다.

1. **1단계 (`MacOS/X`)**: 저수준 **수직 귀선(vertical retrace)** 인터럽트 타임스탬프(원문: `low-level VBL interrupt timestamps`)를 사용해 측정을 시도합니다.
2. **2단계 (1단계 실패 시)**: 빔 위치(원문: `beamposition`) 측정 방식에서 리프레시 간격을 얻으려 시도합니다.
3. **3단계 (2단계 실패 시)**: `Screen('GetFlipInterval')`에서 반환하는 측정값을 그대로 반환합니다.

- **[역주]** 원문에 구 OS 표기 `"MacOS/X"`가 사용되었으며(현재 공식 명칭은 `macOS`), `"beamposition"`이 붙여 표기되어 있습니다(일반 표기는 `beam position`).

## 원문 미확인 사항

- Linux 및 Windows 환경에서 1단계(macOS 전용 **수직 귀선(vertical retrace)** 인터럽트 타임스탬프)를 건너뛰고 바로 2단계(빔 위치 측정)부터 시도하는지 여부와 OS별 세부 구현 경로: `미확인`
- `samples` 인자가 1~3단계 각 측정 전략(특히 `Screen('GetFlipInterval')` 폴백 시)에 어떻게 전달·적용되는지 및 허용 최소·최대값: `미확인`
- 오프스크린 창 핸들을 전달하거나 모든 측정 전략이 실패했을 때의 반환값 또는 오류 동작: `미확인`

## 관련 함수

- 원문 하단에 별도 `See also` 섹션은 기재되어 있지 않습니다(`미확인`). (본문에서 `Screen('GetFlipInterval')` 언급)
