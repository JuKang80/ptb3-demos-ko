# MacDisplaySettings — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MacDisplaySettings
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MacDisplaySettings — macOS 디스플레이 설정 읽고 임시로 바꾸기](../../docs/PsychContributed/MacDisplaySettings.md)

---

##### > Psychtoolbox > PsychContributed > MacDisplaySettings

```matlab
[oldSettings,errorMsg] = MacDisplaySettings([screenNumber,][newSettings])
```

`MacDisplaySettings`는 같은 이름의 AppleScript 서브루틴을 사용하여 macOS의 `시스템 환경설정(System Preferences) > 디스플레이(Displays)` 패널에 있는 7가지 설정을 읽고(`peek`) 쓸(`poke`) 수 있게 합니다. `MacDisplaySettings`의 입력 인자 `newSettings`와 출력 인자 `oldSettings`의 대응하는 필드를 사용합니다. `newSettings` 구조체의 하나 이상의 필드를 지정해 값을 쓰고(`poke`), `oldSettings` 구조체의 필드를 확인해 값을 읽습니다(`peek`). 이를 통해 디스플레이 시스템 환경설정에서 사용자가 지정한 설정을 일시적으로 재정의하고(이후 복원하여) 안정적인 디스플레이 설정 상태에서 디스플레이 보정 및 피험자 테스트를 수행할 수 있습니다. (명확히 하자면, 이 함수는 macOS 내장 시스템 환경설정을 다루며, 사용자가 설치했을 수 있는 수많은 서드파티 앱이나 확장 프로그램에 대해서는 아무런 조치도 하지 않습니다.) 모든 매개변수는 `screenNumber`(선택적 인자, 기본값 `0`, 메인 화면)로 선택된 화면에만 적용됩니다. 다중 디스플레이 환경에서 Apple의 디스플레이 패널은 각 디스플레이마다 항상 색상 프로파일(Color Profile) 옵션을 제공하는 것으로 보입니다. 그러나 Apple 이외의 디스플레이에 대한 디스플레이 패널 지원은 제한적이므로, 외장 디스플레이가 Apple 제품이 아니라면 밝기(Brightness), True Tone, Night Shift 제어 항목은 제공되지 않을 가능성이 높습니다.

### DISPLAY (디스플레이)
- `brightness`: 밝기(Brightness) 슬라이더
- `automatically`: "자동으로 밝기 조절(Automatically adjust brightness)" 체크박스
- `trueTone`: "True Tone" 체크박스

### COLOR (색상)
- `showProfilesForThisDisplayOnly`: "이 디스플레이의 프로파일만 보기" 체크박스
- `profileRow`: 색상 프로파일(Color Profile) 메뉴에서 선택 항목의 행 번호
- `profile`: 색상 프로파일 메뉴에서 선택 항목의 이름
- `profileFilename`: 파일 이름
- `profileFolder`: 폴더 경로

### NIGHT SHIFT
- `nightShiftSchedule`: Night Shift 일정(Schedule) 팝업 메뉴
- `nightShiftManual`: Night Shift 수동(Manual) 체크박스

### 입력 인자 (INPUT ARGS)

정수 `screenNumber`와 구조체 `newSettings` 두 인자 모두 선택 사항입니다. 둘 중 하나만 제공하거나, 둘 다 생략하거나, 둘 다 제공할 수 있습니다. `screenNumber`(기본값 `0`, 메인 화면)를 생략하고 `"newSettings"`만 제공해도 됩니다. `"newSettings"` 구조체에는 허용된 8개 필드 중 0개부터 전부까지 원하는 만큼 포함할 수 있습니다.
- `"brightness"` (`0.0` ~ `1.0` 범위)
- `"automatically"` (`true` 또는 `false`)
- `"trueTone"` (`true` 또는 `false`)
- `"nightShiftSchedule"` (`'Off'`, `'Custom'`, 또는 `'Sunset to Sunrise'`)
- `"nightShiftManual"` (`true` 또는 `false`)
- `"showProfilesForThisDisplayOnly"` (`true` 또는 `false`)
- `"profileRow"` (정수)
- `"profile"` (텍스트 이름)

