# MacDisplaySettings — macOS 디스플레이 설정 읽고 임시로 바꾸기

> 📘 원문 번역본: [MacDisplaySettings — 원문 충실 번역](../../docs-full-ko/PsychContributed/MacDisplaySettings.md)

AppleScript를 통해 macOS 디스플레이 환경설정의 밝기, 자동 밝기, True Tone, 색상 프로파일, Night Shift 설정을 읽고 임시로 변경한 뒤 복원할 수 있는 함수입니다.

## 자주 쓰는 예시

```matlab
newSettings.brightness = 0.8;
newSettings.automatically = false;
newSettings.trueTone = false;
[oldSettings, errorMsg] = MacDisplaySettings(0, newSettings);
MacDisplaySettings(0, oldSettings);  % 실험 종료 후 원상 복구
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 설정을 읽거나 변경할 macOS 디스플레이 번호 | `0` (주 화면) |
| `newSettings` | 변경할 필드를 담은 구조체(`brightness`, `automatically`, `trueTone`, `showProfilesForThisDisplayOnly`, `profileRow`, `profile`, `nightShiftSchedule`, `nightShiftManual`) | 현재 설정만 조회 |

## 주의할 점

- Apple 외 외부 모니터는 밝기·True Tone·Night Shift 제어를 지원하지 않을 수 있으며, 읽을 수 없는 필드는 `oldSettings`에 빈 `[]`로 반환됩니다.
- `profileRow`를 지정하면 `profile` 이름은 무시되며, 밝기와 프로파일은 기록 직후 재조회하여 적용 여부를 검증합니다.
- macOS 보안 설정에서 MATLAB에 접근성(Accessibility)·자동화(Automation)·전체 디스크 접근 권한을 허용해야 정상 동작하며, 치명적 인자 오류 발생 시 `sca`로 열린 창을 먼저 닫습니다.

---
<sub>출처: [psychtoolbox.org/docs/MacDisplaySettings](https://psychtoolbox.org/docs/MacDisplaySettings) · 확인: 2026-12-26 · 관련: [AutoBrightness](AutoBrightness.md), [PsychContributed](PsychContributed.md)</sub>
