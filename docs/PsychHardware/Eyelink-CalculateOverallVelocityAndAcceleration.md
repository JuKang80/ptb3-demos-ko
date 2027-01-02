# Eyelink('CalculateOverallVelocityAndAcceleration') — 시선 전체 속도·가속도 계산

EyeLink 샘플로부터 시선의 전체 속도, 가속도 및 해당 샘플 정보를 계산합니다.

## 자주 쓰는 예시

```matlab
[vel, acc, fsample] = Eyelink('CalculateOverallVelocityAndAcceleration');
[vel, acc, fsample] = Eyelink('CalculateOverallVelocityAndAcceleration', sampleModel);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sample_model` | 속도·가속도 계산에 사용할 샘플 모델 지정 | 기본 모델 |
| `vel` *(반환)* | 계산된 전체 시선 속도 | — |
| `acc` *(반환)* | 계산된 전체 시선 가속도 | — |
| `fsample` *(반환)* | 계산에 대응하는 부동소수점 샘플 구조체 | — |

## 주의할 점

- `Eyelink` 메인 문서의 속도 관련 함수(Eyelink Velocity related functions) 계열 명령입니다.
- 설치된 버전의 세부 모델 옵션과 반환 단위는 MATLAB 명령창에서 `Eyelink('CalculateOverallVelocityAndAcceleration?')`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink](https://psychtoolbox.org/docs/Eyelink) · 확인: 2026-12-25 · 관련: [Eyelink](Eyelink.md), [Eyelink('CalculateVelocity')](Eyelink-CalculateVelocity.md), [Eyelink('CalculateVelocityXY')](Eyelink-CalculateVelocityXY.md)</sub>
