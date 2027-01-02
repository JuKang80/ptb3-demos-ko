# Eyelink('GetNextDataType') — 링크 큐의 다음 항목 유형 확인

> 📘 원문 번역본: [Eyelink('GetNextDataType') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-GetNextDataType.md)

EyeLink 링크 수신 큐에서 다음에 꺼낼 항목이 샘플인지 이벤트인지 유형 코드를 반환합니다.

## 자주 쓰는 예시

```matlab
dataType = Eyelink('GetNextDataType');
if dataType > 0
    item = Eyelink('GetFloatData', dataType);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `type` *(반환)* | 큐 다음 항목 유형(`SAMPLE_TYPE`=샘플, `0`=항목 없음, 그 외=이벤트 코드) | — |

## 주의할 점

- 반환된 `type`이 `0`이 아니면 이어서 `Eyelink('GetFloatData', type)` 또는 `Eyelink('GetFloatDataRaw', type, eye)`를 호출해 실제 데이터를 꺼냅니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-GetNextDataType](https://psychtoolbox.org/docs/Eyelink-GetNextDataType) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('GetFloatData')](Eyelink-GetFloatData.md), [Eyelink('GetFloatDataRaw')](Eyelink-GetFloatDataRaw.md), [Eyelink('GetQueuedData')](Eyelink-GetQueuedData.md)</sub>
