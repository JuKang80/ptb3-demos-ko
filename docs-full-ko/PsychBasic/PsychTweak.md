# PsychTweak — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychTweak
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychTweak — PTB 저수준 동작·디버깅 파라미터 조정](../../docs/PsychBasic/PsychTweak.md)

---

##### > Psychtoolbox > PsychBasic

`PsychTweak()` — 다양한 Psychtoolbox 매개변수에 조정(tweak)을 적용합니다.

이 함수는 Psychtoolbox의 일부 저수준 동작 매개변수를 조정할 수 있게 해 줍니다. 이러한 조정은 특정 파일만이 아니라 모든 MEX 파일에 영향을 미치는 경우가 많습니다. 다른 어떤 Psychtoolbox MEX 파일이라도 사용하기 전에 반드시 이 함수를 먼저 실행해야 하며, 그렇지 않으면 MEX 파일들이 일관된 설정을 받아들이지 못해 이상한 현상이 발생할 수 있습니다. 확실하지 않다면 이 함수를 실행하기 전에 `"clear mex"`를 실행합니다.

### 사용 가능한 하위 함수 (Available subfunctions)

```matlab
PsychTweak('Reset');
```

— 전부는 아니지만 일부 조정 설정을 기본값으로 재설정합니다.

```matlab
PsychTweak('PrepareForVirtualMachine');
```

— Psychtoolbox가 가상 머신(Virtual Machine) 안에서 어느 정도 실행될 수 있도록 일부 설정을 조정합니다. 실제 실험(production) 용도로는 적합하지 않은 수준으로 간신히 동작하는 정도이지만, 툴박스 자체의 기본 테스트 및 개발이나 간단한 데모를 실행하기에는 충분합니다.

```matlab
PsychTweak('ScreenVerbosity', verbosity);
```

— `Screen()`의 초기 출력 상세도(verbosity) 수준을 설정합니다. 이 설정은 `Screen('Preference','Verbosity')`로 재정의할 수 있습니다. 기본 출력 상세도는 `3` = 오류(Errors), 경고(Warnings) 및 일부 정보(Info) 출력입니다.

```matlab
PsychTweak('UseGPUIndex', gpuidx);
```

— Linux와 OSX에서 자동으로 선택되는 GPU 대신 인덱스 `'gpuidx'`에 해당하는 GPU를 저수준 접근에 사용합니다. 이 기능은 다중 GPU(multi-gpu) 시스템에서만 동작합니다. 하이브리드 그래픽스(Hybrid-Graphics) MacBookPro 노트북은 자동으로 처리되므로 이 수동 선택이 필요하지 않습니다. 수동 선택은 여러 개의 고성능 GPU가 장착된 MacPro나 PC 워크스테이션 같은 전통적인 다중 GPU 시스템에서 필요합니다. 이러한 시스템에서는 보통 첫 번째 GPU(인덱스 `0`)가 항상 사용되며, 이 명령을 통해 그 선택을 재정의할 수 있습니다.

### GStreamer 기반 함수 디버깅 (Debugging of GStreamer based functions)

```matlab
PsychTweak('GStreamerDebug', debugconfig);
```

— GStreamer 저수준 디버그 출력의 상세도(verbosity) 수준을 선택합니다. 디버그 옵션에 대한 설명은 https://gstreamer.freedesktop.org/documentation/tutorials/basic/debugging-tools.html 을 참고합니다.

```matlab
PsychTweak('GStreamerDumpFilterGraph', targetDirectory);
```

— GStreamer가 중요한 파이프라인 상태 변화가 있을 때마다 현재 미디어 처리 파이프라인의 스냅샷을 `.dot` 파일로 덤프하도록 요청합니다. 이러한 `.dot` 파일은 GraphViz 같은 오픈소스 도구로 읽어 미디어 처리 파이프라인의 전체 구조와 상태를 시각화할 수 있습니다. `targetDirectory`는 `.dot` 파일이 기록될 기존 디렉터리의 전체 경로여야 합니다.

```matlab
PsychTweak('GStreamerPlaybackThreadingMethod', methodId);
```

