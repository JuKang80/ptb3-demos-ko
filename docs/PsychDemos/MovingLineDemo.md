# MovingLineDemo — 움직이는 선으로 CRT와 LCD 특성 비교하기

> 📘 원문 번역본: [MovingLineDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MovingLineDemo.md)

위쪽 검정에서 아래쪽 흰색으로 변하는 회색 그레이디언트 수직선 한 줄 또는 한 쌍을 화면 왼쪽에서 오른쪽으로 연속 이동시켜 CRT와 TFT/LCD 평판 디스플레이의 동적 표시 차이를 비교하는 데모입니다. 임펄스형과 홀드형 디스플레이의 하드웨어 잔상 및 시각계 지각 효과를 직접 확인할 수 있습니다.

## 자주 쓰는 예시

```matlab
MovingLineDemo;            % 기본 속도(10 px/프레임)로 수직선 1줄 이동
MovingLineDemo(10, 1, 0);  % 0번 화면에 xv 간격으로 떨어진 수직선 1쌍 이동
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `xv` | 다시 그리기 주기당 이동 속도(픽셀). 두 줄 모드에서는 두 선 사이 간격으로도 사용 | `10` |
| `twolines` | `0`이면 수직선 한 줄, `0`이 아니면 수직선 한 쌍을 표시 | `0` |
| `screenid` | 자극을 표시할 디스플레이 화면 번호 | `max` (다중 화면 시 보조 디스플레이) |

## 주의할 점

- 응답 속도가 빠른 임펄스형 CRT에서는 두 선이 날카롭고 또렷하게 분리되어 보이지만, 응답 지연이 크고 홀드형으로 동작하는 LCD에서는 움직이는 자극을 따라가는 부드러운 추적 눈 움직임과 맞물려 선 쌍이 크게 번지거나 흐려져 두 줄로 구분되지 않을 수 있습니다.
- 마우스 오른쪽 버튼을 누르고 있으면 애니메이션이 일시 정지하고, 왼쪽 버튼을 누르면 데모를 종료합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MovingLineDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MovingLineDemo](https://psychtoolbox.org/docs/MovingLineDemo) · 확인: 2026-12-26 · 관련: [DrawLine](../Screen/DrawLine.md), [DrawLines](../Screen/DrawLines.md), [Flip](../Screen/Flip.md)</sub>
