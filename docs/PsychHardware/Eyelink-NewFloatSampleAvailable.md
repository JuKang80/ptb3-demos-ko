# Eyelink('NewFloatSampleAvailable') — 새 float 샘플 수신 여부 확인

> 📘 원문 번역본: [Eyelink('NewFloatSampleAvailable') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-NewFloatSampleAvailable.md)

EyeLink 링크에서 새로 도착한 float 시선 샘플이 있는지 확인합니다.

## 자주 쓰는 예시

```matlab
if Eyelink('NewFloatSampleAvailable') > 0
    sample = Eyelink('NewestFloatSample');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `newOrOld` *(반환)* | 샘플 상태(`1`=새 샘플, `0`=기존 샘플, `-1`=샘플 없음 또는 오류) | — |

## 주의할 점

- 시선 연동(gaze-contingent) 루프에서는 이 함수가 `1`을 반환할 때만 `Eyelink('NewestFloatSample')`을 호출해 중복 처리를 피합니다.
- 모든 연속 샘플이나 파싱된 이벤트가 필요할 때는 `Eyelink('GetNextDataType')`·`Eyelink('GetFloatData')` 큐 방식을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-NewFloatSampleAvailable](https://psychtoolbox.org/docs/Eyelink-NewFloatSampleAvailable) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('NewestFloatSample')](Eyelink-NewestFloatSample.md), [Eyelink('GetNextDataType')](Eyelink-GetNextDataType.md)</sub>
