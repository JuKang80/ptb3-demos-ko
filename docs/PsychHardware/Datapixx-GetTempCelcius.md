# Datapixx('GetTempCelcius') — 섀시 내부 온도 조회(섭씨)

> 📘 원문 번역본: [Datapixx('GetTempCelcius') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetTempCelcius.md)

Datapixx 섀시 내부 온도를 섭씨(°C) 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
tempC = Datapixx('GetTempCelcius');  % 섀시 내부 온도(°C) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `tempCelcius` *(반환)* | Datapixx 섀시 내부 온도(°C) | — |

## 주의할 점

- 내부 온도가 `85°C`를 넘으면 Datapixx 사양과 안정성에 악영향을 줄 수 있으므로 통풍과 냉각 상태를 점검합니다.
- 명령 문자열은 공식 API 표기 그대로 `'GetTempCelcius'`를 사용하며, 직전에 `RegWrRd`를 호출해야 최신 온도가 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetTempCelcius](https://psychtoolbox.org/docs/Datapixx-GetTempCelcius) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetTempFarenheit')](Datapixx-GetTempFarenheit.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
