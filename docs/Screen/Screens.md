# Screen('Screens') — 사용 가능한 화면 번호 목록 조회

> 📘 원문 번역본: [Screen('Screens') — 원문 충실 번역](../../docs-full-ko/Screen/Screens.md)

현재 사용 가능한 논리 또는 물리 디스플레이에 대응하는 화면 번호 배열 `screenNumbers`를 반환합니다.

## 자주 쓰는 예시

```matlab
screenNumbers = Screen('Screens');          % 사용 가능한 논리 화면 번호 목록 조회
mainScreen = max(screenNumbers);            % 외부(보조) 모니터가 있으면 가장 큰 번호 선택
physicalScreens = Screen('Screens', 1);     % macOS에서 물리 디스플레이 번호 목록 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `physicalDisplays` | `1`로 설정하면 macOS에서 논리 디스플레이 대신 물리 디스플레이 목록 열거 | 논리 디스플레이 목록 반환 |

## 주의할 점

- 화면 목록은 실행 후 또는 `clear all` 뒤 `Screen()`을 처음 호출할 때 한 번만 캐시합니다. 모니터를 다시 연결하거나 활성화·비활성화했다면 `clear all`을 실행해야 변경 사항이 반영됩니다.
- OS별 번호 매핑 규칙이 다릅니다. Linux(X11)는 X-Screen 번호에 대응해 기본 설정에서는 다중 모니터도 `0` 하나로 묶일 수 있으며(`XOrgConfCreator`로 구성), Windows 다중 모니터에서는 `0`이 처음 두 모니터 합본(듀얼 스테레오용)이고 `1`~`n`이 개별 모니터입니다.
- macOS의 `physicalDisplays = 1`은 미러·클론 모드에서 개별 물리 모니터에 감마 테이블을 적용할 때 유용하지만, Apple OS 결함으로 논리 목록과 동일하게 반환될 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Screens](https://psychtoolbox.org/docs/Screen-Screens) · 확인: 2026-12-23 · 관련: [OpenWindow](OpenWindow.md), [ReadNormalizedGammaTable](ReadNormalizedGammaTable.md), [WindowScreenNumber](WindowScreenNumber.md)</sub>
