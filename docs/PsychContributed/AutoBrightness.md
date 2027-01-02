# AutoBrightness — Mac 자동 밝기 조절 켜고 끄기 (구식)

> 📘 원문 번역본: [AutoBrightness — 원문 충실 번역](../../docs-full-ko/PsychContributed/AutoBrightness.md)

macOS 시스템 환경설정 디스플레이 패널의 자동 밝기 조절 옵션을 읽거나 켜고 끄는 구식(OBSOLETE) 래퍼 함수로, 내부적으로 `MacDisplaySettings`를 호출합니다.

## 자주 쓰는 예시

```matlab
oldSetting = AutoBrightness(0, 0);    % 주 화면 자동 밝기 끄기
AutoBrightness(0, oldSetting);        % 실험 종료 후 원래 설정 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 대상 macOS 디스플레이 번호 | `0` (주 화면) |
| `newSetting` | 자동 밝기 설정값(`1`=켜기, `0`=끄기; 그 외 값은 변경 안 함) | 현재 상태만 조회 |

## 주의할 점

- 구식(OBSOLETE) 함수이므로 새 코드에서는 더 빠르고 안정적인 `MacDisplaySettings`를 직접 사용하는 것이 권장됩니다.
- 반환값 `oldSetting`은 변경 전 상태(`0` 또는 `1`)를 항상 보고하며, 선택 반환값 `status`는 AppleScript 오류가 없으면 `0`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AutoBrightness](https://psychtoolbox.org/docs/AutoBrightness) · 확인: 2026-12-26 · 관련: [MacDisplaySettings](MacDisplaySettings.md), [PsychContributed](PsychContributed.md)</sub>
