# PsychProPixx('SetupFastDisplayMode') — ProPixx 고속 표시 모드 설정

VPixx ProPixx 프로젝터에서 4배속(480 Hz) 또는 12배속(1440 Hz) 고속 표시 모드를 초기화하고 Flip 방식과 GPU 성능 측정 옵션을 구성하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychProPixx('SetupFastDisplayMode', window, 4, 0, [], 0);  % 480 Hz(4배속) 고속 표시 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `window` | ProPixx 출력용 온스크린 창 핸들 | 필수 |
| `rate` | 주사율 배수(`4`=480 Hz, `12`=1440 Hz; 120 Hz 기준) | 필수 |
| `flipmethod` | `0`=표준 `Flip`, `1`=`AsyncFlipBegin`, `2`=최적화 비차단 Flip(Linux 오픈소스 드라이버 전용) | `0` |
| `localcalibration` | 로컬 기하 보정 파일 경로(전역 보정이 빠르므로 `[]` 권장) | 없음 (`[]`) |
| `dogpumeasure` | `1`이면 프레임당 GPU 처리 시간 정밀 측정(결과는 전역 변수 `gpudur`) | `0` |

## 주의할 점

- `flipmethod=2`가 가장 효율적이지만 Linux 오픈소스 그래픽 드라이버에서만 지원되며, `flipmethod=1`은 모든 OS에서 동작하지만 비동기 Flip 타임스탬프 규칙을 이해하고 써야 합니다.
- `dogpumeasure=1`은 GPU와 드라이버가 타이밍 쿼리를 지원해야 하며, 결과는 `PsychProPixx('DisableFastDisplayMode', 1)`로 그래프 출력이 가능합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychProPixx](https://psychtoolbox.org/docs/PsychProPixx) · 확인: 2026-12-25 · 관련: [PsychProPixx](PsychProPixx.md), [PsychProPixx('GetImageBuffer')](PsychProPixx-GetImageBuffer.md), [PsychProPixx('DisableFastDisplayMode')](PsychProPixx-DisableFastDisplayMode.md)</sub>
