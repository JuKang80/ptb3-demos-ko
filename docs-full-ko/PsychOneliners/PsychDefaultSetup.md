# PsychDefaultSetup — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychDefaultSetup
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychDefaultSetup — PTB-3 실험 스크립트 기본 환경 일괄 초기화](../../docs/PsychOneliners/PsychDefaultSetup.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
PsychDefaultSetup(featureLevel)
```

Psychtoolbox의 표준 초기 설정을 수행합니다.

이 함수는 스크립트 상단에 반복적으로 작성되는 코드를 줄이기 위해, 스크립트 시작 시점의 전형적인 "보일러플레이트(boilerplate)" 초기화 작업 몇 가지를 대신 수행합니다.

이후 실행되는 모든 Psychtoolbox 명령에 이 설정이 적용되도록 스크립트 최상단에 추가합니다.

`featureLevel` 매개변수는 구체적으로 어떤 종류의 초기 설정을 수행할지 결정합니다. `featureLevel` 숫자가 높을수록 더 낮은 `featureLevel`의 모든 초기화 단계와 기본 설정을 포함하면서 그 위에 기능을 확장합니다. 예를 들어 `featureLevel`이 `2`이면 `featureLevel` `0`과 `1`의 모든 초기화 작업에 더해 몇 가지 새로운 초기화 작업이 추가로 수행됩니다.

- `featureLevel` `0`은 `AssertOpenGL` 명령만 실행하여 `Screen()` MEX 파일이 올바르게 설치되어 정상 동작하는지 확인합니다.
- `featureLevel` `1`은 여기에 더해 `KbName('UnifyKeyNames')`를 실행하여 모든 운영체제에서 keyCode와 키 이름 간의 일관된 매핑을 제공합니다.
- `featureLevel` `2`는 여기에 더해 `PsychImaging('OpenWindow', ...)`가 호출될 때마다 직후에 `Screen('ColorRange', window, 1, [], 1);`이 자동으로 실행되도록 합니다. 이를 통해 기본 색상 범위를 기존 0–255 정수 범위에서 정규화된 부동소수점 범위 0.0–1.0으로 전환하여, 표준 8비트 디스플레이와 고정밀 16비트 디스플레이 등 성능이 서로 다른 출력 장치 전반에서 색상 표기 방식을 통일합니다. 단, `PsychImaging()` 명령을 별도로 사용하여 비클램핑(unclamped) 색상 처리나 부동소수점 정밀도 프레임버퍼를 요청하지 않는 한, 유효 색상값의 0–1 범위 클램핑(clamping)은 여전히 활성 상태이며 색상은 계속 256개의 이산 단계(8비트 해상도)로 표현된다는 점에 유의합니다. 이 함수 자체는 색상 지정의 범위(range)만 변경하며 정밀도(precision)는 변경하지 않습니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/PsychDefaultSetup.m`
