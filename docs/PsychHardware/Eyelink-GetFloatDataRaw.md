# Eyelink('GetFloatDataRaw') — 원시 센서 데이터를 포함한 항목 조회

> 📘 원문 번역본: [Eyelink('GetFloatDataRaw') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-GetFloatDataRaw.md)

`Eyelink('GetFloatData')`와 동일하게 버퍼 항목을 복사하되, 샘플일 때 원시 동공·각막 반사(raw) 구조체를 함께 반환합니다.

## 자주 쓰는 예시

```matlab
dataType = Eyelink('GetNextDataType');
if dataType == el.SAMPLE_TYPE
    [item, raw] = Eyelink('GetFloatDataRaw', dataType, el.LEFT_EYE);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `type` | `Eyelink('GetNextDataType')`가 반환한 항목 유형 코드 | 필수 |
| `eye` | 원시 데이터를 조회할 눈(`EyelinkInitDefaults`의 `LEFT_EYE` 또는 `RIGHT_EYE`) | 생략 비권장(deprecated) |
| `item` *(반환)* | 복사된 일반 샘플 또는 이벤트 구조체 | — |
| `raw` *(반환)* | 원시 센서 구조체(`type`이 `SAMPLE_TYPE`이 아니면 `0`) | — |

## 주의할 점

- EyeLink 1000에서 원시 각막 반사 데이터를 받으려면 사전에 `Eyelink('command', 'link_sample_data = LEFT,RIGHT,GAZE,AREA,GAZERES,HREF,PUPIL,STATUS,INPUT,HMARKER')`와 `Eyelink('command', 'inputword_is_window = ON')`을 설정해야 하며, 최신 SDK의 `Eyelink.dll`이 필요할 수 있습니다.
- `raw` 구조체는 `raw_pupil`, `raw_cr`, `pupil_area`, `cr_area`, `pupil_dimension`, `cr_dimension`, `window_position`, `pupil_cr`, `cr_area2`, `raw_cr2` 필드를 담습니다.
- 이 기능은 HMARKER·INPUT 필드를 임시 활용하는 비공식 확장으로 SR-Research에서 공식 지원·보장하지 않으므로, 장비와 환경에 따라 동작하지 않을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-GetFloatDataRaw](https://psychtoolbox.org/docs/Eyelink-GetFloatDataRaw) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('GetFloatData')](Eyelink-GetFloatData.md), [Eyelink('GetNextDataType')](Eyelink-GetNextDataType.md), [Eyelink('NewestFloatSampleRaw')](Eyelink-NewestFloatSampleRaw.md)</sub>
