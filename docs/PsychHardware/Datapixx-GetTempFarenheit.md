# Datapixx('GetTempFarenheit') — 섀시 내부 온도 조회(화씨)

> 📘 원문 번역본: [Datapixx('GetTempFarenheit') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetTempFarenheit.md)

Datapixx 섀시 내부 온도를 화씨(°F) 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
tempF = Datapixx('GetTempFarenheit');  % 섀시 내부 온도(°F) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `tempFarenheit` *(반환)* | Datapixx 섀시 내부 온도(°F) | — |

## 주의할 점

- 내부 온도가 `185°F`를 넘으면 Datapixx 사양과 안정성에 악영향을 줄 수 있습니다.
- 명령 문자열은 공식 API 표기 그대로 `'GetTempFarenheit'`를 사용하며, 최신 센서 값을 읽으려면 직전에 `RegWrRd`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetTempFarenheit](https://psychtoolbox.org/docs/Datapixx-GetTempFarenheit) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetTempCelcius')](Datapixx-GetTempCelcius.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
