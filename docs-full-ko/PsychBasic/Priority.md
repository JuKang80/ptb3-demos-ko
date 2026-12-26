# Priority — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Priority
> 확인 날짜: 2026-12-26
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (MIT/GPL 원저작자 귀속)
> 실기 검증: 미검증 (문서 번역 기준)
> 요약본: [Priority](../../docs/PsychBasic/Priority.md)

---

##### > Psychtoolbox > PsychPriority

```matlab
oldPriority=Priority([newPriority])
```

스크립트의 실행 우선순위를 조회하고 선택적으로 `'newPriority'`로 설정하며, (`'newPriority'` 값이 `0`보다 큰 경우) 비실시간(non-realtime) 스케줄링에서 실시간(realtime) 스케줄링으로 전환합니다.

우선순위 단계가 높을수록 실행 중인 다른 응용 프로그램과 시스템 프로세스가 스크립트의 실행 타이밍에 간섭할 가능성을 줄이거나 간섭의 심각도를 낮춰 줍니다. 그러나 컴퓨터와 하드웨어의 타이밍 동작에는 다양한 요인이 영향을 미치므로, `Priority()`의 사용은 좋은 타이밍을 보장하기 위한 한 단계일 뿐 유일하게 필요한 단계는 아닙니다. 배포판의 `PsychDocumentation` 하위 폴더와 Psychtoolbox Wiki에는 시스템 타이밍 동작을 개선하는 요령이 담긴 여러 문서가 있습니다. 다른 모든 조건이 같다면, Linux 운영체제가 기본 상태에서 가장 우수한 타이밍 동작을 제공하며 훨씬 더 나은 타이밍 동작을 위해 시스템을 조정하고 튜닝할 수 있는 다양한 가능성도 제공합니다. Mac OSX는 정밀한 타이밍을 위한 두 번째로 좋은 선택입니다.

#### OS X

OS 9 및 Windows와 달리, OS X에서는 높은 우선순위를 설정해도 키보드나 하드 드라이브 같은 컴퓨터의 중요한 부분이 비활성화되지 않습니다.

> [역주] 원문에 `"Unlike on OS 9 and Windows, On OS X ... keybaord"`로 문장 중간의 대문자 `On`과 `"keybaord"`(`keyboard`의 오타)가 있습니다.

`Priority`는 Psychtoolbox MEX 함수인 `MachSetPriority`를 호출합니다. OS X에서 단순하고 OS 중립적인 프로세스 우선순위 제어에는 `Priority`를 사용하십시오. 복잡하고 세밀한 OS 전용 프로세스 우선순위 제어에는 `MachSetPriority`를 사용하십시오.

`0`보다 큰 우선순위 설정에서는, 스크립트가 우선순위 값에 의해 지정된 한도 내에 머무르도록 MATLAB의 CPU 시간 사용을 제한해야 합니다. 우선순위 값으로 지정된 한도 안으로 CPU 시간을 제한하지 못하면 OS X가 MATLAB을 다시 우선순위 `0`으로 강등합니다. 인자 없이 `Priority`를 호출하면 이러한 강등이 일어났는지 확인할 수 있습니다.

### 스크립트 내에서 MATLAB의 CPU 시간 사용을 제한하는 두 가지 방법이 있습니다:

1. `"WaitSecs"` 호출
2. `Screen('Flip', ...)` 호출

두 호출 모두 메인 MATLAB 스레드를 슬립(sleep)시켜, MATLAB 스레드가 다시 깨어날 때까지 시스템의 다른 스레드에 CPU 시간을 양보합니다. `WaitSecs`는 지정된 기간 동안 MATLAB 스레드를 슬립시킵니다. `Screen('Flip', ...)`은 다음 비디오 블랭킹 구간(video blanking interval)까지 MATLAB 스레드를 슬립시킵니다.

우선순위 값은 MATLAB에 100퍼센트 CPU 시간이 보장되는 비디오 프레임 주기의 비율에 해당합니다:

> [역주] 원문에 `"guranteed"`(`guaranteed`의 오타)가 있습니다.

```matlab
GuaranteedCPUtimePerFramePeriod = priority/10 * framePeriod
```

컴퓨터에 서로 다른 프레임률(frame rates)로 동작하는 다중 비디오 디스플레이가 연결되어 있으면 `Priority`는 가장 짧은 프레임 주기(`framePeriod`)를 선택합니다.

스레드가 지정된 CPU 사용량 한도를 초과할 경우의 결과는 MACH 커널이 실시간 우선순위 상태를 회수(revoke)하는 것입니다. 그러나 MACH 커널이 우선순위를 회수하기로 결정하는 임계값은 알려져 있지 않습니다. 100% CPU 사용률 상태에서 Jaguar Mach 커널은 우선순위 설정 시 요청한 CPU 시간과 무관하게 2.5초 후 우선순위를 회수하는 것이 관찰되었습니다.

> [역주] 원문에 `"The consequence ... are"`(단수 주어에 복수 동사), `"decices"`(`decides`의 오타), `"indepent"`(`independent`의 오타)가 있습니다.

우선순위를 설정한 뒤에 비디오 프레임률을 변경하면, 우선순위 단계를 설정할 때 `Priority`가 사용한 `framePeriod`가 더 이상 실제 프레임 주기와 일치하지 않게 된다는 점에 유의하십시오. 따라서 우선순위 단계는 비디오 모드를 변경하기 전이 아니라 변경한 후에 변경해야 합니다.

