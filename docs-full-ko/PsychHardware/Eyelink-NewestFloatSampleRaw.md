# Eyelink('NewestFloatSampleRaw') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-NewestFloatSampleRaw
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('NewestFloatSampleRaw') — 최신 float 샘플과 raw 센서 데이터 가져오기](../../docs/PsychHardware/Eyelink-NewestFloatSampleRaw.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[sample, raw] = Eyelink('NewestFloatSampleRaw' [, eye])
```

`Eyelink('NewestFloatSample')`와 동일하지만 raw 샘플 데이터를 추가로 반환합니다.
raw 값을 가져올 눈을 `EyelinkInitDefaults`가 반환하는 `LEFT_EYE` 또는 `RIGHT_EYE`로 지정합니다. 이 인자를 생략하는 방식은 더 이상 권장되지 않습니다(deprecated).

일반 샘플에는 각막 반사(corneal reflection) 데이터가 포함되어 있지 않지만, 일부(비도약안구운동 기반, non-saccade-based) 캘리브레이션 방법에서는 이 정보가 필요합니다.
EyeLink 1000은 이 정보를 `'raw'` 샘플의 일부로 전송하도록 구성할 수 있습니다.
SR-Research의 Sol Simpson은 이 기능이 공식적으로 지원되거나 보장되지 않는다는 점을 강조합니다.

1. 최신 소프트웨어 개발자 키트(SDK)에서 `Eyelink.dll`을 설치해야 할 수 있습니다:
   - Windows: https://www.sr-support.com/forums/showthread.php?t=6
   - OS X: https://www.sr-support.com/forums/showthread.php?t=15
2. 다음 명령을 실행합니다.

   ```matlab
   Eyelink('command', 'link_sample_data = LEFT,RIGHT,GAZE,AREA,GAZERES,HREF,PUPIL,STATUS,INPUT,HMARKER');
   Eyelink('command', 'inputword_is_window = ON');
   ```

   추가 정보:
   - `HMARKER`(원래 EyeLink 2의 적외선 머리 추적 마커용)와 `INPUT`(원래 TTL 라인용)이 추가 데이터를 담도록 임시 변통(jury-rigged)되어 사용됩니다.
   - `.edf` 파일에도 raw 샘플을 수집하려면 `file_sample_data`를 함께 설정할 수 있습니다.

   `raw` 구조체 필드:
   - `raw_pupil`: 동공의 raw x, y 센서 위치
   - `raw_cr`: 각막 반사의 raw x, y 센서 위치
   - `pupil_area`: raw 동공 면적
   - `cr_area`: raw 각막 반사 면적
   - `pupil_dimension`: raw 동공의 너비, 높이
   - `cr_dimension`: raw 각막 반사의 너비, 높이
   - `window_position`: 센서 위 추적 창(tracking window)의 x, y 위치
   - `pupil_cr`: `raw_pupil`과 `raw_cr` 필드에서 계산한 `pupil - cr` 값
   - `cr_area2`: 두 번째 각막 반사 후보의 raw 면적
   - `raw_cr2`: 두 번째 각막 반사 후보의 raw x, y 센서 위치

   주의(CAUTION): 사용 중인 환경과 트래커에서는 동작할 수도, 동작하지 않을 수도 있습니다.
