# GetClicks — 마우스 클릭 대기 및 횟수 세기

> 📘 원문 번역본: [GetClicks — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetClicks.md)

사용자가 마우스를 클릭할 때까지 기다린 뒤 허용 간격 안에 이어지는 클릭 횟수, 첫 클릭 좌표, 눌린 버튼, 클릭 시각을 반환합니다.

## 자주 쓰는 예시

```matlab
[numClicks, clickX, clickY, buttonIndex] = GetClicks(window);                   % 창 기준 다중 클릭 대기
[numClicks, clickX, clickY] = GetClicks(window, 0);                             % 다중 클릭 감지 끄고 첫 클릭 즉시 반환
[numClicks, clickX, clickY, buttonIndex, clickSecs] = ...
    GetClicks(window, 0.2, [], GetSecs + 5);                                    % 첫 클릭 최대 5초, 후속 클릭 0.2초 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 좌표를 계산할 기준 온스크린 창 핸들 또는 화면 번호 | 데스크톱 원점 기준 전역 좌표 |
| `interclickSecs` | 연속 클릭으로 인정할 클릭 간 최대 대기 시간(초). `0`이면 다중 클릭 감지를 끄고 첫 클릭 즉시 반환 | 전역 변수 `ptb_mouseclick_timeout` (기본 `0.5`초) |
| `mouseDev` | 특정 마우스·포인터 장치 인덱스 (Linux 전용, 다른 OS에서는 무시) | 기본 마우스 장치 |
| `untilTime` | 첫 클릭을 기다릴 최대 시스템 시각(초, `GetSecs` 기준) | `inf` (무제한 대기) |

반환값 `[clicks, x, y, whichButton, clickSecs]`는 총 클릭 수, 첫 클릭 순간의 좌표(`x`, `y`), 눌린 버튼 인덱스 벡터, 각 클릭이 감지된 타임스탬프 벡터입니다.

## 주의할 점

- `untilTime`까지 첫 클릭이 발생하지 않아 타임아웃되면 모든 반환 인자가 `0`으로 반환됩니다.
- 기본 클릭 간 간격(500ms)은 전역 변수 `ptb_mouseclick_timeout`(초 단위)으로 바꿀 수 있고, `interclickSecs`를 넘기면 해당 호출에만 덮어씁니다.
- `mouseDev`를 이용한 개별 포인터 장치 선택은 Linux에서만 동작하며 macOS·Windows에서는 조용히 무시됩니다.

---
<sub>출처: [psychtoolbox.org/docs/GetClicks](https://psychtoolbox.org/docs/GetClicks) · 확인: 2026-12-23 · 관련: [GetMouse](GetMouse.md), [SetMouse](SetMouse.md), [GetMouseIndices](../PsychHardware/GetMouseIndices.md)</sub>
