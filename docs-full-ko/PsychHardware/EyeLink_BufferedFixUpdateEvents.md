# EyeLink_BufferedFixUpdateEvents — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EyeLink_BufferedFixUpdateEvents
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EyeLink_BufferedFixUpdateEvents — 버퍼 FIXUPDATE 이벤트 시선 연동 데모](../../docs/PsychHardware/EyeLink_BufferedFixUpdateEvents.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkDemos > SR-ResearchDemos > GazeContingent > GCBufferedEvents > BufferedFixUpdateEvents

버퍼에서 온라인 이벤트를 가져오는 방법을 보여주는 간단한 EyeLink 시선 연동(gaze-contingent) 데모입니다.
각 시행(trial)에서는 이미지가 제시되며, 그 위에 빨간색 시선 연동 점(dot)이 겹쳐 표시됩니다.
이 점의 위치는 `FIXUPDATE` 이벤트를 통해 50ms마다 실시간(온라인)으로 갱신되는 Fixation(응시)의 평균 x, y 좌표를 기반으로 결정됩니다.
자세한 내용은 EyeLink Programmers Guide 매뉴얼 > Experiment Templates Overview > Control > Fixation Update Events를 참조하십시오.
각 시행은 스페이스바를 누르면 종료됩니다.

`FIXUPDATE` 이벤트는 현재 진행 중인 Fixation에 대한 갱신 정보를 일정한 간격으로 전송합니다. 기본적으로 50ms 간격이 사용됩니다.
첫 번째 갱신은 Fixation 시작 후 한 갱신 간격이 지난 시점에 전송되며, 마지막 갱신은 Fixation 종료 시점에 전송됩니다. 이 데모는 `FIXUPDATE` 이벤트를 사용하여 각 Fixation 구간 동안 평균화된 시선(Gaze) x, y 위치를 가져옵니다.

### 사용법

```matlab
Eyelink_BufferedFixUpdateEvents(screenNumber)
```

`screenNumber`는 `PsychImaging('OpenWindow', ...)`에 특정 값을 전달하는 데 사용할 수 있는 선택적 매개변수입니다.
`screenNumber`를 지정하지 않거나 `isempty(screenNumber)`인 경우, 기본값으로 다음 값이 사용됩니다.

```matlab
screenNumber = max(Screen('Screens'));
```

이 데모는 `'GetNextDataType'`/`'GetFloatData'` 함수 쌍을 사용하며, 이를 통해 다음과 같은 버퍼링된 Sample 및 이벤트에 접근할 수 있습니다(EyeLink Programmers Guide 매뉴얼 > Data Structures > FEVENT 참조).

- `STARTBLINK` `3` (깜빡임 시작)
- `ENDBLINK` `4` (깜빡임 종료)
- `STARTSACC` `5` (Saccade 시작)
- `ENDSACC` `6` (Saccade 종료)
- `STARTFIX` `7` (Fixation 시작)
- `ENDFIX` `8` (Fixation 종료)
- `FIXUPDATE` `9` (Fixation 진행 중 Fixation 갱신)
- `SAMPLE_TYPE` `200` (Sample)
- `MISSING_DATA` `-32768` (누락 데이터)

다음과 같은 경우에 버퍼링된 데이터를 사용합니다.
- a) 연속된 모든 개별 Sample을 실시간으로 하나도 빠짐없이 가져와야 할 때
- b) 이벤트 데이터(예: Fixation/Saccade/Blink 이벤트)를 실시간으로 가져와야 할 때

속도와 가속도를 계산하는 데 걸리는 시간 때문에 일부 버퍼링된 이벤트 데이터는 실시간으로 사용 가능해지기까지 다소 시간이 걸립니다. 실시간 시선(Gaze) 위치를 가능한 한 빠르게 가져와야 하거나, 이후의 모든 연속 Sample이나 기타 이벤트를 가져올 필요가 없다면 `GCfastSamples.m` 예제에 나와 있는 것처럼 `Eyelink('NewFloatSampleAvailable')` / `Eyelink('NewestFloatSample')` 함수 쌍을 사용하십시오.

---

### `'GetNextDataType'`/`'GetFloatData'` 함수 쌍으로 사용할 수 있는 이벤트 구조체 및 필드

#### `STARTBLINK`, `STARTSACC`, `STARTFIX`

- `type`: 이벤트에 할당된 번호 (`STARTBLINK=3`, `STARTSACC=5`, `STARTFIX=7`)
- `eye`: 눈 구분 (`0`=왼쪽 눈, `1`=오른쪽 눈)
- `sttime`: 이벤트 시작 시간

#### `ENDBLINK`

- `type`: 이벤트에 할당된 번호 (`ENDBLINK=4`)
- `eye`: 눈 구분 (`0`=왼쪽 눈, `1`=오른쪽 눈)
- `sttime`: 이벤트 시작 시간
- `entime`: 이벤트 종료 시간

#### `ENDSACC`

- `type`: 이벤트에 할당된 번호 (`ENDSACC=6`)
- `eye`: 눈 구분 (`0`=왼쪽 눈, `1`=오른쪽 눈)
- `sttime`: 이벤트 시작 시간
- `entime`: 이벤트 종료 시간
- `gstx`: Saccade 시작 x 시선(Gaze) 위치
- `gsty`: Saccade 시작 y 시선(Gaze) 위치
- `genx`: Saccade 종료 x 시선(Gaze) 위치
- `geny`: Saccade 종료 y 시선(Gaze) 위치
- `supd_x`: Saccade 시작 x `'pixel per degree'` 값
- `supd_y`: Saccade 시작 y `'pixel per degree'` 값
- `eupd_x`: Saccade 종료 x `'pixel per degree'` 값
- `eupd_y`: Saccade 종료 y `'pixel per degree'` 값

#### `FIXUPDATE`, `ENDFIX`

- `type`: 이벤트에 할당된 번호 (`FIXUPDATE=9`, `ENDFIX=8`)
- `eye`: 눈 구분 (`0`=왼쪽 눈, `1`=오른쪽 눈)
- `sttime`: 이벤트 시작 시간
- `entime`: 이벤트 종료 시간
- `gavx`: Fixation 동안의 평균 x 시선(Gaze) 위치
- `gavy`: Fixation 동안의 평균 y 시선(Gaze) 위치
- `ava`: 평균 동공 크기(pupil size)
- `supd_x`: Fixation 시작 x `'pixel per degree'` 값
- `supd_y`: Fixation 시작 y `'pixel per degree'` 값
- `eupd_x`: Fixation 종료 x `'pixel per degree'` 값
- `eupd_y`: Fixation 종료 y `'pixel per degree'` 값

#### `SAMPLE_TYPE`

- `time`: Sample 시간
- `type`: `SAMPLE=200`
- `pa`: `[왼쪽 눈 동공 크기, 오른쪽 눈 동공 크기]`
- `gx`: `[왼쪽 시선 x, 오른쪽 시선 x]`
- `gy`: `[왼쪽 시선 y, 오른쪽 시선 y]`
- `rx`: x `'pixel per degree'` 값
- `ry`: y `'pixel per degree'` 값
- `buttons`: 버튼 상태 및 변경 사항
- `hdata`: 8개 필드로 이루어진 목록을 포함합니다. 처음 4개 값만 중요합니다: `[미보정 타깃 스티커 x, 미보정 타깃 스티커 y, 타깃 스티커 거리(mm), 타깃 플래그]`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkDemos/SR-ResearchDemos/GazeContingent/GCBufferedEvents/BufferedFixUpdateEvents/EyeLink_BufferedFixUpdateEvents.m`