#### WINDOWS

Windows 버전의 `Priority`(및 `Rush`)에서 설정되는 우선순위 단계는 "프로세스 우선순위 단계(process priority levels)"입니다. 사용 가능한 우선순위 단계는 `0`, `1`, `2`의 3가지입니다. 단계 `0`은 "일반 우선순위 단계(normal priority level)", 단계 `1`은 "높음 우선순위 단계(high priority level)", 단계 `2`는 "실시간 우선순위 단계(real time priority level)"입니다. 이들은 스레드 우선순위 단계(thread priority levels)와 결합하여 Psychtoolbox 스레드의 절대 우선순위 단계를 결정합니다. Windows에서 스레드는 "라운드 로빈(round robin)" 방식으로 실행되며, 더 높은 우선순위의 스레드가 실행 준비 상태가 아닐 때만 더 낮은 우선순위의 스레드가 CPU 시간 조각(time slice)을 얻습니다. 현재 MATLAB 프로세스를 실시간 우선순위로 설정했을 때 어떤 작업이 선점되는지 확인하는 테스트는 수행되지 않았습니다. 다만 키보드 입력을 차단하는 것으로 보입니다. 예를 들어 우선순위 단계 `2`에서 CLUT 애니메이션이 실행 중이면 강제 종료 키 조합(`Ctrl-Alt-Delete`)이 동작하지 않습니다. 그러나 키보드 입력은 여전히 메시지 큐로 전송되므로, `GetChar`나 `GetClicks`가 우선순위 단계 [2]에서 함께 호출된다면 계속 동작합니다.

> [역주] 원문 웹 페이지에서 문장 끝의 `"2."`가 HTML 변환 과정 중 빈 순서 목록(`<ol><li></li></ol>`)으로 잘못 파싱되어 `"if they are also called at priority level"` 직후 숫자 `2`가 누락되었습니다. 원래 문맥은 `"if they are also called at priority level 2."`입니다.

자신이 정확히 무엇을 하고 있는지 알지 못한다면 일반적으로 `1`보다 높은 우선순위를 선택하지 않는 것이 좋습니다.

#### LINUX

`Priority()` 사용을 활성화하려면 `PsychLinuxConfiguration` 스크립트를 최소 한 번 실행하고 그 지침을 따라야 합니다. `DownloadPsychtoolbox` 또는 `UpdatePsychtoolbox`를 통해 Psychtoolbox를 설치했다면 보통 설치 프로그램이 이 스크립트를 자동으로 실행합니다. 그러나 Linux 배포판의 패키지 관리자나 NeuroDebian 저장소에서 Psychtoolbox를 직접 설치했다면 `PsychLinuxConfiguration` 함수를 수동으로 실행해야 할 수 있습니다.

> [역주] 원문에 `"neccessary"`(`necessary`의 오타)가 있습니다.

GNU/Linux는 `0`에서 `99` 사이의 우선순위 단계를 지원합니다. `0`은 표준 비실시간 시분할(timesharing) 동작을 뜻합니다 — 다른 모든 응용 프로그램과 공정하게 동작합니다. `0`보다 큰 값이 커질수록 실시간 모드를 뜻합니다. MATLAB/Octave 프로세스는 주어진 숫자에 해당하는 우선순위로 실시간 모드에서 스케줄링됩니다 — 숫자가 높을수록 좋지만 시스템 프로세스에 간섭할 가능성도 커집니다. 더 높여야 할 이유가 없는 한 단계 `1`을 유지하도록 하십시오. 같은 머신에서 다른 실시간 응용 프로그램을 병렬로 실행하면서 그 응용 프로그램들에 비해 Psychtoolbox에 더 높은 우선순위를 주려는 경우가 아니라면 보통 단계 `1`이면 충분합니다.

실시간 모드에서 PTB는 또한 MATLAB/Octave의 모든 메모리를 물리 RAM에 잠금(lock down)하여 가상 메모리 관리자에 의해 디스크로 페이징(paged out)되는 것을 방지하려고 시도합니다.

> [역주] 원문에 `"all of Matlab/Octaves memory"`로 소유격 아포스트로피(`Matlab/Octave's`)가 빠져 있습니다.

이 기능이 동작하면 매우 훌륭합니다! 그러나 일부 구형 Linux 환경에서는 잠글 수 있는 메모리 양이 설치된 RAM 메모리의 최대 50%로 제한되어 있어, MATLAB/Octave/실험이 가용 시스템 메모리의 50% 이상을 필요로 하면 이 작업은 실패합니다. 이 경우 PTB는 안내 경고를 출력하지만, 그 외에는 영향 없이 계속 실행됩니다. 실시간 스케줄링은 여전히 유효하며, 단지 메모리 잠금의 추가 이점만 잃게 됩니다.

구형 단일 프로세서 컴퓨터에서는 실시간 모드로 실행할 때 코드에 중단 불가능한 무한 루프를 만들지 않도록 주의하십시오. 그렇지 않으면 시스템이 멈춰 강제 재부팅이 필요할 수 있습니다!

---

### 관련 항목 (See also)

- OS X: `Rush`
- Windows: `Rush`
- OS 9: `Rush`, `ScreenTest`, `RushTest`, `LoopTest`

- 원문 파일 경로: `Psychtoolbox/PsychPriority/Priority.m`
