# MaxPriority

- **원문 URL**: https://psychtoolbox.org/docs/MaxPriority
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `MaxPriority` 문서 전체 요약·재구성 (호출 문법, 함수명 대소문자 무시 규칙, OS X·Windows·Linux별 반환 우선순위 및 주의사항, 관련 함수). 참고: 원문 하단 공식 경로는 `Psychtoolbox/PsychPriority/MaxPriority.m`이며, 인자 생략 시 동작·목록 외 함수명 처리·Windows 조합별 세부 분기 및 최신 OS 변경 사항은 원문 미기재(`미확인`).

## 개요

`MaxPriority`는 하나 이상의 함수 이름 목록을 순서와 무관하게 전달받아, 현재 컴퓨터에서 지정한 모든 함수가 정상적으로 동작할 수 있는 **최대 `priorityLevel`**을 반환합니다. (공식 경로: `Psychtoolbox/PsychPriority/MaxPriority.m`)

```matlab
priorityLevel = MaxPriority([windowPtrOrScreenNumber], ['WaitBlanking'], ['PeekBlanking'], ...
                            ['BlankingInterrupt'], ['SetClut'], ['ClutMovie'], ...
                            ['SND'], ['sound'], ['speak'], ...
                            ['GetSecs'], ['WaitSecs'], ['cputime'], ...
                            ['KbCheck'], ['KbWait'], ['CharAvail'], ['GetChar'], ...
                            ['EventAvail'], ['GetClicks'], ['GetMouse'], ['GetTicks'])
```

- 원문은 `RUSH`를 호출하기 전에 함께 실행할 함수들과 호환되는 최고 `priorityLevel`을 고르기 위해 `MaxPriority`를 사용하도록 안내합니다.
- 함수 이름 비교는 **대소문자를 구분하지 않습니다(case-insensitive)**.
- **[역주]** 원문은 `RUSH` 호출 전 사용을 전제로 설명하며, 인자 목록에 `WaitBlanking`, `PeekBlanking`, `BlankingInterrupt`, `SetClut`, `ClutMovie`, `EventAvail` 등 구버전 Psychtoolbox(PTB-2 / Mac OS 9) 시절 함수명이 포함되어 있습니다. 현재 PTB-3에서는 `Rush` 대신 `Priority()`를 직접 사용하는 것이 권장되며, 구형 `Screen` 블랭킹·CLUT 명령은 `Flip` 등 최신 API로 대체되었습니다.

## 운영체제별 동작 및 주의사항

### macOS (원문 표기: OS X)
- OS X에서는 모든 우선순위 단계가 모든 함수에 대해 안전하므로 `MaxPriority`는 항상 최고 우선순위 단계인 **`9`**를 반환합니다.
- 다른 운영체제와의 호환성을 유지하기 위해 스크립트에 상수 `9`를 직접 하드코딩하는 대신 `MaxPriority`를 호출하는 것이 권장됩니다.
- **[역주]** 원문의 `OS X`는 현재의 `macOS`를 가리킵니다.

### Windows
- `MaxPriority`가 반환하는 우선순위 단계는 **`0`**, **`1`**, **`2`**입니다.
- 키보드나 마우스 입력을 받지 않는 경우 `MaxPriority`가 `1`보다 큰 우선순위 단계를 허용할 수 있지만, `1` 초과 단계를 사용하면 다수의 핵심 시스템 프로세스 실행을 방해해 Windows 실행 안정성이 심각하게 저하될 수 있으므로 사용을 권장하지 않습니다.

### Linux
- Linux에서는 최대 **`99`**까지의 우선순위 단계가 가능하지만, `MaxPriority`는 항상 **`1`**을 반환합니다.
- 원문 그대로: 특정 환경이나 상황을 위한 별도 조정이 필요한 경우가 아니라면 가장 낮은 수준(`"We recommend to sticking to the lowest level"`)을 유지할 것을 권장합니다.
- **[역주]** 원문에 `"We recommend to sticking to"`(문법 오기; `"recommend sticking to"`가 자연스러움)가 있습니다. 특별한 튜닝 사유가 없다면 실시간 우선순위 중 가장 낮은 단계(`1`)를 유지하라는 의미입니다.

### 외부 장치 연동 및 실기 검증 주의
- **[역주]** `MaxPriority`가 반환한 값을 그대로 `Priority(...)`에 적용하더라도, 아이트래커·EEG/fMRI 트리거·시리얼(`IOPort`)/USB 장치·오디오 드라이버 등 **외부 장치와 함께 사용할 때**는 드라이버/I/O 응답과 충돌하거나 OS별로 애매하게 동작할 수 있습니다. 특히 `MaxPriority` 목록에는 구버전 함수 위주로 정의되어 있어 최신 외부 하드웨어 드라이버 호환성을 보장하지 않으므로, 실제 실험실 장비 환경에서 반드시 실기 검증을 거쳐 우선순위 수준을 확정하고 종료·오류 시 `Priority(0)`으로 복원해야 합니다.

## 원문 미확인 사항

- 인자를 전혀 전달하지 않거나 시그니처에 나열되지 않은 함수명을 전달했을 때의 반환값 및 오류 여부: `미확인`
- `windowPtrOrScreenNumber` 생략 시 기본 동작 및 Windows에서 함수명 조합별 정확한 반환 단계(`0`/`1`/`2`) 결정 규칙: `미확인`
- 최신 macOS(Apple Silicon 포함)·Windows 10/11·최신 Linux 커널에서의 동작 변경 여부: `미확인`

## 관련 함수

- `RUSH`, `Priority`, `MovieDemo`, `ScreenTest`, `SCREEN Preference MaxPriorityForBlankingInterrupt`, `SCREEN Preference SetClutPunchesBlankingClock`
- **[역주]** `MaxPriorityForBlankingInterrupt`와 `SetClutPunchesBlankingClock`은 구버전 수직 귀선(vertical retrace) 인터럽트 및 CLUT 기반 환경을 기준으로 한 `Screen('Preference', ...)` 항목입니다.