— 사용자 코드가 멀티스레드 비디오 디코딩을 요청한 경우, GStreamer가 비디오 재생에 멀티스레드 비디오 디코딩 방식 `'methodId'`를 사용하도록 요청합니다. 일부 코덱만 이 기능을 지원합니다. 현재 사용 가능한 값은 다음과 같습니다.

- `1` = 프레임 스레딩(Frame-Threading)
- `2` = 슬라이스 스레딩(Slice-Threading)
- `3` = `2+1` = 프레임 및 슬라이스 스레딩(Frame and Slice threading)

기본적으로는 프레임+슬라이스 스레딩이 사용됩니다.

### USB 기반 함수 디버깅 (Debugging of USB based functions)

```matlab
PsychTweak('LibUSBDebug', verbosity);
```

— USB 함수의 저수준 디버그 출력 상세도(verbosity) 수준을 선택합니다. 현재 이 설정은 `PsychHID`, `PsychKinectCore`, 일부 비디오 캡처 함수 등 `libusb-1.0` 기반 함수들의 디버그 수준을 설정합니다.

가능한 값: `0` = 출력 없음(Silence, 기본값), `1` = 오류(Errors), `2` = 오류 + 경고(Errors + Warnings), `3` = 오류 + 경고 + 정보 메시지(Errors + Warnings + Info messages).

### Linux 전용 조정 (Linux only tweaks)

```matlab
PsychTweak('GetSecsClock', clockid);
```

— `GetSecs`, `WaitSecs`와 `Screen()`, `PsychPortAudio()` 등의 모든 타이밍 및 타임스탬프와 같은 모든 타이밍 함수에 사용할 시스템 시계 종류를 선택합니다.

`clockid`는 다음 중 하나일 수 있습니다.

- `0` = `CLOCK_REALTIME` (일명 `gettimeofday()` 시각 또는 벽시계(wall clock)). 기본값입니다. 1970년 1월 1일 자정 이후의 초를 셉니다. 이 시계는 시스템 관리자나 NTP 네트워크 시각 서비스 같은 외부 시각 서비스에 의해 설정될 수 있습니다. NTP나 시스템 관리자의 동작에 따라 시각이 앞으로 또는 뒤로 점프할 수 있으며, 윤초(leap seconds)도 비슷한 현상을 일으킬 수 있습니다. 여러 컴퓨터가 모두 NTP 또는 PTP 시각 소스로 구동되는 경우 컴퓨터 간 시계를 쉽게 동기화할 수 있습니다.
- `1` = `CLOCK_MONOTONIC`. 이 시계는 뒤로 점프할 수 없으며 항상 단조 증가(monotonically increasing)합니다. 영점(zero point)은 보통 시스템 부팅 시각입니다. 시스템이 절전/수면 상태(suspended / sleeping)가 되면 멈춥니다. 사용 가능한 경우 NTP 또는 PTP 같은 외부 시각 소스에 의해 시계가 여전히 서서히 보정(slewed)됩니다. 여러 컴퓨터나 장비 간에 일관된 시각을 맞출 필요가 없다면 가장 효율적인 선택이 될 수 있습니다.
- `4` = `CLOCK_MONOTONIC_RAW`. `CLOCK_MONOTONIC`과 비슷하지만 NTP나 PTP 같은 외부 기준 시각 소스에 대한 시간 보정을 수행하지 않습니다.
- `7` = `CLOCK_BOOTTIME`. `CLOCK_MONOTONIC`과 비슷하지만 시스템이 수면 상태인 동안에도 계속 시간을 셉니다.

정밀도와 정확성이 어느 정도 검증된 값은 `clockid` `0`과 `1`뿐이라는 점에 유의합니다. 다른 설정을 사용하면 함수가 오작동하거나 부정확해질 수 있습니다.

### MS-Windows 전용 조정 (MS-Windows only tweaks)

```matlab
PsychTweak('DontDisableProcessorIdling', dontDisable);
```

