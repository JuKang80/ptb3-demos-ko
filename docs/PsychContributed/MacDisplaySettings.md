# MacDisplaySettings — macOS 디스플레이 설정 읽고 임시로 바꾸기

> 📘 원문 번역본: [MacDisplaySettings — 원문 충실 번역](../../docs-full-ko/PsychContributed/MacDisplaySettings.md)

- 원문: https://psychtoolbox.org/docs/MacDisplaySettings
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌 (호출·필드·오류·요구 조건 중심, 이력 요약)

호출 구문은 `[oldSettings,errorMsg] = MacDisplaySettings([screenNumber,][newSettings])`예요.

같은 이름의 AppleScript 서브루틴을 이용해 macOS 시스템 환경설정 디스플레이 패널의 설정 일곱 가지를 읽고(peek) 써요(poke). `newSettings` 구조체에 필드를 설정해 쓰고, `oldSettings` 구조체 필드를 봐서 읽어요. 이를 통해 사용자의 디스플레이 맞춤 설정을 임시로 덮어쓰고 나중에 복원해, 안정된 설정으로 보정하고 사용자를 테스트할 수 있어요. 서드파티 앱과 확장까지는 다루지 않아요.

모든 파라미터는 `screenNumber`(선택 인자, 기본값 0인 주 화면)로 고른 화면에만 적용돼요. 비Apple 외부 디스플레이는 밝기·True Tone·Night Shift 제어가 없을 수 있어요.

필드는 밝기 슬라이더 `brightness`(0.0~1.0), 자동 밝기 조절 `automatically`(true/false), `trueTone`(true/false), 색상 프로파일 `showProfilesForThisDisplayOnly`(true/false)·`profileRow`(정수)·`profile`(텍스트 이름)·`profileFilename`·`profileFolder`, Night Shift `nightShiftSchedule`('Off'·'Custom'·'Sunset to Sunrise')·`nightShiftManual`(true/false)이에요. `profileRow`를 지정하면 `profile`은 무시돼요. True Tone은 2018년 이전 Mac에서는 쓸 수 없어요.

[역주] 입력 필드 목록에는 nighShiftManual이라고 적혀 있어요. 다른 곳의 nightShiftManual과 달라 오타로 보이며, 실제 필드 이름은 미확인이에요. 원문은 설정이 일곱 가지라고 하면서 입력 필드는 여덟 가지라고 적어 개수도 어긋나요.

`oldSettings`는 사용 가능한 모든 파라미터의 이전 상태를 보고해요. `errorMsg`는 선택 출력으로, 모두 성공하면 빈 문자열이고 실패하면 여러 개여도 하나만 설명해요. 읽을 수 없는 파라미터 필드는 빈 []이며 오류로 치지 않아요.

밝기와 프로파일은 쓴 직후 다시 읽어 확인해요. 밝기는 macOS 안에서 대략 18비트 정밀도로 양자화되며, 쓴 값과 읽은 값 차이가 0.001을 넘으면 0.1초 기다렸다 다시 읽고 그래도 벗어나면 오류로 보고해요. 프로파일 목록의 구분선 행을 고르면 효과가 없고 오류가 반환돼요. 이미 현재 프로파일을 활성화하라고 하면 새로 불러오도록 다른 프로파일을 먼저 클릭한 뒤 지정한 것을 클릭해요.

범위를 벗어나거나 인식할 수 없는 인자는 치명적 오류를 내요. 이때 Psychtoolbox가 MATLAB 경로에 있으면 오류 메시지가 창 뒤에 숨지 않도록 sca로 열린 창을 먼저 닫아요.

요구 조건은 macOS, MATLAB, Psychtoolbox예요. 현재 버전은 미국 지역화 macOS Big Sur 11.3에서만 테스트됐고 이전 버전은 Mojave에서 광범위하게 테스트됐으며, macOS 10.9~10.14도 지원할 것으로 기대한다고 적혀 있어요. MATLAB 2019a와 2021a에서 테스트됐어요. MATLAB가 컴퓨터를 제어하려면 접근성·전체 디스크 접근·자동화 권한이 필요할 수 있어요.

[역주] 이력에는 Big Sur를 macOS 10.3이라고 적은 곳이 있어요. 다른 곳의 11.3과 어긋나 오타로 보여요. administator, itsef, mutiple, time out, afer, ColorSynch 표기도 원문에 있어요.

이력은 2017년 Brightness 작성에서 시작해 2020년 4월 MacDisplaySettings 작성, 대기 루프와 오류 보고 개선, 2020년 5월 14일 Psychtoolbox 추가, 2021년 Catalina·Big Sur 호환 순으로 적혀 있어요.

파일 위치는 `Psychtoolbox/PsychContributed/MacDisplaySettings/MacDisplaySettings.m`예요.
