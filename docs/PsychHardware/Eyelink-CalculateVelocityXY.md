# Eyelink('CalculateVelocityXY') — x·y 방향 시선 속도 계산

EyeLink 샘플로부터 수평(x)·수직(y) 방향 시선 속도와 해당 샘플 정보를 계산합니다.

## 자주 쓰는 예시

```matlab
[xVel, yVel, fsample] = Eyelink('CalculateVelocityXY');
[xVel, yVel, fsample] = Eyelink('CalculateVelocityXY', sampleModel);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sample_model` | x·y 속도 계산에 사용할 샘플 모델 지정 | 기본 모델 |
| `x_vel`, `y_vel` *(반환)* | 계산된 x·y 방향 시선 속도 | — |
| `fsample` *(반환)* | 계산에 대응하는 부동소수점 샘플 구조체 | — |

## 주의할 점

- `Eyelink` 메인 문서의 속도 관련 함수(Eyelink Velocity related functions) 계열 명령입니다.
- 설치된 버전의 세부 모델 옵션과 반환 단위는 MATLAB 명령창에서 `Eyelink('CalculateVelocityXY?')`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink](https://psychtoolbox.org/docs/Eyelink) · 확인: 2026-12-25 · 관련: [Eyelink](Eyelink.md), [Eyelink('CalculateVelocity')](Eyelink-CalculateVelocity.md), [Eyelink('CalculateOverallVelocityAndAcceleration')](Eyelink-CalculateOverallVelocityAndAcceleration.md)</sub>
