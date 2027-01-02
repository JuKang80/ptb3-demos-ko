# PsychPortAudio('EngineTunables') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-EngineTunables
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('EngineTunables') — 저수준 오디오 드라이버 파라미터 조회·설정](../../docs/PsychSound/PsychPortAudio-EngineTunables.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
[oldyieldInterval, oldMutexEnable, lockToCore1, audioserver_autosuspend, workarounds] = PsychPortAudio('EngineTunables' [, yieldInterval][, MutexEnable][, lockToCore1][, audioserver_autosuspend][, workarounds]);
```

저수준 조정 가능(tuneable) 드라이버 매개변수를 반환하고, 선택적으로 설정합니다.

조정 가능한 매개변수를 변경하려면 드라이버가 유휴(idle) 상태여야 합니다(즉, 열려 있는 오디오 장치가 하나도 없어야 합니다). 이 매개변수들은 대개 합리적인 기본값으로 선택되어 있으며, 운영체제·사운드 하드웨어·드라이버의 버그나 결함을 우회해야 하거나 매우 특수한 요구·구성이 있을 때만 변경해야 합니다. 아마도 Psychtoolbox 포럼이나 위키에서 상담한 뒤에, 자신이 무엇을 하고 있는지 정확히 아는 경우에만 이 값들을 건드리십시오. 이 중 일부는 적절하게 선택하지 않으면 심각한 시스템 오작동을 일으킬 수 있습니다.

- `'yieldInterval'`: 드라이버가 폴링(polling) 연산을 수행해야 할 때, 실패한 폴링 반복 사이에 CPU를 양보(release)하는 시간(초)입니다. 유효 범위는 `0.0`~`0.1`초이며, 합리적인 기본값은 `0.001`초(즉, `1` msec)입니다.
- `'MutexEnable'`: 내부 처리 스레드 간의 잠재적 경쟁 조건(race-condition)을 방지하기 위한 드라이버 데이터 구조의 내부 뮤텍스 잠금(mutex locking)을 활성화(`1`) 또는 비활성화(`0`)합니다. 잠금은 기본적으로 활성화되어 있습니다. 심각하게 망가진 오디오 장치 드라이버나 시스템 구성을 우회할 때만 잠금을 비활성화하십시오. 비활성화하면 불쾌한 부작용이 생길 수 있으며 그 자체로 온갖 오작동을 유발할 수 있음을 유념하십시오.
- `'lockToCore1'` (지원 중단됨, Deprecated): Microsoft Windows 시스템에서 모든 오디오 엔진 처리 스레드를 CPU 코어 1에 고정(locking)하는 기능을 활성화(`1`) 또는 비활성화(`0`)합니다. 기본적으로는 일부 마이크로프로세서 클록과 Microsoft Windows 자체의 버그로 인한 타임스탬핑 문제를 피하기 위해 스레드가 CPU 코어 1에 고정됩니다. 시스템의 클록에 버그가 없다고 확신하고 멀티코어 머신에서 성능을 조금 더 끌어내고 싶다면 이 옵션을 비활성화할 수 있습니다. 이 설정은 첫 번째 오디오 장치를 처음 열기 전에 수행해야 하며, 그렇지 않으면 무시될 수 있습니다. 현재 드라이버에서는 이 문제를 처리하는 새로운 방식이 구현되어 있으므로 이 설정은 조용히 무시됩니다.
- `'audioserver_autosuspend'`: PsychPortAudio가 활성 상태인 동안 실행 중인 데스크톱 오디오 서버(예: PulseAudio)를 자동으로 일시 정지(suspend)할지 활성화(`1`) 또는 비활성화(`0`)합니다. 기본값은 `1`(PsychPortAudio가 동작하는 동안 일시 정지)입니다. 널리 사용되는 PulseAudio 서버 같은 데스크톱 사운드 서버는 저수준 오디오 장치 접근과 저지연/고정밀 오디오 타이밍에 간섭을 일으킬 수 있습니다. 이 때문에 PsychPortAudio 세션이 활성 상태인 동안 이들을 대기(suspend) 상태로 전환하는 것이 좋습니다. 때로는 이것이 필요 없거나 바람직하지 않을 수도 있으므로, 이 옵션을 통해 오디오 서버의 자동 일시 정지를 억제할 수 있습니다.
- `'workarounds'`: 다양한 우회책을 활성화하는 비트마스크(bitmask)입니다:
  - `+1`: `Pa_IsFormatSupported()` 오류를 무시합니다.
  - `+2`: `Pa_IsFormatSupported()`를 아예 호출하지 않습니다.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md)