`newSettings.profileRow`가 지정되면 `newSettings.profile`은 무시됩니다. True Tone은 2018년 이전에 제조된 Mac에서는 사용할 수 없습니다.

### 출력 인자 (OUTPUT ARGS)

`oldSettings` 구조체는 위에 나열된 필드를 사용하여 사용 가능한 모든 매개변수의 이전 상태를 보고합니다. `errorMsg`는 두 번째 선택적 출력 인자입니다. 모든 작업이 성공하면 `errorMsg`는 빈 문자열입니다. 그렇지 않으면 오류가 여러 개 발생했더라도 그중 하나의 실패 내용을 설명합니다. 읽기(`peek`) 시 읽을 수 없는 매개변수에 해당하는 필드는 빈 값 `[]`이 되며, 이는 오류로 간주되지 않습니다. 쓰기(`poke`) 시 오류가 발생했다면(비어 있지 않은 `errorMsg`), `MacDisplaySettings`를 다시 호출해 새로 읽은 값과 쓰려고 했던 값을 비교해 볼 수 있습니다.

### 사용 예시 (EXAMPLES)

`MacDisplaySettings`의 전형적인 사용법 중 하나는 현재 설정을 확인하기 위해 함수 이름만 입력하는 것입니다.

```matlab
MacDisplaySettings

ans =

  struct with fields:

                     brightness: 0.8700
                  automatically: 0
                       trueTone: []
             nightShiftSchedule: 'Off'
               nightShiftManual: 0
 showProfilesForThisDisplayOnly: 0
                     profileRow: 1
                        profile: 'Color LCD'
                profileFilename: 'Color LCD-1FF8F5E7-4684-FAAF-396B-715F8AE0AA7F.icc'
                  profileFolder: '/Library/ColorSync/Profiles/Displays'
```

`MacDisplaySettings`를 한 번 호출하여 이전 설정을 읽고(`peek`) 동시에 새 설정을 쓸(`poke`) 수 있습니다.

```matlab
newSettings.brightness=0.87;
newSettings.automatically=false;
newSettings.trueTone=false;
newSettings.nightShiftSchedule='Off';
newSettings.nightShiftManual=false;
newSettings.showProfilesForThisDisplayOnly=false;
newSettings.profileRow=1; % 행 번호로 프로파일 지정.
newSettings.profile='Display P3'; % 또는 이름으로 프로파일 선택.
[oldSettings,errorMsg]=MacDisplaySettings(screen,newSettings)
```

이제 디스플레이를 사용해 실험을 실행한 뒤, 원래 상태대로 이전 설정을 복원합니다. 메인 화면(즉 `0`)에서 작업하는 경우 `"screen"` 지정자는 생략할 수 있습니다.

```matlab
MacDisplaySettings(screen,oldSettings);
```

### 디스플레이 상태 보존 (PRESERVING THE DISPLAY STATE)

Apple은 Macintosh 사용자가 시스템 환경설정의 디스플레이 패널에서 개인 취향, 주변 조명, 시간대에 따라 표시되는 모든 이미지를 동적으로 조정하는 기능을 포함해 색상과 밝기를 맞춤 설정하도록 장려합니다. 많은 사용자가 이를 좋아하지만, 이러한 조정을 확실히 재정의하지 않으면 어느 날 디스플레이를 보정한 뒤 나중에 그 보정을 이용해 정확히 지정된 자극을 안정적으로 제시하려는 노력이 무산됩니다. `MacDisplaySettings`는 사용자가 선택한 맞춤 설정을 저장했다가 나중에 복원하면서, 보정 및 테스트 프로그램은 개별 사용자의 설정, 주변광, 시간대의 영향을 받지 않는 고정된 상태로 컴퓨터를 사용할 수 있게 하여 모두를 만족시키는 것을 목표로 합니다. `MacDisplaySettings`는 7가지 설정을 보고하고 제어합니다. 현재 상태를 읽고, 중요한 작업을 위해 표준 값으로 설정한 뒤, 작업이 끝나면 원래 값으로 복원할 수 있습니다.

### 오류 보고 (ERROR REPORTING)

모든 작업이 정상 작동하면 선택적 출력 인자 `errorMsg`는 빈 문자열입니다. 그렇지 않으면 여러 오류가 있더라도 오류 메시지 문자열 하나를 담습니다.

