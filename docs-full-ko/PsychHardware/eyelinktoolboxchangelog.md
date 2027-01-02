# eyelinktoolboxchangelog — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/eyelinktoolboxchangelog
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [eyelinktoolboxchangelog — EyelinkToolbox 변경 이력](../../docs/PsychHardware/eyelinktoolboxchangelog.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox

`EyelinkToolbox`의 연혁 및 변경 사항 목록입니다.

### 2024년 2월
- 전반에 걸친 다양한 개선 및 수정 사항을 반영했습니다.
- `EyelinkBasic` 업데이트 — 다음 기능을 지원합니다:
  - 파일에서 불러온 정적(static) 보정 타깃 이미지
  - 미디어 파일에서 불러온 애니메이션(animated) 보정 타깃
  - `Screen()`이 지원하는 스테레오 모드(stereomodes)
- `EyelinkDemos/SR-ResearchDemos/` 업데이트:
  - 기존 구버전 예제를 사용 중단(deprecated) 처리했습니다.
  - 개선된 예제를 추가했습니다:
    - `GazeContingent/FixWindowBufferedSamples`
    - `GazeContingent/FixWindowFastSamples`
    - `GazeContingent/GCBufferedEvents`
    - `GazeContingent/GCFastSamples`
    - `MRI_BlockRecord`
    - `PursuitTarget`
    - `SimplePicture`
    - `SimpleVideo`

### 2010년 7월
- 기본적으로 콜백(callback) 사용을 활성화했습니다.
- 새로운 콜백 버전과 동작하도록 데모를 개편했습니다.
- 전반적인 코드 정리를 수행했습니다.

### 2009년 3월
- 원시 샘플(raw sample) 구조체 접근 기능을 완성했습니다.
- `LOST_DATA_EVENT` 지원을 추가했습니다.
- `GetQueuedData`를 추가했습니다.
- 실험적 카메라 영상 캡처 기능을 추가했습니다.

### 버전 2, 2006년 10월
- OpenGL Toolbox용 베타 버전을 갱신했습니다.

### 버전 2, 2006년 6월
- OpenGL Toolbox용 베타 버전입니다.

### 버전 1.4.5 (2003-xx-xx)
- `geteyelinktime`에서 `usemaxwait` 설정 시의 사소한 오류를 수정했습니다.

### 버전 1.4.4 (2002-11-27)
- `eyelink.dll`의 더미 모드(dummy mode) 버그(EyeLink 소프트웨어 비호환성으로 인한 문제)를 수정했습니다.
- `eyelinkeventexample`이 이제 Mac과 PC 모두에서 동작합니다.
- `eyelinkoneliners`에 새 함수 `dummymodedlg`를 추가했으며, 이제 일부 예제에서 EyeLink가 연결되어 있지 않을 때 더미 모드로 실행할지 묻는 데 사용됩니다.

### 버전 1.4.3 (2002-11-26)
- `eyelink.dll` PC 베타 버전을 포함합니다.
- Eyelink Demo 실험에 PC 지원을 추가했습니다.
- 드리프트 보정(drift correction) 루프를 구현하는 `dodriftcorrection` 함수를 추가했습니다.
- `getkeyforeyelink`를 PC 호환으로 만들었습니다.
- `getkeyforeyelinktest`를 약간 수정했습니다.

알려진 버그:
- PC에서는 이미지 모드 표시 중 운영자 PC(operator PC)와 피험자 PC(subject PC) 간 통신이 이루어지지 않습니다.
- `eyelinkeventexample`은 PC에서 동작하지 않습니다.
- PC에는 내장 드리프트 보정 및 `trackersetup` 함수가 구현되어 있지 않습니다.
- PC 버전은 수정된 `getchar.dll`이 필요합니다!
- 소리가 원래의 EyeLink 소리가 아닙니다.

### 버전 1.4.2 (2002-11-10, 로컬 릴리스 전용) / 버전 1.4.1 (2002-10-18, 로컬 릴리스 전용)
- `dotrackersetup.m`: 이제 특정 트래커 모드로 바로 진입할 수 있습니다. 이 옵션은 완전히 테스트되지 않았습니다. `'sendkey'` 매개변수를 생략하면 기존과 동일하게 동작합니다.
- C 루틴 호출에 맞추기 위해 `'getnextdatatype'`에 더해 `'getnextdata'` 호출을 추가했습니다.
- `button [,time] = Eyelink('lastbuttonpress')`가 요청 시 이제 시각(`time`)을 올바르게 보고합니다(이전 버전에서는 우변에 잘못된 `time` 매개변수가 있었습니다).
- 초기화 및 `openfile` 함수에서 불필요한(오류가 아닌) 메시지를 제거했습니다.
- `getnextdata`와 함께 사용할 수 있도록 `initeyelinkdefaults`에 이벤트 유형을 추가했습니다.
- `PsychToolbox` 2.5.2 및 사전 릴리스 `screen` 2.5.3에서 테스트했습니다.

`PsychToolbox` 스타일의 새로운 폴더 및 하위 폴더 명명 체계:
- `EyelinkToolbox`
  - `EyelinkTests`
  - `EyelinkSounds`
  - `EyelinkBasic`
  - `EyelinkDemos`
  - `EyelinkOneLiners`

새 함수:
```matlab
time = Eyelink('requesttime')
time = Eyelink('readtime')

result = Eyelink('buttonstates')
[result = ]Eyelink('flushkeybuttons'[, enablebuttons = 0])
```
- 유틸리티 함수 `windowsize`

새 테스트:
- `EXGetEyeLinkTime.m`
- `testbutton.m`

데모 변경 사항:
- `eyelinkexample`이 이제 BRMIC 논문에 실린 버전과 동일합니다.
- `eyelinkdemo` 실험을 약간 수정했습니다.

코드 제작/테스트에 사용된 소프트웨어:
- Mac OS 9.2.2
- C 컴파일러: `CodeWarrior` 6.1
- Matlab 5.2.1
- 운영자 PC: `EyeLink` 2.04
- `PsychToolbox` 2.5.2

### 버전 1.3.0 (2002-07-25)
- 제한적 릴리스(limited release)입니다.

### 버전 1.2.0 (2001-06-28)
코드 제작/테스트에 사용된 소프트웨어:
- Mac OS 9.1
- C 컴파일러: `CodeWarrior` 6.1
- Matlab 5.2.1
- 운영자 PC: `EyeLink` 2.04
- `PsychToolbox` 2.44

변경 사항:
- 온라인 문서를 갱신했습니다.
- John Palmer가 제공한 몇 가지 테스트 프로그램을 추가했습니다.
- John Palmer의 `SimpleStepExperiment`를 데모에 추가했습니다.
- 데모 실험들을 재구성했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/eyelinktoolboxchangelog.m`
