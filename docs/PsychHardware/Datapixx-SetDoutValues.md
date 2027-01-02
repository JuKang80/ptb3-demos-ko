# Datapixx('SetDoutValues') — 디지털 출력 값 설정

> 📘 원문 번역본: [Datapixx('SetDoutValues') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetDoutValues.md)

`bitMask`에서 켜진 24개 디지털 출력 비트를 `bitValues`의 대응 값으로 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDoutValues', 1);                         % 모든 디지털 출력 덮어쓰기
Datapixx('SetDoutValues', 4, hex2dec('00000F'));      % 하위 4비트만 갱신
Datapixx('RegWrRd');                                  % 하드웨어에 반영
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bitValues` | 디지털 출력 핀에 쓸 비트 값 | 필수 |
| `bitMask` | 변경을 허용할 24비트 마스크 | `hex2dec('00FFFFFF')` |

## 주의할 점

- `bitMask` 기본값은 모든 비트가 켜진 상태여서, 생략하면 `bitValues`가 전체 디지털 출력을 덮어씁니다. 예시는 `DatapixxDout*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetDoutValues](https://psychtoolbox.org/docs/Datapixx-SetDoutValues) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetDoutValues')](Datapixx-GetDoutValues.md), [Datapixx('SetDoutSchedule')](Datapixx-SetDoutSchedule.md), [Datapixx('EnableDoutDinLoopback')](Datapixx-EnableDoutDinLoopback.md)</sub>
