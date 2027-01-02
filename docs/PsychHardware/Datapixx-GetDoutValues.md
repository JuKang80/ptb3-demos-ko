# Datapixx('GetDoutValues') — 디지털 출력 24비트 값 조회

> 📘 원문 번역본: [Datapixx('GetDoutValues') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDoutValues.md)

디지털 출력(DOUT) 24비트의 현재 출력 값을 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
doutValues = Datapixx('GetDoutValues');  % 24비트 디지털 출력 값 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `doutValues` *(반환)* | 디지털 출력 비트 24개의 현재 값 | — |

## 주의할 점

- 디지털 출력 값을 변경할 때는 `SetDoutValues` 호출 후 `RegWr` 또는 `RegWrRd`로 장치에 적용합니다.
- 상세 사용 예제는 `DatapixxDout*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDoutValues](https://psychtoolbox.org/docs/Datapixx-GetDoutValues) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDoutValues')](Datapixx-SetDoutValues.md), [Datapixx('GetDoutNumBits')](Datapixx-GetDoutNumBits.md), [Datapixx('GetDoutStatus')](Datapixx-GetDoutStatus.md)</sub>
