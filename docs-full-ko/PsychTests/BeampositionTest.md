# BeampositionTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BeampositionTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BeampositionTest — GPU 스캔아웃 빔 위치 조회 테스트](../../docs/PsychTests/BeampositionTest.md)

---

##### > Psychtoolbox > PsychTests

`BeampositionTest` — GPU 스캔아웃 위치("beamposition") 조회 기능을 테스트합니다.

사용법:

```matlab
BeampositionTest([n=10000][, screenid=max][, synced=0])
```

화면 `'screenid'`(기본값 = 최대 `screenid`)에 온스크린 윈도우를 열고 샘플 루프를 실행하여 `'n'`회(기본값 `10000`)의 빔 위치(beamposition) 조회를 수행합니다. `'synced' == 0`이면 가능한 최대 속도로 조회하고, 그렇지 않으면 `Screen('Flip')`을 수행한 뒤 각 `Flip` 직후, 즉 수직 귀선(vertical retrace)에 동기화하여 샘플을 1개씩 수집합니다.

그런 다음 수집한 샘플을 여러 figure에 그래프로 그립니다: 샘플 횟수 대비 빔 위치, 시간 대비 빔 위치, 모든 샘플링된 빔 위치의 히스토그램, 그리고 각 조회에 걸린 시간(ms 단위).

### 정상 작동하는 시스템에서 보여야 하는 결과:

시간 또는 샘플 횟수에 따른 빔 위치는 스캔아웃이 0에서 시작해 PTB의 MATLAB 출력에 보고되는 `VBL Endline` 값까지 증가하는 주기적인 톱니파(sawtooth) 패턴을 보여야 합니다. 히스토그램은 구간 0부터 `"VBL Endline"` 구간까지 모든 구간에서 균일한 분포(평평한 직선)를 보여야 합니다. 조회 시간은 낮은 마이크로초 범위여야 하며, 예를 들어 최신 머신에서는 평균 20–30 µs를 크게 넘지 않아야 합니다.

### 그 밖에 관찰될 수 있는 현상:

- 조회 시간에 주기적인 스파이크가 나타나고 히스토그램에서 `"VBL Startline"`보다 높은 값에 일부 공백이나 신호의 완전한 손실이 있거나 빔 위치 구간 0에 스파이크가 있는 경우: 그래픽 드라이버나 하드웨어에 작은 버그가 있으며, PTB가 더 긴 조회 시간과 그에 따른 약간의 실시간 성능 저하를 대가로 이를 보정할 수 있습니다. 보통 빔 위치 조회가 약간 손상되었다는 경고가 함께 출력됩니다.
- 조회 시간에 스파이크는 없지만 히스토그램과 그래프에서 `"VBL Startline"`보다 큰 값이 전혀 나타나지 않는 경우: 그래픽 드라이버가 약간 손상되었으나 PTB가 문제를 감지하지 못해 버그를 보정하지 못한 상태입니다. 수동으로 우회(workaround)를 활성화하는 방법은 `'help ConserveVRAMSettings'`의 `'kPsychUseBeampositionQueryWorkaround'` 섹션에 설명되어 있습니다.
- 디스플레이에 비해 빔 위치 값이 비현실적으로 크거나 작은 경우: 다중 디스플레이 환경에서 PTB가 잘못된 디스플레이를 조회하고 있을 수 있습니다. 해결 방법은 `'help DisplayOutputMappings'`를 참고하십시오.
- 모든 빔 위치가 0으로 평평한 직선인 경우: 현재 구성에서 빔 위치 조회가 지원되지 않거나 비활성화되었거나 고장 난 상태입니다. 정상 작동해야 하는 환경이라면 다중 디스플레이 구성에서 PTB가 잘못된 디스플레이를 조회하고 있을 수 있으므로 `'help DisplayOutputMappings'`에서 해결책을 참고하십시오. 다른 가능한 해결책으로는 OSX에서 `PsychtoolboxKernelDriver`를 설치·로드하거나(`'help PsychtoolboxKernelDriver'`), Linux에서 `PsychLinuxConfiguration`을 실행하고 머신을 한 번 재부팅해 PTB 자체 빔 위치 조회 메커니즘을 활성화하는 방법이 있습니다. Linux에서 자유 오픈소스 그래픽 드라이버를 사용하는 경우에는 빔 위치 조회보다 훨씬 더 견고하고 정밀한 내장 타임스탬핑 메커니즘이 있으므로 이 작업이 필요하지 않습니다. Linux에서 NVidia 또는 AMD 독점 바이너리 드라이버를 사용하는 경우에는 해당 머신에서 반드시 한 번은 이 작업이 필요합니다. OSX에서는 Intel 및 AMD 그래픽 카드에 대한 OS 지원이 전무하고 NVidia 그래픽 카드 지원도 점점 망가지고 있어 이 작업이 점점 더 필수적이 되고 있습니다. OSX에서 NVidia 그래픽 카드를 쓰는 경우 추가로 `'help ConserveVRAMSettings'`의 `kPsychDontUseNativeBeamposQuery` 섹션에 설명된 조치를 적용해야 합니다.
- 0은 아니지만 어떤 고정된 값으로 평평한 직선이 나오는 경우: 앞 문단을 참고하십시오. 커널 드라이버를 설치하거나 Linux를 올바르게 설정하고, OSX에서는 `kPsychDontUseNativeBeamposQuery` 조치를 적용하며, 필요하면 `'help DisplayOutputMappings'`의 조치를 적용하십시오.
- 톱니파가 아닌 이상한 패턴이 보이는 경우: 그래픽 드라이버가 완전히 망가진 상태이며, Apple Retina 디스플레이나 기타 LCD 평판 패널이 장착된 OSX 기반 Apple 머신에서 흔히 발견됩니다. 해결책은 앞 문단을 참고하십시오.

-> 대부분의 해결책은 손상되거나 누락된 OS 구현 대신 PTB 자체 빔 위치 조회 구현으로 전환한 뒤 몇 가지 세부 조정을 거치는 것입니다.

-> MS-Windows에서는 `Screen()`이 문제를 감지했을 때 자동으로 적용하는 수정 외에는 망가진 조회를 고칠 방법이 보통 없습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/BeampositionTest.m`