### 오류 확인 (ERROR CHECKING)

대부분의 제어 항목은 단순합니다. 논리값(`true` 또는 `false`), 알려진 범위의 작은 정수, 알려진 범위의 부동소수점, 또는 문자열을 읽고 쓰는 것뿐입니다. 밝기(`Brightness`)와 프로파일(`Profile`)은 더 미묘하므로, `MacDisplaySettings`는 밝기나 프로파일(이름 또는 행 번호 모두)을 쓴 직후 항상 다시 읽어 확인합니다. 불일치가 있으면 비어 있지 않은 `errorMsg` 문자열로 표시됩니다. 밝기에는 부동소수점을 전달하지만 macOS 내부에서는 대략 18비트 정밀도로 양자화된다는 점에 유의하십시오. MacBook 및 MacBook Pro에서 `0.0`~`1.0` 사이의 무작위 숫자를 써 본 테스트에서는, 마지막 쓰기 후 최소 0.1초를 기다렸을 때 읽은 값과 쓴 값의 차이가 `-5e-6`에서 `+5e-6` 범위에 균일하게 분포했습니다(슬라이더를 움직이면 macOS가 새 값으로 천천히 페이드 전환하기 때문입니다). `MacDisplaySettings`의 내장 쓰기 후 읽기(peek-after-poke) 검사에서는 읽은 밝기 값이 쓴 값의 `0.001` 이내이면 수용하고, 그렇지 않으면 0.1초 대기 후 다시 읽으며, 두 번째 읽기에서도 범위를 벗어나면 `errorMsg`에 불일치를 보고합니다.

### 신뢰성 (RELIABLE)

`MacDisplaySettings`는 이전의 AppleScript 시도들(`AutoBrightness.m`, `Brightness.m`, `ScreenProfile.m`)과 달리 신뢰성이 높습니다. 이러한 개선은 첫째, 시스템 환경설정이 최전면에 있을 때 AppleScript 작업이 **훨씬** 빠르게 진행된다는 사실을 발견해 이제 이를 앞으로 가져오고, 둘째, 전문가들의 사례를 따라 AppleScript 내부에 대기 루프를 넣어 각 UI 객체가 접근 가능해질 때까지 기다리도록 했기 때문입니다. 이러한 개선 덕분에 과거 루틴을 괴롭히던 60초의 긴 지연과 간헐적 타임아웃 오류 대신, 이제 MacBook Pro에서는 2초, MacBook에서는 8초로 안정적으로 실행됩니다.

### 입력 인자 범위 (INPUT ARGUMENT RANGE)

`newSettings.brightness`의 범위는 `0.0`~`1.0`입니다. `automatically`, `trueTone`, `nightShiftManual`, `showProfilesForThisDisplayOnly`는 논리형(`true` 또는 `false`)입니다. `nightShiftSchedule`은 디스플레이 팝업 메뉴의 항목에 해당하는 텍스트 필드(`'Off'`, `'Custom'`, `'Sunset to Sunrise'`)입니다. `profile`(텍스트 문자열)은 원하는 색상 프로파일을 이름으로, `profileRow`(정수)는 행 번호로 지정합니다.

### 다국어 지원 (INTERNATIONAL)

`MacDisplaySettings.m` 호출 시 영문 필드명을 사용하면 `nightShiftSchedule`은 macOS의 국제 언어 지역화와 호환됩니다. 프로파일 행 번호(`profileRow`)는 언어 설정과 무관하게 동작합니다. 프로파일 이름이 국제 언어 지역화에 따라 바뀌는지는 확인되지 않았으므로, `시스템 환경설정 > 디스플레이` 패널에 표시되는 프로파일 이름을 그대로 사용하십시오.

### 프로파일 행 번호 매기기 (PROFILE ROW NUMBERING)

`시스템 환경설정 > 디스플레이 > 색상`의 프로파일 목록을 보면 목록의 상단과 하단 섹션을 구분하는 구분선이 있습니다. Apple은 이 구분선에도 행 번호를 할당하지만, 해당 행을 선택하려고 하면 아무 효과가 없으며 `errorMsg`에 오류가 반환됩니다.

