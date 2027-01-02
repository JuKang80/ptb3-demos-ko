# Eyelink('NewestFloatSample') — 최신 float 시선 샘플 가져오기

> 📘 원문 번역본: [Eyelink('NewestFloatSample') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-NewestFloatSample.md)

트래커에서 가장 최근에 수신한 float 시선 샘플의 복사본을 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
if Eyelink('NewFloatSampleAvailable') > 0
    sample = Eyelink('NewestFloatSample');
    gazeX = sample.gx(eyeUsed + 1);
    gazeY = sample.gy(eyeUsed + 1);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sample` *(반환)* | 최신 float 샘플 구조체(새 샘플이 없거나 오류이면 `-1`) | — |

## 주의할 점

- 시선 위치를 최소 지연으로 읽을 때 적합하지만, 중간 샘플 누락 없이 전수 기록하려면 EDF 파일이나 큐 기반 취득을 사용합니다.
- 반환값이 `-1`일 수 있으므로 `isstruct(sample)` 또는 `Eyelink('NewFloatSampleAvailable') > 0` 확인 후 필드에 접근합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-NewestFloatSample](https://psychtoolbox.org/docs/Eyelink-NewestFloatSample) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('NewFloatSampleAvailable')](Eyelink-NewFloatSampleAvailable.md), [Eyelink('NewestFloatSampleRaw')](Eyelink-NewestFloatSampleRaw.md), [Eyelink('EyeAvailable')](Eyelink-EyeAvailable.md)</sub>
