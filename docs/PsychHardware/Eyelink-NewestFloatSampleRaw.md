# Eyelink('NewestFloatSampleRaw') — 최신 float 샘플과 raw 센서 데이터 가져오기

> 📘 원문 번역본: [Eyelink('NewestFloatSampleRaw') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-NewestFloatSampleRaw.md)

최신 float 샘플과 함께 동공·각막 반사(corneal reflection)의 raw 센서 데이터 구조체를 반환합니다.

## 자주 쓰는 예시

```matlab
Eyelink('Command', 'link_sample_data = LEFT,RIGHT,GAZE,AREA,GAZERES,HREF,PUPIL,STATUS,INPUT,HMARKER');
Eyelink('Command', 'inputword_is_window = ON');
[sample, raw] = Eyelink('NewestFloatSampleRaw', el.RIGHT_EYE);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `eye` | raw 데이터를 읽을 눈(`el.LEFT_EYE` 또는 `el.RIGHT_EYE`) | 생략 비권장(deprecated) |
| `sample` *(반환)* | 최신 float 시선 샘플 구조체 | — |
| `raw` *(반환)* | `raw_pupil`, `raw_cr`, `pupil_area`, `cr_area`, `pupil_dimension`, `cr_dimension`, `window_position`, `pupil_cr`, `cr_area2`, `raw_cr2` 필드를 담은 raw 구조체 | — |

## 주의할 점

- EyeLink 1000에서 `HMARKER`와 `INPUT` 필드를 임시 활용해 각막 반사 데이터를 전송하는 방식이며, SR-Research에서 공식 보장하지 않는 기능입니다.
- 최신 EyeLink SDK의 `Eyelink.dll`과 `link_sample_data`/`inputword_is_window` 설정이 필요하며, EDF 파일에도 저장하려면 `file_sample_data`를 함께 설정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-NewestFloatSampleRaw](https://psychtoolbox.org/docs/Eyelink-NewestFloatSampleRaw) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('NewestFloatSample')](Eyelink-NewestFloatSample.md), [Eyelink('GetFloatDataRaw')](Eyelink-GetFloatDataRaw.md), [EyelinkInitDefaults](EyelinkInitDefaults.md)</sub>