화면의 디스플레이 프로파일은 비디오 룩업 테이블(video lookup table)이며 화면에 표시되는 모든 요소의 색상과 휘도에 영향을 미칩니다. Apple은 프로그래머가 메모리에 있는 현재 색상 프로파일을 읽고 쓸 수 있도록 허용하며, Apple의 Night Shift나 True Tone과 유사한 취지로 이를 수행하는 여러 소비자용 앱이 존재합니다. `시스템 환경설정 > 디스플레이`는 이러한 변경을 인지하지 못합니다. 현재 사용 중인 프로파일 이름을 클릭해도 아무 효과가 없으며, 다른 프로파일을 클릭해야 디스크의 원본에서 새로 불러옵니다. 따라서 이미 현재 선택된 프로파일을 활성화하도록 `MacDisplaySettings`에 요청하면, 안전을 위해 먼저 다른 프로파일을 클릭한 뒤 지정한 프로파일을 다시 클릭하여 디스크에서 새로 로드되도록 보장합니다.

### 엄격한 오류 보고 (ERROR REPORTING is strict)

범위를 벗어나거나 인식할 수 없는 인자가 `MacDisplaySettings.m`에서 감지되면 치명적 오류(fatal error)를 발생시킵니다. 이러한 오류가 `MacDisplaySettings.applescript`에서 감지되면 선택적 출력 인자 `errorMsg`에 메시지로만 표시됩니다. 치명적 오류를 발생시킬 때 MATLAB 경로에 Psychtoolbox가 있으면, 오류 메시지가 창 뒤에 가려지지 않도록 `MacDisplaySettings`가 먼저 열려 있는 모든 창을 닫습니다(Psychtoolbox의 `"sca"` 호출).

### 요구 사항 (REQUIREMENTS)

macOS, MATLAB 및 Psychtoolbox.

현재 버전의 `MacDisplaySettings`는 미국(USA) 지역화 설정의 macOS Big Sur(11.3)에서만 테스트되었습니다. 이전 버전은 Mojave에서 광범위하게 테스트되었습니다. 이전 테스트 결과를 바탕으로 macOS 10.9~10.14에서도 지원될 것으로 예상합니다. 다국어 환경에서도 동작하도록 설계되었지만 아직 테스트되지는 않았습니다. MATLAB 2019a 및 2021a에서 테스트되었으며 구조체(struct)를 지원하는 모든 MATLAB 버전에서 동작할 가능성이 높습니다. 확인하지는 않았지만 MATLAB 코드는 순수 기본 MATLAB(추가 툴박스 불필요)으로 작성된 것으로 보입니다. Psychtoolbox는 메인 화면의 전역 사각형(global rect)을 얻고 오류 시 모든 Psychtoolbox 창을 닫는 데만 사용됩니다. `MacDisplaySettings.applescript` 루틴은 macOS만 필요합니다. 외장 모니터를 포함한 모든 화면에서 동작하지만 외장 모니터 테스트는 매우 제한적으로만 수행되었습니다.

### 개발자 안내 (DEVELOPERS)

