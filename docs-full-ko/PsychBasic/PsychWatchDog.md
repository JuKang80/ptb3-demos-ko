# PsychWatchDog — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychWatchDog
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychWatchDog — GNU Octave용 온스크린 창 자동 복구 워치독](../../docs/PsychBasic/PsychWatchDog.md)

---

##### > Psychtoolbox > PsychBasic

`PsychWatchDog` — Psychtoolbox를 위한 워치독(watchdog) 메커니즘 및 오류 핸들러입니다.

```matlab
PsychWatchDog([heartbeat]);
```

`PsychWatchDog`는 GNU/Octave에서 워치독 타이머를 구현합니다. MATLAB 런타임 환경에서는 아직 지원되지 않습니다.

`PsychWatchDog`를 활성화하면, 스크립트 내의 키보드 입력 명령을 통하거나 스크립트 실행이 끝난 뒤, 혹은 오류나 사용자의 `CTRL+C` 인터럽트로 스크립트가 종료되어 명령 프롬프트가 활성화되어 Octave가 사용자 입력을 기다리는 즉시 동작을 시작합니다.

사용자가 `CTRL + .`을 누르면 열려 있는 모든 온스크린 창을 닫는 방식으로 응답합니다. 타임아웃(timeout)이 설정되어 있는 경우, 사용자 스크립트로부터 생존 신호(sign of life) 없이 타임아웃에 도달하면 역시 모든 창을 자동으로 닫습니다.

### 사용법 (Usage)

- 스크립트 시작 부분에서 `PsychWatchDog(heartbeat)`를 한 번 호출하여 워치독을 활성화합니다. `'heartbeat'` 값이 `0`이면 `CTRL + .` 키 누름 감시만 활성화됩니다. `'heartbeat'` 값이 `0`보다 크면 타임아웃을 `'heartbeat'`초로 설정합니다.
- 스크립트에서 인자 없이 `PsychWatchDog;`를 주기적으로 호출하여 코드가 아직 정상적으로 실행 중임을 워치독에 알립니다. Octave가 입력을 기다리는 상태에서 마지막 `PsychWatchDog` 호출 이후 `'heartbeat'`초보다 더 긴 시간이 경과하면 워치독이 작동하여 모든 창을 닫습니다.
- 스크립트 끝에서 `PsychWatchDog(-1);`을 호출하여 워치독을 다시 비활성화합니다.

`KbName`으로 얻은 2개 이상의 키코드 벡터를 인자로 `PsychWatchDog()`를 호출하면 중단 키 조합을 `CTRL + .`에서 임의의 다른 두 키 조합으로 바꿀 수 있습니다. 예를 들면 다음과 같습니다.

```matlab
PsychWatchDog([KbName('ESCAPE'), KbName('q')]);
```

위 코드는 중단 키 조합을 `ESCape` 키 + `q` 키로 변경합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/PsychWatchDog.m`
