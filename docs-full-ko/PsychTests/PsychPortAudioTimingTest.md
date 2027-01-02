# PsychPortAudioTimingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudioTimingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudioTimingTest — PsychPortAudio 소리 시작 타이밍 테스트](../../docs/PsychTests/PsychPortAudioTimingTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
PsychPortAudioTimingTest([exactstart=1][, deviceid=-1][, latbias=0][, waitframes][, useDPixx=0][, triggerLevel=0.01][, reqlatencyclass=2])
```

`PsychPortAudio` 사운드 드라이버의 소리 시작 타이밍 신뢰성과 소리 시작 지연 시간(onset latency)을 테스트하는 스크립트입니다.

이 스크립트는 드라이버를 저지연·고타이밍 정밀도로 구성한 뒤, 디스플레이의 흑백 전환과 정확히 동기화하여 비프음을 출력하려고 시도하는 10회의 시행을 실행합니다.

이 테스트를 사용하려면 측정 장비가 필요합니다. CRT 디스플레이 왼쪽 상단 모서리에 부착된 포토다이오드, 스피커에 부착된 마이크, 그리고 포토다이오드와 마이크의 신호를 기록·측정할 오실로그래프(oscillograph)가 필요합니다.

일부 매개변수는 조정이 필요할 수 있습니다. 최상의 결과를 얻으려면 `help InitializePsychSound`에 설명된 대로 환경을 설정했는지 확인하십시오.

### 선택적 매개변수

- `'exactstart'`:
  - `0` – 즉시 시작하여 절대 지연 시간을 측정합니다.
  - `1` – 예약된 소리 시작의 정확도를 테스트합니다(기본값).
- `'deviceid'`:
  - `-1` – 최적의 장치를 자동 선택합니다(기본값).
  - `>= 0` – 지정한 출력 장치를 선택합니다. 장치 목록은 `PsychPortAudio('GetDevices')`를 참조하십시오.
- `'latbias'`: 하드웨어 고유 지연 편향(latency bias)입니다. 측정으로 결정하며, 지정하면 `PsychPortAudio`가 이를 보정할 수 있습니다. 단위는 초이며 기본값은 `0`입니다.
- `'waitframes'`: 비프음과 플래시를 출력하기 전에 대기할 시간(비디오 리프레시 간격 단위)입니다. 생략하면 일반적으로 안전한 기본값이 사용됩니다.
- `'useDPixx'`:
  - `1` – DataPixx 장치를 사용하여 시각 자극 시작 대비 실제 오디오 시작 시각을 자동으로 측정합니다.
  - `0` – DataPixx를 사용하지 않습니다(기본값).
- `'triggerLevel'`: DataPixx가 소리 시작을 감지하는 음향 신호 진폭입니다. `exactstart == 0`이면 기본값은 `0.01`(최대 진폭의 1%)이고, 그렇지 않으면 보정 과정을 통해 자동 감지됩니다. 사용하는 환경에 맞게 조정이 필요할 가능성이 높습니다. DataPixx가 측정한 오디오 시작 델타가 `PsychPortAudio`가 보고한 예상 델타보다 훨씬 작거나 거의 0이라면 `triggerLevel`이 너무 낮을 수 있으므로, 신호와 노이즈를 구분할 수 있도록 약간 더 높은 임계값을 시도해 보아야 합니다. 너무 높은 값은 스크립트가 멈추는(hang) 원인이 될 수 있습니다. 실제로는 `0.01`~`0.1` 사이의 수준에서 좋은 결과를 얻을 수 있습니다. `'useDPixx'` 플래그를 `2`로 설정하면 DataPixx가 캡처한 파형도 함께 플롯되므로 최적의 `triggerLevel`을 선택하는 데 도움이 됩니다.
- `'reqlatencyclass'`: `reqlatencyclass` 매개변수의 재정의 설정입니다. 기본적으로 저지연 / 고타이밍 정밀도 모드의 독점 장치 접근을 위해 `reqlatencyclass = 2`가 사용됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/PsychPortAudioTimingTest.m`
