# Eyelink('GetFloatData') — 버퍼에서 다음 샘플·이벤트 복사

> 📘 원문 번역본: [Eyelink('GetFloatData') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-GetFloatData.md)

`Eyelink('GetNextDataType')`로 확인한 링크 버퍼의 마지막 항목(샘플 또는 이벤트)을 부동소수점 구조체로 복사해 반환합니다.

## 자주 쓰는 예시

```matlab
dataType = Eyelink('GetNextDataType');
if dataType == el.SAMPLE_TYPE
    sample = Eyelink('GetFloatData', dataType);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `type` | `Eyelink('GetNextDataType')`가 반환한 항목 유형 코드 | 필수 |
| `item` *(반환)* | 복사된 샘플 또는 이벤트 부동소수점 구조체 | — |

## 주의할 점

- 반드시 직전에 호출한 `Eyelink('GetNextDataType')`의 반환값을 `type` 인자로 전달해야 합니다.
- 원시 각막 반사(raw) 샘플까지 필요할 때는 `Eyelink('GetFloatDataRaw')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-GetFloatData](https://psychtoolbox.org/docs/Eyelink-GetFloatData) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('GetNextDataType')](Eyelink-GetNextDataType.md), [Eyelink('GetFloatDataRaw')](Eyelink-GetFloatDataRaw.md), [Eyelink('NewestFloatSample')](Eyelink-NewestFloatSample.md)</sub>
