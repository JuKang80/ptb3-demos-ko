# PsychRTBox('TTLWidth') — TTL 출력 펄스 폭 조회·설정

`PsychRTBox('TTL')`로 출력하는 TTL 펄스의 지속 시간(초)을 조회하거나 설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldWidth = PsychRTBox('TTLWidth', boxHandle, 0.005);  % 5 ms 펄스 폭 설정
oldWidth = PsychRTBox('TTLWidth', boxHandle, inf);    % 다음 TTL 호출까지 상태 유지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `widthSecs` | 펄스 폭(초; 지원 범위 `0.14e-3`~`35e-3`초 또는 `inf`, 초기 기본값 `0.97e-3`초) | 현재 폭만 조회 |

## 주의할 점

- `widthSecs`를 `inf`로 설정하면 다음 `PsychRTBox('TTL', ...)` 호출(예: 코드 `0` 전송) 전까지 출력 레벨이 유지됩니다.
- v3.0 이후 RTBox에서만 지원되며, v5.0 미만에서는 DB-25 17~24번 핀 폭을 박스 내부 가변저항으로 조절하고 v5.0 이상에서는 이 명령으로 제어합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('TTL')](PsychRTBox-TTL.md), [PsychRTBox('TTLResting')](PsychRTBox-TTLResting.md)</sub>