— `'dontDisable'`을 `1`로 설정하면 특정 `Screen()` 작업(예: `'OpenWindow'`에서의 화면 주사율 보정 및 타이밍 시작 테스트) 중에 프로세서 유휴 상태(processor idling)를 비활성화하지 않습니다. 기본적으로 일부 테스트 중에는 CPU 코어를 100% 활성 상태로 유지하고 CPU가 더 높은 C-상태(C-states)로 전환하는 것(즉, C1 이상으로 전환하는 것)과 같은 전력 관리 동작을 막기 위해 프로세서 유휴 상태가 비활성화됩니다. 이는 시스템의 유휴 전력 소비를 일시적으로 증가시키지만, C-상태 전환으로 인한 타이밍 노이즈를 줄여 타이밍 테스트의 품질과 신뢰성을 높이고 "거짓 양성(false positive)" 테스트 실패 빈도를 줄이는 데 도움이 됩니다. 그러나 이 동작은 다른 서드파티 CPU 성능 조정 도구나 저수준 튜닝 조치의 작동에 간섭할 수 있습니다. 따라서 이 `PsychTweak()` 설정을 통해 테스트 중 프로세서 유휴 비활성화를 건너뛸 수 있습니다.

```matlab
PsychTweak('BackwardTimejumpTolerance', secs);
```

— 시계 오류 처리를 트리거하지 않고 시스템 시계가 최대 `secs`초만큼 과거의 시각을 보고하는 것(즉, 시각이 뒤로 점프하는 것)을 허용합니다. 결함이 있거나 미흡한 일부 컴퓨터 하드웨어는 이러한 오동작을 보이며 MS-Windows가 이를 처리하지 못합니다. 정상적이라면 PTB가 우회 조치와 오류 처리를 실행하지만, MS-Windows에서 일부 시스템이 아예 동작하게 하려면 최신 세대 프로세서 하드웨어에서도 소량의 이러한 오류는 허용해야 하는 것으로 보입니다.

기본적으로 PTB는 최대 100나노초(즉, `1e-7`초)의 오류를 허용합니다. 일부 Intel Core i5 / i7 CPU에서는 수 마이크로초, 때로는 10마이크로초를 넘는 오류도 보고된 바 있습니다.

```matlab
PsychTweak('ForwardTimejumpTolerance', secs);
```

— 시계 오류 처리를 트리거하지 않고 시스템 시계가 최대 `secs`초만큼 미래의 시각을 보고하는 것(즉, 시각이 앞으로 점프하는 것)을 허용합니다. 결함이 있거나 미흡한 일부 컴퓨터 하드웨어는 이러한 오동작을 보이며 MS-Windows가 이를 처리하지 못합니다. 정상적이라면 PTB가 우회 조치와 오류 처리를 실행하지만, MS-Windows에서 일부 시스템이 아예 동작하게 하려면 최신 세대 프로세서 하드웨어에서도 소량의 이러한 오류는 허용해야 하는 것으로 보입니다.

기본적으로 PTB는 최대 250밀리초(즉, `0.25`초)의 오류를 허용합니다. 이는 정상적으로 작동하는 시스템에서 그렇게 큰 오류가 발생할 것으로 예상해서가 아니라, 부하가 심한 시스템에서 오탐(false alerts)을 피하기 위해 감지 로직에 어느 정도의 여유가 필요하기 때문입니다.

```matlab
PsychTweak('ExecuteOnCPUCores', corelist);
```

— 다중 코어 / 다중 프로세서 컴퓨터에서 타이밍에 민감한 Psychtoolbox 처리 스레드의 실행을 논리 프로세서 코어의 일부 하위 집합으로 제한합니다. 이를 통해 타이밍 하드웨어의 일부 버그를 우회할 수 있지만, 더 무거운 작업 부하에서는 Psychtoolbox의 성능과 전반적인 타이밍 동작을 심각하게 저하시킬 수 있으므로 시스템 구성과 응용 프로그램에 따라 도움이 될 수도 있고 해가 될 수도 있습니다.

`corelist`는 PTB 스레드가 실행할 수 있도록 허용할 코어 번호들의 벡터여야 합니다. 번호는 `0`부터 시작하며, 즉 첫 번째 프로세서 코어의 번호는 `0`입니다.

