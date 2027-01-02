# testsampletime — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/testsampletime
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [testsampletime — 눈 위치 샘플링 함수 타이밍 테스트](../../docs/PsychContributed/testsampletime.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkTests

눈 위치(eye position)를 샘플링하는 함수들의 타이밍을 테스트하는 루틴입니다.

John Palmer, 최종 수정 6/6/01

대부분의 테스트는 이 프로그램 하단에 있는 `"getsample"` 함수에 대한 것입니다. `'newfloatsampleavailable'` 및 `'newestfloatsample'`을 사용합니다.

이 테스트 프로그램을 실행하려면 초기 보정(calibration)을 수행한 뒤 `'O'`를 누르십시오. 켜졌다 꺼졌다 하는 여러 응시 타깃(fixation targets)을 바라보면 출력이 MATLAB 명령 창에 표시됩니다. 옵션으로 보정을 비활성화하고 타이밍만 측정할 수도 있습니다.

### Part 1: 세 가지 시간 기준(time base)으로 샘플 이벤트 간 시간 측정
- 샘플 내 Eyelink 타임스탬프 (항상 4 ms 간격)
- 수신 시점의 `GetSecs` 시각 (가변적, 1~6? ms)
- 샘플 수신 시 전송한 메시지의 Eyelink 타임스탬프 (마찬가지로 가변적, 1~6? ms)
  (이 마지막 시간 기준은 `EDFVIEW`를 사용해 샘플 시각을 수동으로 읽어야 합니다.)

결론: 대략 4 ms 주기로 샘플링되지만 `GetSecs` 기준으로는 변동성이 상당히 큽니다.
생각해 볼 힌트: 이 변동성은 시행(trial)마다 동일한 경우가 많습니다.

### Part 2: 주요 함수의 경과 시간 측정
특히 흥미로운 값은 기록 시작(start recording)부터 첫 번째 샘플을 가져오기까지의 시간입니다. 이 값은 안구 운동 기록과 실시간 피드백 수신 사이 지연의 상한선을 나타냅니다. 테스트에서는 이 상한선이 15~17 ms였으며, Eyelink 측에서는 실제 지연이 약 10 ms라고 제시합니다.

### Part 3: EDF 파일 검사 및 타임스탬프 검토
특히 흥미로운 값은 시작부터 첫 기록까지의 시간입니다. `startblock`에서 `synctime`까지 15 ms의 지연이 관찰되었습니다. 또한 첫 번째 샘플의 위치가 `SYNCTIME` 시점의 눈 위치로부터 2 ms 이내임을 관찰했습니다. 아울러 첫 번째 샘플은 `SYNCTIME` 메시지 이후 1 ms 미만 만에 도착합니다. 이는 DOS 기록과 Mac에서의 샘플 수신 및 메시지 전송 사이의 지연이 1~2 ms 이하임을 시사합니다. 눈 움직임과 DOS 기록 사이의 지연은 아직 측정 과제로 남아 있습니다.

### 변경 이력

- `5/29/01`: `shorteyelinkdemo`와 `testcalib`를 바탕으로 시작.
- `5/30/01`: 샘플 시간 간격 측정 추가.
- `5/31/01`: 다수 개선.
- `6/1/01`: 문서 업데이트.
- `6/4/01`: `meyelinkinit2`에서 `initwindow`의 대체 버전 사용.
- `6/5/01 fwc`: 새 툴박스 버전 1.1에 맞춰 동작하도록 변경.
- `6/6/01 v3, jp`: 전역 `"el"` 제거, `initeyelinkdefine`을 `initialize` 이후로 이동.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkTests/testsampletime.m`
