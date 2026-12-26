# ClockRandSeed

- **원문 URL**: https://psychtoolbox.org/docs/ClockRandSeed
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 시계·고해상도 시간·난수원 기반 시드 초기화, `whichGen` 난수 생성기 선택 및 Mersenne-Twister 기본값, `rng()` vs 구형 `rand()`/`randn()` 폴백 동작, 구버전 MATLAB에서 `fix(1e6*sum(clock))` 사용 이유, `See also`, 공식 소스 경로). 단, `whichGen`에 허용되는 전체 생성기 문자열 목록 및 `rng('shuffle')` 사용 시 반환되는 `seed`의 구체적 자료형은 원문 미기재(`미확인`).

## 개요

`ClockRandSeed`는 현재 시각(time-of-day clock), 고해상도 타이머, 또는 운영체제 난수원 등 충분히 무작위적인 소스를 이용해 MATLAB/GNU Octave의 난수 생성기 시드(seed)를 초기화하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/ClockRandSeed.m`)

```matlab
[seed, whichGen] = ClockRandSeed([seed], [whichGen])
```

- 실험 스크립트 시작 시 매 실행마다 다른 난수 시퀀스를 얻기 위해 자주 호출하며, 재현이 필요할 때는 반환된 `seed`를 기록했다가 다시 입력 인자로 전달할 수 있습니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `seed` | 선택 | 직접 지정할 난수 시드. 전달하면 시계나 난수원 대신 이 값으로 초기화 |
| 입력 | `whichGen` | 선택 | 사용할 난수 생성기 지정. 생략하면 MATLAB과 Octave 모두에서 권장 기본값인 **Mersenne-Twister**를 사용 |
| 출력 | `seed` | - | 실제 적용된 난수 시드 값 |
| 출력 | `whichGen` | - | 실제 사용된 난수 생성기 식별자 |

## 환경별 초기화 방식

- **`rng()` 지원 환경**: 최신 `rng()` 함수를 사용합니다. `seed`를 생략하면 `rng('shuffle')`로 초기화합니다.
- **구형 폴백 환경 (`rng()` 미지원)**: 기존의 `rand()`/`randn()` 설정 방식을 사용합니다.
  - **GNU Octave**: `'reset'` 옵션을 사용해 `/dev/urandom` 또는 고해상도 시계 시각으로부터 진정한 무작위 초기화를 수행합니다.
  - **구버전 MATLAB**: 기존 공식인 `seed = fix(1e6*sum(clock))`을 사용합니다.

## 구버전 MATLAB 시드 계산(`fix(1e6*sum(clock))`) 배경

원문은 2017년 MATLAB 문서(`help rand`의 *"Replace Discouraged Syntaxes of rand and randn"* 참고)를 안내하는 한편, 구버전 MATLAB 폴백 방식에서 MathWorks 권장식(`100*sum(clock)`) 대신 `fix(1e6*sum(clock))`을 쓰는 두 가지 이유를 설명합니다.

1. **더 높은 시간 해상도 (`1e6` 배수)**: `100*sum(clock)`은 `1/100`초마다 한 번만 값이 바뀌어 빠른 루프 안에서 연속 호출할 때 같은 시드가 나올 수 있습니다. `1e6`을 곱하면 시계 분해능 한도 내에서 연속 호출 시 서로 다른 시드를 얻을 가능성이 훨씬 높아집니다.
2. **정수화(`fix`)를 통한 파일 기록·재현성 확보**: `fix`를 적용해도 `rand`/`randn` 동작 자체에는 영향이 없지만, 시드를 파일에 `'%.0f'` 형식으로 출력해 기록할 때 부동소수점 반올림 오차로 인해 `rand`가 실제로 받은 값과 달라지는 문제를 방지해 동일한 실험 실행 조건을 정확히 재현할 수 있게 해 줍니다.

## 원문 미확인 사항

- `whichGen`에 지정할 수 있는 전체 난수 생성기 이름 목록(예: `'twister'`, `'simdTwister'` 등)과 Octave·MATLAB 간 호환 문자열: `미확인`
- 반환되는 `seed`의 자료형(정수 스칼라 vs `rng` 구조체) 및 `rng('shuffle')` 호출 시 정확한 반환 형식: `미확인`

## 관련 함수

- `rng`, `rand`, `randn`
