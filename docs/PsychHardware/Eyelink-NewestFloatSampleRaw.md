# Eyelink('NewestFloatSampleRaw') — 최근 float 샘플과 raw 데이터

- 원문: https://psychtoolbox.org/docs/Eyelink-NewestFloatSampleRaw
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌 (설정 명령과 raw 필드 목록 포함, 링크 URL은 원문 참조)

```matlab
[sample, raw] = Eyelink('NewestFloatSampleRaw' [, eye])
```

`Eyelink('NewestFloatSample')`과 같지만 raw 샘플 데이터도 함께 반환해요. raw 값을 원하는 눈은 `EyelinkInitDefaults`가 반환하는 `LEFT_EYE`나 `RIGHT_EYE`로 지정하고, 이 인자를 생략하는 방식은 더 이상 권장되지 않아요(deprecated).

일반 샘플에는 각막 반사 데이터가 들어 있지 않지만, 일부(단속운동 기반이 아닌) 보정 방법은 이 정보를 필요로 해요. Eyelink 1000은 이 정보를 raw 샘플의 일부로 보내도록 설정할 수 있어요. 다만 SR-Research의 Sol Simpson은 이 방식이 공식적으로 지원되거나 보장되지 않는다고 강조해요.

설정에는 최신 소프트웨어 개발 키트의 `Eyelink.dll` 설치가 필요할 수 있고, 다음 명령을 보내야 해요.

```matlab
Eyelink('command', 'link_sample_data = LEFT,RIGHT,GAZE,AREA,GAZERES,HREF,PUPIL,STATUS,INPUT,HMARKER');
Eyelink('command', 'inputword_is_window = ON');
```

원래 Eyelink2의 적외선 머리 추적 마커용이던 `HMARKER`와 TTL 라인용이던 `INPUT`이 추가 데이터를 담는 용도로 임시 활용돼요. `file_sample_data`를 설정해 raw 샘플을 `.edf` 파일에 수집할 수도 있어요.

raw 구조체 필드는 다음과 같아요.

- `raw_pupil`: 동공의 raw x, y 센서 위치
- `raw_cr`: 각막 반사의 raw x, y 센서 위치
- `pupil_area`: raw 동공 면적
- `cr_area`: raw 각막 반사 면적
- `pupil_dimension`: raw 동공의 너비와 높이
- `cr_dimension`: raw 각막 반사의 너비와 높이
- `window_position`: 센서 위 추적 창의 x, y 위치
- `pupil_cr`: `raw_pupil`과 `raw_cr` 필드에서 계산한 pupil-cr 값
- `cr_area2`: 두 번째 각막 반사 후보의 raw 면적
- `raw_cr2`: 두 번째 각막 반사 후보의 raw x, y 센서 위치

주의: 사용 중인 트래커 설정에서는 동작할 수도, 하지 않을 수도 있어요.

[역주] 원문의 "raw cornela reflection area"에서 `cornela`는 `corneal`의 오타로 보여요.
