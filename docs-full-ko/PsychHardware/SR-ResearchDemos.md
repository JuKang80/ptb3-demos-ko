# SR-ResearchDemos — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SR-ResearchDemos
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SR-ResearchDemos — EyeLink 통합 데모 폴더 안내](../../docs/PsychHardware/SR-ResearchDemos.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkDemos > SR-ResearchDemos

`EyelinkToolbox:EyelinkDemos:SR-ResearchDemos`

EyeLink 시스템은 EyeLink 응용 프로그래밍 인터페이스(API)를 사용하는 이더넷(Ethernet) 연결을 통해 Display PC(Psychtoolbox를 실행하는 컴퓨터)와 EyeLink Host PC 간에 풍부한 통합 기능을 제공합니다. API는 지원 사이트에서 EyeLink Developers Kit를 다운로드하여 설치할 수 있습니다:

[EyeLink Developers Kit / API Downloads (Windows, macOS, Linux)](https://www.sr-research.com/support/thread-13.html)

### Display PC 네트워크 설정도 구성해야 합니다. 자세한 내용은 다음 링크를 참고하십시오:

[How to configure a Display PC](https://www.sr-research.com/support/thread-58.html)

Psychtoolbox는 `Psychtoolbox 루트 폴더 > PsychHardware`에 위치한 `'Eyelink Toolbox'`를 통해 EyeLink API와 인터페이스합니다. 사용자 자신의 Psychtoolbox 스크립트에 EyeLink 통합 코드를 추가하여 Host PC와 상호작용함으로써 실험에서 다음 작업을 수행할 수 있습니다:

- EyeLink 연결 초기화
- Host PC에서 EyeLink 데이터 파일(`edf`)을 열고 이름 지정
- EyeLink 전용 매개변수 설정 / 다양한 기본 옵션 변경
- Host PC를 `'Camera Setup'` 모드로 전환하여 다음 작업 수행:
  - 참가자 세팅 편의를 위해 눈 영상을 Display PC로 전송
  - 참가자 보정(calibration) / 검증(validation)용 타깃을 Display PC 모니터에 제시
- 실험자 피드백을 위해 매 시행 시작 시 텍스트, 이미지 및/또는 기타 그래픽을 Host PC로 전송
- 드리프트 확인(drift-check) / 보정(correction) 수행
- 매 시행(또는 블록) 시작 시 안구 운동 데이터 기록 시작
- 시행 중 이벤트 시각을 표시하기 위해 `edf` 파일에 메시지 기록
- Data Viewer와의 풍부한 통합을 위해 `edf` 파일에 메시지 기록
- 매 시행(또는 블록) 종료 시 기록 중지
- 세션 종료 무렵 `edf` 파일을 닫고 사본을 Display PC로 전송
- EyeLink 연결 닫기

EyeLink 통합은 시선 연동(gaze-contingent) 실험을 위한 안구 운동 데이터의 온라인(실시간) 접근도 지원합니다.

전형적인 과제에서는 시행 단위(trial-by-trial)로 안구 운동을 EyeLink Host PC에 기록합니다. 즉, 시행 시작 시 기록을 시작하고 시행 종료 시 기록을 중지합니다. 이 방식을 사용하면 시행 사이에 선택적인 드리프트 확인/보정을 수행하고 이미지를 Host PC로 전송할 수 있습니다. 그러나 이러한 시행 기반 기록은 고정 시행 간 간격(fixed ITI)이 필요한 패러다임에는 적합하지 않을 수 있습니다. 그런 경우에는 블록 전체 또는 세션 전체에 걸쳐 연속적으로 기록할 수 있습니다.

### EyeLink Toolbox에 포함된 EyeLink 통합 Psychtoolbox 데모 목록은 다음과 같습니다:

#### `SimplePicture` — `Eyelink_SimplePicture.m`

화면에 이미지가 제시되는 동안 안구 운동을 기록하는 간단한 EyeLink 통합 데모입니다. 각 시행은 스페이스바나 버튼을 누르면 종료됩니다.

다음을 수행하는 방법을 보여줍니다:
- Host PC에 기본값이 아닌 IP 주소 사용
- 기본 보정/검증/드리프트 보정 과녁(bull's eye) 타깃을 이미지(Thaler et al., 2013에서 권장한 타깃)로 교체
- 보정 타깃 및 피드백 비프음 켜기/끄기 설정
- 사본을 Display PC로 전송할 때 `edf` 파일 이름 변경

---

#### `GazeContingent` — 이더넷 링크를 통한 실시간 온라인 샘플 및 이벤트 시선 데이터 접근

기본적인 EyeLink 통합은 안구 운동 데이터를 EyeLink Host PC에 저장하고 세션이 끝날 때 EyeLink 데이터 파일 사본을 Display PC로 전송하는 과정을 포함합니다. EyeLink 안구 운동 데이터는 `SAMPLES`(트래커 샘플링 속도에 따라 매 샘플마다 기록되는 눈 위치)와 `EVENTS`(EyeLink 온라인 파서가 감지한 도약(saccade), 응시(fixation), 깜빡임(blink))로 구성됩니다. 그러나 Host PC에 데이터를 계속 저장하면서 동시에 시선 연동 과제를 위해 Psychtoolbox가 안구 운동 데이터에 온라인으로 접근하는 것도 가능합니다.

##### 온라인으로 안구 데이터에 접근하는 두 가지 방법이 있습니다:

**(1)** 함수 쌍 `Eyelink('GetNextDataType')` / `Eyelink('GetFloatData')`를 루프로 호출하여 버퍼링된 `EVENTS`와 `SAMPLES` 데이터에 접근하는 방식

다음과 같은 경우에 버퍼링된 데이터를 사용하십시오:
- **a)** 단 하나의 연속 `SAMPLE`도 놓치지 않고 온라인으로 모두 가져와야 하는 경우
- **b)** 온라인으로 `EVENT` 데이터(응시/도약/깜빡임 이벤트)를 가져와야 하는 경우

참고로 버퍼링된 이벤트 데이터는 속도/가속도를 계산하는 데 드는 시간 때문에 온라인으로 사용 가능해지기까지 약간의 시간이 걸릴 수 있습니다. 가능한 한 빠르게 온라인 시선 위치를 가져와야 하거나 모든 `SAMPLES`나 다른 `EVENTS`를 가져올 필요가 없다면 옵션 (2)를 사용하십시오.

버퍼링된 데이터를 사용할 때는 버퍼를 본격적으로 사용하기 전에 약 100ms 동안 해당 함수 쌍을 루프로 돌려 버퍼의 오래된 데이터를 비우는 것이 권장되며, 이렇게 하면 가장 최신의 `EVENTS` 또는 `SAMPLES`에 접근할 수 있습니다.

##### 버퍼링된 데이터를 사용하는 데모:

- **`BufferedEndSacEvents` — `Eyelink_BufferedEndSacEvents.m`**
  버퍼에서 온라인 `EVENTS`를 가져오는 방법을 보여주는 간단한 EyeLink 시선 연동 데모입니다. 각 시행에서 이미지 위에 빨간색 시선 연동 점이 겹쳐 표시됩니다. 점의 위치는 감지된 각 도약(saccade)의 끝 x, y 좌표를 기반으로 온라인으로 갱신됩니다. 각 시행은 스페이스바를 누르면 종료됩니다.

- **`BufferedFixUpdateEvents` — `Eyelink_BufferedFixUpdateEvents.m`**
  버퍼에서 온라인 이벤트를 가져오는 방법을 보여주는 간단한 EyeLink 시선 연동 데모입니다. 각 시행에서 이미지 위에 빨간색 시선 연동 점이 겹쳐 표시됩니다. 점의 위치는 `FIXUPDATE` 이벤트를 통해 50ms마다 온라인으로 갱신되는 응시(fixation)의 평균 x, y 좌표를 기반으로 합니다. (`EyeLink Programmers Guide 매뉴얼 > Experiment Templates Overview > Control > Fixation Update Events` 참고.) 각 시행은 스페이스바를 누르면 종료됩니다.

  `FIXUPDATE` 이벤트는 현재 진행 중인 응시에 대한 갱신 정보를 일정 간격으로 전송합니다. 기본적으로 50ms 간격이 사용됩니다. 첫 번째 갱신은 응시 시작 후 한 갱신 간격이 지난 뒤에 전송되며, 마지막 갱신은 응시가 끝날 때 전송됩니다. 이 데모는 `FIXUPDATE` 이벤트를 사용해 각 응시 구간에 걸친 평균 시선 x, y 위치를 얻습니다.

- **`FixWindowBufferedSamples` — `Eyelink_FixWindowBufferedSamples.m`**
  버퍼에서 온라인 시선 `SAMPLES`를 가져오는 방법을 보여주는 EyeLink 시선 연동 데모입니다. 각 시행에서 중앙 십자선(crosshairs)이 표시되며, 시선이 중앙 정사각형 영역 내에서 500ms 동안 연속 감지되거나 스페이스바를 누를 때까지 유지됩니다. 그 후 이미지가 제시되며 스페이스바를 누르면 시행이 종료됩니다.

**(2)** 함수 쌍 `Eyelink('NewFloatSampleAvailable')` / `Eyelink('NewestFloatSample')`을 루프로 호출하여 온라인에서 가장 최신 `SAMPLES`에 빠르게 접근하는 방식

온라인 눈 위치(예: `GAZE` 데이터)를 가능한 한 빠르게 가져와야 할 때 이 옵션을 사용하십시오. 이 옵션은 모든 연속 `SAMPLE`을 빠짐없이 가져오는 것을 보장하지 않으며(Display PC에서 루프가 얼마나 빠르게 실행되는지에 따라 달라짐), `EVENT` 확인 기능도 제공하지 않습니다.

##### 빠른 샘플(위 옵션 2)을 사용하는 데모:

- **`GCfastSamples` — `Eyelink_GCfastSamples.m`**
  빠른 온라인 `SAMPLES`를 가져오는 방법을 보여주는 간단한 EyeLink 시선 연동 데모입니다. 각 시행에서 이미지 위에 빨간색 시선 연동 점이 겹쳐 표시됩니다. 점의 위치는 온라인으로 가져온 가장 최신 시선 `SAMPLE`의 x, y 좌표를 기반으로 갱신됩니다. 각 시행은 스페이스바를 누르면 종료됩니다.

- **`FixWindowFastSamples` — `Eyelink_FixWindowFastSamples.m`**
  빠른 온라인 시선 샘플을 가져오는 방법을 보여주는 EyeLink 시선 연동 데모입니다. 각 시행에서 중앙 십자선이 표시되며, 시선이 중앙 정사각형 영역 내에서 500ms 동안 연속 감지되거나 스페이스바를 누를 때까지 유지됩니다. 그 후 이미지가 제시되며 스페이스바를 누르면 시행이 종료됩니다.

---

#### `SimpleVideo` — `Eyelink_SimpleVideo.m`

EyeLink 통합 및 애니메이션 보정/드리프트 확인/보정 타깃을 사용하는 간단한 비디오 데모입니다. 각 시행에서 화면에 비디오 자극이 제시되는 동안 안구 운동을 기록합니다. 각 시행은 스페이스바를 누르거나 비디오 재생이 끝나면 종료됩니다. 3개의 시행 각각에서 서로 다른 드리프트 확인/보정 애니메이션 타깃이 사용됩니다.

Data Viewer의 `'Trial Play Back Animation'` 보기에서 비디오 파일을 재생할 수 있도록 메시지를 전송하는 방법을 보여줍니다. 또한 다음과 같이 애니메이션 타깃을 사용하는 방법을 보여줍니다:
- 기본 보정/검증/드리프트 확인(또는 드리프트 보정) 타깃을 비디오 파일로 교체
- 시행마다 드리프트 확인/보정 비디오 파일 갱신

#### `StereoPicture` — `Eyelink_StereoPicture.m`

스테레오(입체) 제시를 위한 EyeLink 통합 데모입니다. 스테레오 자극을 제시하는 동안 수동적으로 안구 운동을 기록합니다. 분할 화면(split-screen) 모드와 듀얼 모니터 구성을 모두 지원합니다. 각 시행은 스페이스바를 누르면 종료됩니다. 동일한 눈 창 보기에 좌안과 우안이 모두 겹쳐 표시되도록 Data Viewer와 통합됩니다. 분할 화면 양쪽 또는 듀얼 모니터 구성의 양쪽 모니터에서 보정하는 방법을 보여줍니다.

#### `MRI_BlockRecord` — `Eyelink_MRI_BlockRecord.m`

EyeLink 통합이 포함된 간단한 MRI 데모입니다. 3개 시행씩 2개 블록으로 총 6개 시행이 제시됩니다. 시행 길이는 5.5초이며 이 중 4초 동안 자극이 제시됩니다. 블록은 드리프트 확인으로 시작하여 중앙 십자선 제시로 이어집니다. MRI 트리거(이 데모에서는 키보드 `'t'` 키)를 기다리는 동안 안구 운동이 기록됩니다. 트리거가 수신되면 자극이 제시됩니다. 각 4초 자극 사이에 십자선을 제시하여 고정 ITI를 유지합니다. 안구 운동은 시행 단위가 아니라 블록 전체에 걸쳐 기록됩니다.

다음을 수행하는 방법을 보여줍니다:
- MRI 보어(bore)가 화면 일부를 가리는 경우 모든 타깃이 보이도록 보정/검증 타깃의 분포 범위 축소
- 선택적 온라인 드리프트 보정 적용(`EyeLink 1000 Plus User Manual` 3.11.2절 참고)

#### `PursuitTarget` — `Eyelink_PursuitTarget.m`

타깃이 화면을 가로질러 정현파 형태로 움직이는 동안 안구 운동을 기록하는 부드러운 추종(smooth pursuit) EyeLink 통합 데모입니다. 각 시행은 5초 후 종료됩니다.

다음을 수행하는 방법을 보여줍니다:
- 각 시행 전에 드리프트 확인/보정 타깃 위치 변경
- Data Viewer의 Play Back Animation 보기용 이동 타깃 생성
- Data Viewer의 Temporal Graph 보기 및 샘플 보고서용 동적 타깃 위치 생성
- Data Viewer용 동적 관심 영역(dynamic interest areas) 생성

---

참고문헌: Thaler L, Schutz AC, Goodale MA, Gegenfurtner KR. What is the best fixation target? The effect of target shape on stability of fixational eye movements. *Vision Res.* 2013; 76: 31–42.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkDemos/SR-ResearchDemos/Contents.m`
