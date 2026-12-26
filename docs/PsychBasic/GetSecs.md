# GetSecs

> 📘 원문 번역본: [GetSecs — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetSecs.md)

- **원문 URL**: https://psychtoolbox.org/docs/GetSecs
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `GetSecs` 문서 전체 요약·재구성 (기본 호출, 보조 하위 함수, 타이밍 조언, OS별 구현 및 정밀도). 단, `GetSecs AllClocks?`의 상세 반환 형식과 `GetSecsTest` 내부 동작은 원문 본문에 미기재(`미확인`).

## 개요

`GetSecs`는 각 운영체제에서 사용 가능한 **최고 정밀도의 실시간 시계(realtime clock)**를 이용해 현재 시각을 초(second) 단위로 반환합니다.

```matlab
s = GetSecs;
```

- 반환값의 0 기준점(zero point)은 운영체제에 따라 달라지므로 절대 기준 시각으로 의존해서는 안 됩니다. 주로 두 시점의 차이(`t2 - t1`)를 구해 경과 시간이나 반응시간, 자극 시작 시점 간격 등을 계산하는 데 사용합니다.

## 보조 하위 함수

`GetSecs`는 다음 하위 함수를 추가로 지원합니다.

| 호출 형식 | 설명 |
|---|---|
| `GetSecs('Version')` | 버전 번호 등의 정보 출력 |
| `GetSecs('AllClocks')` | 지원하는 모든 시계의 시각 반환 (세부 도움말은 `GetSecs AllClocks?` 실행) |

## 타이밍 측정 전 주의사항 (TIMING ADVICE)

- MATLAB에서 어떤 MEX 함수나 M 파일에 **처음 접근할 때** 디스크에서 불러오는 데 **수백 밀리초(several hundred milliseconds)**가 소요되며, 변수 메모리 할당에도 시간이 걸립니다.
- 정밀한 타이밍 측정에 이 지연이 섞이지 않도록, 측정 시작 전에 사용할 함수를 미리 한 번 호출해 메모리에 올리고 필요한 변수도 사전 할당해 두어야 합니다.
- MEX 파일은 작업 디렉터리를 바꾸거나 `CLEAR MEX` 등으로 플러시하기 전까지, M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

## 운영체제별 구현 및 정밀도

### Windows
- 고성능 카운터를 사용할 수 있으면 `QueryPerformanceCounter()`로 시스템 시작 이후 경과 초를 조회하며, 이때 **마이크로초(microsecond)** 수준의 해상도와 정확도를 제공합니다.
- 고성능 타이머를 사용할 수 없거나 결함·불안정이 감지되면 정확도가 낮은 `timeGetTime()`으로 대체되며, 이 경우 대략 **밀리초(millisecond)** 수준의 해상도와 정확도를 보입니다.
- 일부 Windows 시스템/PC는 특정 조건에서 타이밍 장치에 결함이 있는 것으로 알려져 있어 Psychtoolbox가 런타임 일관성 검사를 수행합니다. 정밀 점검은 `GetSecsTest`(`help GetSecsTest`) 및 Psychtoolbox Wiki FAQ를 참고합니다.

### macOS (원문 표기: OS X)
- 원문 그대로: Apples OSX를 실행하는 머신에서는 `mach_absolutetime()` 호출을 사용하며, 최소 마이크로초 이상의 정확도와 해상도를 제공합니다. 원문 작성 시점 기준으로 알려진 모든 Macintosh 컴퓨터는 안정적으로 동작하는 시계를 갖추고 있습니다.
- **[역주]** 원문에 `"Apples OSX"`(소유격 아포스트로피 누락, 현 macOS) 및 `"mach_absolutetime()"`으로 표기되어 있으나, 실제 macOS Mach 커널 C API 함수명은 `mach_absolute_time()`입니다.

### Linux
- `gettimeofday()` 시스템 콜을 사용하며 일반적으로 **마이크로초** 해상도와 정확도를 제공합니다.
- Linux는 신뢰성·정확도·성능의 균형을 고려해 프로세서 성능 카운터(원문 `"processors performance counter"`), HPET(고정밀 이벤트 타이머), ACPI 전원 관리 타이머 중 시스템에서 가장 정밀한 시계를 자동 선택합니다.
- **[역주]** 원문에 `"processors performance counter"`로 소유격 아포스트로피가 빠져 있습니다(`processor's`).
- 원문 작성 시점 기준으로 Linux 2.6 커널을 실행하는 모든 컴퓨터에서 시계가 안정적으로 동작하는 것으로 알려져 있습니다.

## 원문 미확인 사항

- `GetSecs('AllClocks')`가 반환하는 개별 시계 목록과 출력 인자 구조: `미확인`
- 최신 Windows/macOS(Apple Silicon 포함)/Linux(커널 3.x 이상)에서의 내부 API 변경 여부: `미확인`

## 관련 함수

- `WaitSecs`, `GetSecsTest`
