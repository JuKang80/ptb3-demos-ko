# PsychWatchDog — GNU Octave용 온스크린 창 자동 복구 워치독

> 📘 원문 번역본: [PsychWatchDog — 원문 충실 번역](../../docs-full-ko/PsychBasic/PsychWatchDog.md)

GNU Octave 환경에서 스크립트 오류·중단이나 타임아웃이 발생했을 때 열려 있는 모든 온스크린 창을 자동으로 닫아 주는 워치독 타이머와 오류 핸들러를 제어합니다.

## 자주 쓰는 예시

```matlab
PsychWatchDog(10);                              % 10초 타임아웃으로 워치독 활성화
PsychWatchDog([KbName('ESCAPE'), KbName('q')]); % 중단 키 조합을 ESCAPE+q로 변경
PsychWatchDog;                                  % 루프 중 주기적 생존 신호(heartbeat) 전송
PsychWatchDog(-1);                              % 스크립트 종료 시 워치독 비활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `heartbeat` | 워치독 제어 인자 (`0`: 타임아웃 없이 중단 키 감지만 활성, `> 0`: 타임아웃 초 설정, `-1`: 비활성화, 2개 이상 키코드 벡터: 중단 키 조합 변경) | 실행 중 생존 신호(heartbeat) 갱신 |

## 주의할 점

- **GNU Octave 전용**: MATLAB 런타임 환경에서는 지원되지 않습니다.
- 워치독은 Octave가 키보드 입력을 대기하거나 스크립트 종료·오류·`CTRL+C`로 명령 프롬프트에 돌아온 즉시 작동하며, 기본 중단 키 조합(`CTRL + .`)이 눌리거나 마지막 생존 신호 후 `heartbeat`초가 지나면 열려 있는 모든 온스크린 창을 닫습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychWatchDog](https://psychtoolbox.org/docs/PsychWatchDog) · 확인: 2026-12-26 · 관련: [KbName](KbName.md)</sub>
