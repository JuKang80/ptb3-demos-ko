# MeasSpd — 색 측정기로 분광 전력 분포 측정

- 원문: https://psychtoolbox.org/docs/MeasSpd
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (변경 이력 목록은 제외)

```matlab
[spectrum, qual] = MeasSpd([S], [meterType], [syncMode])
```

측정기가 돌려준 원시값을 파장 샘플링 벡터 S = [startWl deltaWl nWlSamples]에 맞춰 스플라인 보간해요.

스플라인 과정에서 전력 단위는 파장 간격 deltaWl에 맞게 변환돼요. 즉 전력이 파장 대역당 전력 단위가 되는데, 이는 PTB에서 널리 쓰는 규약이라 파장에 대해 수치 적분할 때 deltaWl를 따로 곱하지 않아도 돼요. 다만 직관과는 조금 어긋날 수 있어요. 나중에 다른 파장 샘플링으로 다시 스플라인하려면 SplineSpd를 써서 이 규약을 유지해요. 1nm 간격으로 스플라인하면 단위가 nm당 전력이 되는데, 1nm에서는 두 규약이 같아져요.

S를 주지 않으면 [380 5 81]로 설정돼요. 빛이 너무 약한 경우에는 0을 반환해 부드럽게 처리하려고 해요.

## meterType

- 1: PR650 (기본값)
- 4: PR655
- 5: PR670
- 6: PR705

## syncMode

- 'on': 측정기가 지원하면 적분 시간을 디스플레이와 동기화하려고 해요(기본값).
- 'off': 지원하더라도 동기화를 시도하지 않아요.

[역주] 원문의 "according to to"는 to가 중복된 오타이고, "samplines"는 samplings의 오타로 보여요.