기본적으로 PTB는 Windows Vista 이상이나 Windows 외의 운영체제에서는 스레드를 제한하지 않지만, Windows XP에서는 모든 스레드를 코어 `0`으로 제한합니다. 이 매개변수의 가장 의미 있는 용도는 Windows Vista 이상에서 코어 `0`으로 제한하는 것이 도움이 된다는 사실을 알고 있을 때 처리를 코어 `0`으로 제한하거나, Windows XP에서 해당 시스템 구성이 다중 코어 모드의 타이밍 버그에 취약하지 않다는 사실을 알고 있을 때 모든 사용 가능한 코어에서 스레드가 실행되도록 허용하는 것입니다. PTB는 보통 어떤 OS에서든 타이밍 버그가 감지되면 자동으로 단일 코어 동작으로 전환하여 스스로 문제를 해결하려고 시도합니다.

```matlab
PsychTweak('ClockWorkarounds' [, warning = 1][, lockCores = 1][, lowres = 0][, abort = 0][, defaultlowres = 0]);
```

— 하드웨어 결함이나 잘못된 구성으로 인한 시계 문제를 PTB가 감지했을 때 어떻게 동작할지 정의합니다. 모든 플래그는 `1` = 활성화, `0` = 비활성화의 불리언 값이며, 모두 합리적인 기본값을 가진 선택적 인자입니다.

- `warning`: `1` = 명령 창에 치명적 경고 메시지를 출력하여 스크립트의 타이밍이 손상되었을 수 있음을 사용자에게 경고합니다. 이 설정은 기본적으로 켜져 있습니다.
- `lockCores`: `1` = 문제의 첫 징후가 보이면 단일 프로세서 동작으로 전환하여 모든 처리 스레드를 CPU 코어 `0`에 고정한 뒤 계속 진행합니다. 다중 프로세서 관련 시계 버그의 상당수는 이 방법으로 "해결"할 수 있지만, 다중 코어 머신의 다른 모든 코어가 사실상 유휴 상태로 놀고 있는 동안 모든 스레드가 단일 프로세서 코어 하나에서 연산 시간을 두고 경쟁해야 하므로 성능과 실행 타이밍이 심각하게 저하될 수 있습니다. 자세한 설명은 `ExecuteOnCPUCores` 도움말을 참고합니다. 이 설정은 기본적으로 켜져 있습니다.
- `lowres`: `1` = `lockCores` 우회 조치가 비활성화되었거나 문제 해결에 효과가 없는 것으로 판명되면 저해상도 백업 타이머로 전환합니다. 저해상도 타이머는 `+/- 1 msec` 해상도만 제공하며, 이 우회 조치는 아주 단순한 실험 스크립트만 계속 실행할 수 있게 해 줄 뿐입니다. `PsychPortAudio`를 통한 사운드, 비디오 캡처 또는 비디오 녹화 및 기타 하드웨어 입출력이 포함된 실험 스크립트는 이상한 방식으로 실패할 수 있습니다. 단순한 스크립트에서도 새롭고 기묘한 타이밍 관련 문제가 발생할 수 있습니다. 이러한 문제 때문에 이 설정은 기본적으로 꺼져 있습니다.
- `abort`: `1` = `lockCores` 우회 조치로 시계 문제를 충분히 해결/우회할 수 없는 경우(즉, 우회 조치를 활성화한 뒤에도 연속으로 시계 오류가 감지되는 경우) 사용자 스크립트/세션을 중단합니다. 이 설정은 기본적으로 꺼져 있습니다.
- `defaultlowres`: `1` = 고정밀 시계를 무시하고 기본적으로 저해상도 백업 타이머를 사용합니다. 결함이 있는 시스템에서 스크립트가 간신히 돌아가도록 도울 수는 있지만, `lowres` 우회 조치와 동일한 문제가 있으므로 실제 실험(production) 용도로는 권장하지 않습니다. 이 설정은 기본적으로 꺼져 있습니다.

### 변경 이력 (History)

- `9.07.2012 mk`: 최초 작성.
- `31.08.2014 mk`: `'DisableCVDisplayLink'` 옵션을 제거했습니다. `CVDisplayLinks`는 신뢰성이 매우 떨어지고 충돌이 잦기 때문에 PTB 3.0.12부터 기본적으로 꺼져 있으며, 사용하려면 `Screen('Preference')`를 통해 `VBLTimestampingmode > 0`을 선택하여 활성화해야 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/PsychTweak.m`
