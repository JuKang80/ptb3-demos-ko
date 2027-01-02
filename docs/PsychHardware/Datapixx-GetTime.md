# Datapixx('GetTime') — Datapixx 전원 경과 시간 조회

> 📘 원문 번역본: [Datapixx('GetTime') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetTime.md)

Datapixx 전원이 켜진 뒤 경과한 시간을 배정밀도(double) 초 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');                % 장치 내부 시계 스냅샷 갱신
deviceTime = Datapixx('GetTime');   % 전원 켠 뒤 경과 시간(초)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `time` *(반환)* | Datapixx 전원을 켠 뒤 경과한 시간(배정밀도 초) | — |

## 주의할 점

- `GetTime`은 로컬 레지스터 캐시에 저장된 시각을 반환하므로, 현재 시각을 읽으려면 반드시 직전에 `RegWrRd`를 실행합니다.
- 호스트 컴퓨터의 `GetSecs` 시계와는 기준이 다르므로 하드웨어 로그 타임태그와 비교할 때는 `GetTime`·`GetMarker`를 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetTime](https://psychtoolbox.org/docs/Datapixx-GetTime) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetMarker')](Datapixx-SetMarker.md), [Datapixx('GetMarker')](Datapixx-GetMarker.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