이와 같은 AppleScript를 작성하려면 Late Night Software의 Script Debugger 앱(https://latenightsw.com/)과 PFiddlesoft의 UI Browser 앱(https://pfiddlesoft.com/uibrowser/)을 구입하는 것을 강력히 권장합니다. Script Debugger는 최고의 AppleScript 편집기이자 디버거입니다. UI Browser를 사용하면 스크립트가 읽고 설정할 시스템 환경설정(또는 모든 macOS 앱)의 사용자 인터페이스 대상을 찾아낼 수 있어, 시행착오로 며칠이 걸릴 작업을 한 시간 만에 해낼 수 있습니다.

### APPLE 개인정보 보호 권한 (APPLE PRIVACY)

MATLAB에 컴퓨터 제어에 필요한 사용자 승인 권한이 없으면 `MacDisplaySettings`의 설정 변경 시도가 macOS에 의해 차단됩니다. 필요한 권한에는 `시스템 환경설정 > 보안 및 개인 정보 보호 > 개인 정보 보호`의 손쉬운 사용(Accessibility), 전체 디스크 접근 권한(Full Disk Access), 자동화(Automation)가 포함됩니다. 개인 정보 보호 일반 및 손쉬운 사용에 관한 Apple 안내 페이지는 다음과 같습니다.
- https://support.apple.com/guide/mac-help/change-privacy-preferences-on-mac-mh32356/mac
- https://support.apple.com/guide/mac-help/allow-accessibility-apps-to-access-your-mac-mh43185/mac

새 버전의 macOS는 더 많은 권한을 요구할 수 있습니다. 일부 경우 `MacDisplaySettings`가 누락된 권한을 감지해 해당 시스템 환경설정 패널을 열고 사용자에게 권한 부여를 요청하는 오류 대화 상자를 표시합니다. 다른 경우에는 macOS 오류 메시지만 출력합니다. 권한 부여는 사용 중인 특정 MATLAB 앱에 대해 한 번만 수행하면 됩니다. MATLAB을 업그레이드하면 보통 앱 이름이 바뀌므로 macOS가 새 앱으로 취급하여 권한을 새로 부여해야 합니다. 관리자 권한이 있는 사용자만 권한을 부여할 수 있습니다. 권한을 부여한 직후 macOS가 이를 즉시 인식하지 못하고 MATLAB에 권한이 없다고 계속 보고하는 경우가 있는데, 이때는 MATLAB을 재시작하거나 컴퓨터를 재부팅하면 도움이 될 수 있습니다.

### "BRIGHTNESS"가 제어하는 대상 (WHAT "BRIGHTNESS" CONTROLS)

LCD에서 `"brightness"` 설정을 조정하면 액정 디스플레이 뒤에 있는 형광등(백라이트)의 휘도를 제어합니다. `"brightness"` 슬라이더는 광원의 휘도만 제어하며 GPU가 구동하는 액정 자체에는 영향을 미치지 않는 것으로 보입니다. 관찰자의 눈에 도달하는 휘도는 각 파장에서 광원의 휘도와 액정의 투과율이라는 두 요소의 곱으로 추정됩니다.

### 다중 화면 (MULTIPLE SCREENS)

아직 철저히 테스트되지는 않았지만 동작하는 것으로 보입니다. 각 화면에 대해 `MacDisplaySettings`는 `시스템 환경설정 > 디스플레이` 창에 표시되는 모든 제어 항목에 대한 접근을 제공합니다. 다만 Apple은 외장 모니터, 특히 비-Apple 모니터에 대해서는 더 적은 디스플레이 옵션을 제공합니다.

### 변경 이력 (HISTORY)

- `June 25, 2017`: `denis.pelli@nyu.edu`가 Psychtoolbox용 `"Brightness"`, 이후 `"AutoBrightness"`를 작성.
- `July 16, 2019`: 다음 게시물의 코드를 참고하여 개선: https://apple.stackexchange.com/questions/272531/dim-screen-brightness-of-mbp-using-applescript-and-while-using-a-secondary-mon/285907
- `April 2020`: `Brightness`를 기반으로 `Automatically`, `True Tone`, `Night Shift`, `Profile`까지 지원하도록 확장한 `MacDisplaySettings` 작성.
- `April 14, 2020`: AppleScript에서 `"tab group 1"`에 접근하기 전에 기다리는 대기 루프 추가. 이로 인해 `MacDisplaySettings.m`이 밝기와 자동 밝기에는 `[]`를 반환하면서 Night Shift에는 올바른 값을 반환하던 간헐적 타임아웃 실패를 거의 제거함.
- `May 3, 2020`: AppleScript 시작 시 시스템 환경설정을 `"activate"`(종료 시 이전 앱을 다시 활성화)하도록 변경하여 훨씬 빠르게 실행됨. 이전에는 60초 지연과 간헐적 타임아웃이 흔했으나 이제 MacBook Pro에서 2초, MacBook에서 8초로 안정적으로 소요됨.
- `May 7, 2020`: 도움말 텍스트를 간결하게 줄여 중복 제거. `newSettings`의 인식되지 않는 필드 검사 추가. 오류 보고 개선.
- `May 8, 2020`: 임의의 `screenNumber`(즉, 외장 모니터)를 지원하도록 확장.
- `May 9, 2020`: AppleScript의 고정 지연을 대기 루프로 대체하여 속도 30% 개선. 밝기 쓰기 후 내장 읽기(peek) 검증 강화: 읽은 값이 `0.001` 이상 차이 나면 시각적 효과가 천천히 페이드되면서 값이 안정되도록 100 ms 대기 후 다시 시도하고, 새로 읽은 값도 `0.001` 이상 차이 나면 `errorMsg`에 보고함. 제한적 테스트에서 이 방식이 잘 작동했으며 읽기-쓰기 차이는 드물게만 `±5e-6`을 넘고 `0.001`을 넘은 적은 없었음. 항상 100 ms 대기한다면 차이는 항상 `±5e-6` 미만일 것으로 보임.
- `May 9, 2020 (APPLESCRIPT)`: AppleScript의 고정 지연을 대기 루프로 대체하여 속도 개선. 밝기 쓰기 후 읽기 검증 강화(위와 동일한 100 ms 재시도 및 `0.001` 허용 오차 적용).
- `May 14, 2020`: Psychtoolbox에 추가.
- `May 15, 2020`: Psychtoolbox가 메인 화면에 창을 띄우고 있는지 여부를 나타내는 플래그를 `MacDisplaySettings.m`에서 `MacDisplaySettings.applescript`로 전달하도록 추가(창이 있으면 AppleScript가 대화 상자를 띄우지 않음). 시스템 환경설정 창이 열릴 때까지 기다리는 루프를 AppleScript에 추가해 드문 오류 수정.
- `May 15, 2020 (APPLESCRIPT)`: 시스템 환경설정 창 열림 대기 루프 추가 및 모든 오류 코드를 `errorMsg` 메시지로 대체.
- `May 17, 2020`: 빈 인자 처리 개선(누락된 인자와 동일하게 기본값으로 대체).
- `May 20, 2020 (APPLESCRIPT)`: 학생 Benji Luo의 환경에서 Night Shift 패널이 표시된 채 `MacDisplaySettings`가 멈추는 문제 발생. 클릭 후 팝업 메뉴를 기다리는 무한 루프에 빠진 것으로 추정하여, 클릭 후 최대 500 ms 대기를 3회 시도해도 메뉴가 나타나지 않으면 오류를 발생시키도록 루프를 재작성.
- `July 14, 2020`: ColorSync 프로파일의 파일명과 폴더 경로를 제공하는 두 개의 새 출력 필드 `settings.profileFilename`과 `settings.profileFolder` 추가. 이를 이용해 `iccread`로 프로파일을 읽을 수 있음.
- `August 25, 2020`: 현재 디렉터리 저장 및 복원(Jan Kurzawski가 보고한 버그 수정).
- `February 17, 2021`: 아직 macOS Catalina와 호환되지 않음. macOS가 너무 최신인 경우 코드가 계속 실행될 수 있도록 경고를 출력하고 더미 결과를 반환함.
- `February 25, 2021`: macOS Catalina와 부분 호환. Catalina 이상에서는 경고를 출력하고 부분 결과를 반환함.
- `May 13, 2021`: 이제 Big Sur(macOS 11.3, 원문 표기 10.3)와 완전 호환되며 Catalina와도 호환될 것으로 기대함. 이러한 개선이 Mojave 이전 macOS 버전과의 잘 검증된 호환성에 영향을 미치지 않을 것으로 예상함.
- `May 14, 2021`: 상단 도움말 텍스트 다듬기.
- `May 24, 2021`: 이제 macOS Catalina와도 호환됨. 여러 릴리스가 macOS 10.9(Mavericks)부터 11.3(Big Sur)까지의 모든 주요 버전에서 테스트됨. 이번 릴리스는 Catalina와 Big Sur에서만 테스트되었으며, 모든 변경 사항은 macOS 주요 버전마다 `시스템 환경설정 > 디스플레이`의 UI 요소 계층을 바꾸는 Apple의 경향에 대응하기 위한 AppleScript 파일 수정임.

---

- 원문 파일 경로: `Psychtoolbox/PsychContributed/MacDisplaySettings/MacDisplaySettings.m`
