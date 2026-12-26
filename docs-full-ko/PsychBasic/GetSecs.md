# GetSecs — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetSecs
> 확인 날짜: 2026-12-26
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (MIT/GPL 원저작자 귀속)
> 실기 검증: 미검증 (문서 번역 기준)
> 요약본: [GetSecs](../../docs/PsychBasic/GetSecs.md)

---

##### Psychtoolbox > GetSecs

```matlab
s=GetSecs
```

`GetSecs`는 (높은 정밀도로) 시각을 초 단위로 반환합니다. `GetSecs`는 각 운영체제에서 가장 정밀도가 높은 실시간 시계(realtime clock)를 사용합니다. 영점(zero point, `GetSecs`가 `0`을 보고하는 시점)은 운영체제에 따라 다르므로 이에 의존해서는 안 됩니다.

### GetSecs는 다음 하위 함수들도 추가로 지원합니다:

- `'Version'` - 버전 번호 등을 알려 줍니다.
- `'AllClocks'` - 지원하는 모든 시계로부터 시각을 반환합니다.

더 자세한 정보/도움말을 보려면 `"GetSecs AllClocks?"`를 입력하십시오.

타이밍 조언(TIMING ADVICE): 어떤 MEX 함수나 M 파일에 처음 접근할 때 MATLAB이 디스크에서 이를 불러오는 데 수백 밀리초(several hundred milliseconds)가 걸립니다. 변수를 할당하는 데도 시간이 걸립니다. 보통은 타이밍 측정을 시작하기 전에 사용할 모든 함수가 메모리에 로드되어 있고 사용할 모든 변수가 할당되어 있도록 함으로써 이러한 지연을 타이밍 측정에서 제외하고자 할 것입니다. MEX 파일은 (예를 들어 디렉터리를 변경하거나 `CLEAR MEX`를 호출하여) MEX 파일을 플러시하기 전까지 로드된 상태로 유지됩니다. M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

#### Win

Windows 머신에서는 성능 카운터(performance counter)를 사용할 수 있는 경우 시스템 시작 이후 경과 초를 얻기 위해 고정밀 `QueryPerformanceCounter()` 호출이 사용됩니다. 그렇지 않거나 고정밀 타이머에 결함이 있거나 신뢰할 수 없는 것으로 판명되면 덜 정확한 `timeGetTime()` 시스템 호출이 사용됩니다. 일부 Windows 시스템과 PC는 특정 조건에서 타이밍 장치에 결함이 있거나 신뢰할 수 없는 것으로 알려져 있습니다.

> [역주] 원문에 `"Some windows systems and pc's"`로 복수형에 아포스트로피(`pc's` → `PCs`)가 쓰였습니다.

Psychtoolbox는 런타임에 이러한 시스템을 감지하고 처리하려고 시도하며, 런타임 일관성 검사를 수행합니다. 더 철저한 테스트를 위해서는 `GetSecsTest`를 실행하십시오. 더 많은 배경 정보는 `"help GetSecsTest"`뿐만 아니라 Psychtoolbox Wiki의 FAQ 섹션도 참고하십시오. Windows에서의 시간 해상도는 상황에 따라 다릅니다. 고정밀 시계가 사용되면 마이크로초 수준의 해상도와 정확도를 갖게 되며, 대체(fallback) 시계가 사용되면 대략 밀리초 수준의 해상도와 정확도를 갖게 됩니다.

#### OSX

Apple의 OS X를 실행하는 머신에서는 `mach_absolutetime()` 호출이 사용되며, 이는 최소 마이크로초 수준의 정확도와 해상도를 제공합니다. 현재까지 알려진 바에 따르면 모든 Macintosh 컴퓨터는 신뢰성 있게 동작하는 시계를 갖추고 있습니다.

> [역주] 원문에 `"Apples OSX"`(소유격 아포스트로피 누락, 현 macOS) 및 `"mach_absolutetime()"`으로 표기되어 있으나, 실제 macOS Mach 커널 C API 함수명은 `mach_absolute_time()`입니다.

#### LINUX

Linux에서는 `gettimeofday()` 시스템 호출이 사용되며, 일반적으로 마이크로초 수준의 해상도와 정확도를 갖습니다. Linux는 신뢰성, 정확도, 성능 사이에서 가장 좋은 절충점을 제공하는 시계—대개 프로세서의 성능 카운터(performance counter), 또는 HPET 고정밀 이벤트 타이머(high precision event timer), 또는 ACPI 전원 관리 타이머(power management timer)—가 무엇이든 해당 시스템에서 가장 정밀한 시계를 이 호출에 항상 선택합니다.

> [역주] 원문에 `"the processors performance counter"`로 소유격 아포스트로피(`processor's`)가 빠져 있습니다.

현재까지 알려진 바에 따르면 Linux 2.6 커널을 실행하는 모든 컴퓨터는 신뢰성 있게 동작하는 시계를 갖추고 있습니다.

### 관련 항목 (See also)

`WaitSecs`, `GetSecsTest`

> [역주] 원문은 `"See also: WaitSecs, GetSecsTest,"`처럼 끝에 쉼표가 남아 있습니다.
