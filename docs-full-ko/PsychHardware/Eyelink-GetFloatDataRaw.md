# Eyelink('GetFloatDataRaw') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-GetFloatDataRaw
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('GetFloatDataRaw') — 원시 센서 데이터를 포함한 항목 조회](../../docs/PsychHardware/Eyelink-GetFloatDataRaw.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[item, raw] = Eyelink('GetFloatDataRaw', type [, eye])
```

`Eyelink('GetFloatData')`와 동일하지만, 원시(raw) Sample 데이터를 추가로 반환합니다.
`type`이 `SAMPLE_TYPE`이 아니면 `GetFloatData`와 동일하게 동작합니다(`raw`는 `0`으로 반환됩니다).
원시 값을 가져올 눈을 `EyelinkInitDefaults`가 반환하는 `LEFT_EYE` 또는 `RIGHT_EYE`로 지정하십시오. 이 인자를 생략하는 것은 더 이상 권장되지 않습니다(deprecated).
일반 Sample에는 각막 반사(corneal reflection) 데이터가 포함되지 않지만, 일부(비-Saccade 기반) Calibration(교정) 방법에는 이 정보가 필요합니다.
Eyelink 1000은 이 정보를 `'raw'` Sample의 일부로 전송하도록 구성할 수 있습니다.
SR-Research의 Sol Simpson은 이 기능이 공식적으로 지원되거나 보장되지 않는다는 점을 강조합니다.

1. Windows에서는 https://www.sr-support.com/forums/showthread.php?t=6, OSX에서는 https://www.sr-support.com/forums/showthread.php?t=15 에 있는 최신 소프트웨어 개발자 키트(SDK)에서 `Eyelink.dll`을 설치해야 할 수 있습니다.
2. 다음 명령을 실행합니다.

```matlab
Eyelink('command','link_sample_data = LEFT,RIGHT,GAZE,AREA,GAZERES,HREF,PUPIL,STATUS,INPUT,HMARKER');
Eyelink('command','inputword_is_window = ON');
```

### 추가 정보

- `HMARKER`(원래 Eyelink2의 적외선 머리 추적 마커용)와 `INPUT`(원래 TTL 라인용)은 이 추가 데이터를 담기 위해 임시로 전용(jury-rigged)됩니다.
- `.edf` 파일에 원시 Sample을 수집하려면 `file_sample_data`도 설정할 수 있습니다.

### `raw` 구조체 필드

- `raw_pupil`: 동공의 원시 x, y 센서 위치
- `raw_cr`: 각막 반사(corneal reflection)의 원시 x, y 센서 위치
- `pupil_area`: 원시 동공 면적
- `cr_area`: 원시 각막 반사 면적
- `pupil_dimension`: 원시 동공의 너비, 높이
- `cr_dimension`: 원시 각막 반사(cr)의 너비, 높이
- `window_position`: 센서 상의 추적 창(tracking window) x, y 위치
- `pupil_cr`: `raw_pupil`과 `raw_cr` 필드로부터 계산된 `pupil-cr` 값
- `cr_area2`: 2번째 각막 반사 후보의 원시 면적
- `raw_cr2`: 2번째 각막 반사 후보의 원시 x, y 센서 위치

**주의(CAUTION):** 사용 중인 설정과 트래커 환경에 따라 동작할 수도 있고 동작하지 않을 수도 있습니다.
