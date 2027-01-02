# PsychPortAudioDataPixxTimingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudioDataPixxTimingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudioDataPixxTimingTest — DataPixx 기반 PsychPortAudio 타이밍 테스트](../../docs/PsychTests/PsychPortAudioDataPixxTimingTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
PsychPortAudioDataPixxTimingTest([waitTime = 1][, exactstart=1][, deviceid=-1][, latbias=0][, triggerLevel=0.01][, reqlatencyclass=2])
```

`PsychPortAudio` 사운드 드라이버의 소리 시작 타이밍 신뢰성과 소리 시작 지연 시간(onset latency)을 테스트하는 스크립트입니다.

이 스크립트는 드라이버를 저지연·고타이밍 정밀도로 구성한 뒤, 디스플레이의 흑백 전환과 정확히 동기화하여 비프음을 출력하려고 시도하는 10회의 시행(trial)을 실행합니다.

이 테스트를 사용하려면 측정 장비가 필요합니다. USB 연결 케이블로 컴퓨터에 연결된 VPixx Technologies의 DataPixx 장치와, 사운드 데이터를 전달하기 위해 사운드 카드의 라인 출력(line-out) 잭과 DataPixx의 라인 입력(line-in) 잭을 연결하는 케이블이 필요합니다. DataPixx는 `PsychPortAudio`/사운드 카드의 오디오 출력을 수신해 타임스탬프를 찍고 계산된 타이밍 데이터를 USB로 컴퓨터에 전송합니다.

일부 매개변수, 특히 `'triggerLevel'` 매개변수는 조정이 필요할 수 있습니다.

### 선택적 매개변수

- `'waitTime'`: 소리를 재생하기 전에 대기할 시간(초)입니다. 생략하면 기본값 1초가 사용됩니다.
- `'exactstart'`:
  - `0` – 즉시 시작하여 절대 지연 시간을 측정합니다.
  - `1` – 예약된 소리 시작의 정확도를 테스트합니다(기본값).
- `'deviceid'`:
  - `-1` – 최적의 장치를 자동 선택합니다(기본값).
  - `>= 0` – 지정한 출력 장치를 선택합니다. 장치 목록은 `PsychPortAudio('GetDevices')`를 참조하십시오.
- `'latbias'`: 하드웨어 고유 지연 편향(latency bias)입니다. 측정으로 결정하며, 지정하면 `PsychPortAudio`가 이를 보정할 수 있습니다. 단위는 초이며 기본값은 `0`입니다.
- `'triggerLevel'`: DataPixx가 소리 시작을 감지하는 음향 신호 진폭입니다. `exactstart == 0`이면 기본값은 `0.01`(최대 진폭의 1%)이고, 그렇지 않으면 보정 과정을 통해 자동 감지됩니다. 사용하는 환경에 맞게 조정이 필요할 가능성이 높습니다.
- `'reqlatencyclass'`: `reqlatencyclass` 매개변수의 재정의 설정입니다. 기본적으로 저지연 / 고타이밍 정밀도 모드의 독점 장치 접근을 위해 `reqlatencyclass = 2`가 사용됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/PsychPortAudioDataPixxTimingTest.m`
