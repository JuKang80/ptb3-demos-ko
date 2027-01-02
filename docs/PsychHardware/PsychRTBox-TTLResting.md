# PsychRTBox('TTLResting') — DB-25 TTL 휴지 극성 조회·설정

RTBox DB-25 포트의 TTL 신호 휴지 상태(resting level)를 낮음(`0`, low) 또는 높음(0이 아닌 값, high)으로 조회·설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldLevel = PsychRTBox('TTLResting', boxHandle, 0);  % DB-25 1~8번 핀 휴지 상태 Low
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `newLevel` | DB-25 1~8번 핀 휴지 극성(`0`=Low, 0이 아닌 값=High; v5.0+에서는 2번째 원소로 17~24번 핀 극성 지정) | 현재 극성만 조회 |

## 주의할 점

- 펌웨어 버전 3.1 이후에서만 지원되며, 버전 5.0 이상에서는 2원소 벡터로 17~24번 핀 극성까지 함께 지정할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('TTL')](PsychRTBox-TTL.md), [PsychRTBox('TTLWidth')](PsychRTBox-TTLWidth.md)</sub>
