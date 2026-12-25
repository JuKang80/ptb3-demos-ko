# Eyelink('GetFloatDataRaw') — 원시 샘플 데이터까지 반환

- 원문: https://psychtoolbox.org/docs/Eyelink-GetFloatDataRaw
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌 (설정 명령·필드 목록 포함, 링크 URL은 원문 참조)

```matlab
[item, raw] = Eyelink('GetFloatDataRaw', type [, eye])
```

`Eyelink('GetFloatData')`와 같지만 원시(raw) 샘플 데이터를 추가로 반환해요. `type`이 `SAMPLE_TYPE`이 아니면 `GetFloatData`와 동일하고 `raw`는 0으로 반환돼요. 원시 값을 원하는 눈은 `EyelinkInitDefaults`가 반환하는 `LEFT_EYE` 또는 `RIGHT_EYE`로 지정하며, 이 인자를 생략하는 방식은 더 이상 권장되지 않아요(deprecated).

일반 샘플에는 각막 반사(corneal reflection) 데이터가 들어 있지 않지만, 일부(단속 운동 기반이 아닌) 보정 방법은 이 정보가 필요해요. Eyelink 1000은 이 정보를 'raw' 샘플의 일부로 보내도록 설정할 수 있어요. SR-Research의 Sol Simpson은 이것이 공식적으로 지원되거나 보장되지 않는다고 강조해요.

사용하려면 최신 소프트웨어 개발자 키트의 Eyelink.dll 설치가 필요할 수 있고(Windows·OS X용 링크는 원문 참조), 다음 명령을 내려야 해요.

```matlab
Eyelink('command','link_sample_data = LEFT,RIGHT,GAZE,AREA,GAZERES,HREF,PUPIL,STATUS,INPUT,HMARKER');
Eyelink('command','inputword_is_window = ON');
```

원래 Eyelink2의 적외선 머리 추적 마커용이던 HMARKER와 원래 TTL 라인용이던 INPUT이 이 추가 데이터를 담는 용도로 임시 활용돼요. `file_sample_data`를 설정해 .edf 파일에 원시 샘플을 수집할 수도 있어요.

`raw` 구조체 필드는 다음과 같아요.

- `raw_pupil`: 동공의 원시 x, y 센서 위치
- `raw_cr`: 각막 반사의 원시 x, y 센서 위치
- `pupil_area`: 원시 동공 면적
- `cr_area`: 원시 각막 반사 면적

[역주] 원문은 `cr_area` 설명을 "raw cornela reflection area"라고 적어 corneal의 철자가 틀렸어요.

- `pupil_dimension`: 원시 동공의 너비, 높이
- `cr_dimension`: 원시 각막 반사의 너비, 높이
- `window_position`: 센서 위 추적 창의 x, y 위치
- `pupil_cr`: `raw_pupil`과 `raw_cr` 필드에서 계산한 동공-각막 반사 값
- `cr_area2`: 두 번째 각막 반사 후보의 원시 면적
- `raw_cr2`: 두 번째 각막 반사 후보의 원시 x, y 센서 위치

주의: 사용 중인 설정과 트래커에서 동작할 수도, 하지 않을 수도 있어요.
