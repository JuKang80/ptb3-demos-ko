# Screen('Preference') — 전역 환경설정 조회 및 변경

> 📘 원문 번역본: [Screen('Preference') — 원문 충실 번역](../../docs-full-ko/Screen/Preference.md)

Psychtoolbox의 전역 환경설정(preference)을 조회하거나 새 값으로 변경하고, 이전 설정값 `oldPreferenceValue`를 반환합니다.

## 자주 쓰는 예시

```matlab
oldSkip = Screen('Preference', 'SkipSyncTests', 1);            % 동기화 검사 건너뛰기 (개발·디버깅용)
oldLevel = Screen('Preference', 'VisualDebugLevel', 3);        % 시작 시각 디버그 경고 수준 설정
oldFont = Screen('Preference', 'DefaultFontName', 'Arial');    % 기본 글꼴 변경
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `preferenceName` | 조회·변경할 전역 환경설정 이름 문자열 (아래 주요 항목 참고) | 생략 불가 |
| `newPreferenceValue` | 새로 적용할 설정값 (항목에 따라 여러 인자 전달 가능) | 현재 설정값 조회만 수행 |

주요 `preferenceName` 항목:
- 텍스트·글꼴: `'TextAlphaBlending'`, `'DefaultFontSize'`, `'DefaultFontStyle'`, `'DefaultFontName'`, `'DefaultTextYPositionIsBaseline'`, `'TextAntiAliasing'`(`-1`: 시스템, `0`: 끔, `1`: 켬, `2`: 고품질), `'TextRenderer'`(`0`: 구형 OS, `1`: 고품질 기본, `2`: Linux 플러그인), `'TextEncodingLocale'`
- 동기화·타이밍: `'SkipSyncTests'`, `'SyncTestSettings'`(기본 `maxStddev=0.001`, `minSamples=50`, `maxDeviation=0.1`, `maxDuration=5`), `'VBLTimestampingMode'`, `'VBLEndlineOverride'`(기본 `auto`, `1.25`), `'SynchronizeDisplays'`
- 그래픽·디버그·호환: `'FrameRectCorrection'`(기본 `1`), `'VisualDebugLevel'`, `'ConserveVRAM'`(`help ConserveVRAMSettings` 참고), `'EmulateOldPTB'`, `'Enable3DGraphics'`, `'SuppressAllWarnings'`, `'Verbosity'`, `'DebugMakeTexture'`
- 창·디스플레이·멀티미디어: `'WindowShieldingLevel'`(`0`: 맨 뒤 ~ `2000`: 맨 앞 기본값), `'ScreenToHead'`, `'DefaultVideocaptureEngine'`(`1`: LibDC1394, `3`: GStreamer), `'OverrideMultimediaEngine'`(`1`: GStreamer)
- 내부·메타정보: `'IgnoreCase'`, `'Tick0Secs'`, `'PsychTableVersion'`, `'PsychTableCreator'`, `'Process'`

## 주의할 점

- 환경설정 값은 전역으로 적용되어 다시 변경할 때까지 해당 모듈의 모든 동작에 계속 영향을 줍니다.
- 본 실험에서 `'SkipSyncTests'`나 `'SuppressAllWarnings'`를 함부로 켜면 타이밍 결함 경고를 놓칠 수 있으므로 개발·디버깅 외에는 신중히 사용합니다.
- `'EmulateOldPTB'`는 구형 MacOS-9 호환용이므로 새 실험 코드에 쓰지 않으며, 결함이 있는 드라이버 우회 옵션은 `help ConserveVRAMSettings`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Preference](https://psychtoolbox.org/docs/Screen-Preference) · 확인: 2026-12-23 · 관련: [OpenWindow](OpenWindow.md), [Flip](Flip.md), [TextFont](TextFont.md), [TextSize](TextSize.md)</sub>
