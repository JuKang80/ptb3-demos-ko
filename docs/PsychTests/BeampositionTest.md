# BeampositionTest — GPU 스캔아웃 위치(빔 위치) 조회 테스트

- 원문: https://psychtoolbox.org/docs/BeampositionTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
BeampositionTest([n=10000][, screenid=max][, synced=0])
```

GPU 스캔아웃 위치("beamposition") 조회를 테스트해요. 화면 `screenid`(기본값은 최대 screenid)에 온스크린 창을 열고 샘플 루프를 실행해 빔 위치 조회를 `n`회(기본값 10000) 수행해요. `synced`가 0이면 가능한 한 빠르게 조회하고, 아니면 `Screen('Flip')`을 수행한 뒤 Flip마다, 즉 수직 귀선(vertical retrace)에 맞춰 샘플을 하나씩 가져와요.

이후 샘플을 여러 그림으로 그려요. 샘플 수 대비 빔 위치, 시간 대비 빔 위치, 샘플링한 모든 빔 위치의 히스토그램, 각 조회에 걸린 시간(ms)이에요.

## 제대로 동작하는 시스템에서 보여야 하는 모습

시간이나 샘플 수 대비 빔 위치는 주기적인 톱니 패턴을 보여야 해요. 스캔아웃이 0에서 시작해 PTB의 Matlab 출력이 보고하는 VBL Endline 값까지 증가해요. 히스토그램은 0번 구간부터 "VBL Endline" 구간까지 모든 구간에 고른 분포(평평한 선)를 보여야 해요. 조회 시간은 낮은 마이크로초 범위여야 하며, 예를 들어 현대적인 컴퓨터에서는 평균 20~30마이크로초를 크게 넘지 않아야 해요.

## 그 밖에 볼 수 있는 모습

- 조회 시간의 주기적 스파이크와 간격, 또는 "VBL Startline"보다 높은 값에서 히스토그램 신호가 완전히 사라지거나 빔 위치 0번 구간에 스파이크가 생기는 경우: 그래픽 드라이버나 하드웨어에 작은 버그가 있어 PTB가 보상할 수 있지만, 조회 시간이 길어져 시스템의 실시간 동작이 다소 나빠지는 대가가 있어요. 보통 빔 위치 조회가 다소 깨졌다는 경고가 함께 나와요.
- 조회 시간 스파이크는 없지만 히스토그램과 그림에 "VBL Startline"보다 높은 값이 전혀 없는 경우: 그래픽 드라이버가 다소 깨졌지만 PTB가 문제를 감지하지 못해 보상하지 못한 거예요. 우회 방법을 수동으로 켜는 법은 `help ConserveVRAMSettings`의 `kPsychUseBeampositionQueryWorkaround` 절에 설명돼 있어요.
- 디스플레이에 비해 믿을 수 없을 만큼 높거나 낮은 빔 위치: 다중 디스플레이 구성에서 PTB가 잘못된 디스플레이를 조회할 수 있어요. 해결법은 `help DisplayOutputMappings`를 보라고 해요.
- 전부 0인 빔 위치의 평평한 선: 해당 구성에서 빔 위치 조회가 지원되지 않거나, 비활성화됐거나, 깨진 거예요. 동작해야 한다고 안다면 다중 디스플레이 구성에서 PTB가 잘못된 디스플레이를 조회할 수 있으니 `help DisplayOutputMappings`를 보라고 해요. 다른 해결법은 OSX에서 PsychtoolboxKernelDriver를 설치·로드하거나(`help PsychtoolboxKernelDriver`), Linux에서 PsychLinuxConfiguration을 실행하고 컴퓨터를 한 번 재부팅해 자체 빔 위치 조회 메커니즘을 켜는 거예요. Linux에서는 자유·오픈소스 그래픽 드라이버를 쓸 때 이게 필요 없어요. 이 드라이버에는 빔 위치 조회보다 더 견고하고 정확한 내장 타임스탬핑 메커니즘이 있기 때문이에요. Linux에서 NVidia나 AMD 독점 바이너리 드라이버를 쓸 때는 주어진 컴퓨터에서 한 번은 항상 필요해요. OSX에서는 Intel·AMD 그래픽 카드에 OS 지원이 전혀 없고 NVidia 그래픽 카드 지원도 점점 깨지고 있어 점점 필요해지고 있어요. OSX에서 NVidia 그래픽 카드를 쓸 때는 `help ConserveVRAMSettings`의 kPsychDontUseNativeBeamposQuery 절 조치도 추가로 적용해야 해요.
- 0이 아닌 고정값의 평평한 선: 앞 문단과 같아요. 커널 드라이버를 설치하거나 Linux를 제대로 설정하고, OSX에서는 kPsychDontUseNativeBeamposQuery 수정을 적용하며, 필요하면 `help DisplayOutputMappings` 조치를 적용하라고 해요.
- 톱니가 아닌 이상한 패턴: 완전히 깨진 그래픽 드라이버로, Apple Retina 디스플레이나 다른 LCD 평면 패널을 쓰는 Apple 컴퓨터의 OSX에서 자주 볼 수 있다고 해요. 수정법은 앞 문단을 보라고 해요.

대부분의 수정법은 깨졌거나 없는 OS 구현 대신 자체 빔 위치 조회 구현으로 전환한 뒤 약간 조정하는 거예요. MS-Windows에서는 `Screen()`이 문제를 감지할 때 적용하는 자동 수정 외에 깨진 조회를 고칠 방법이 보통 없다고 해요.

원본 파일은 `Psychtoolbox/PsychTests/BeampositionTest.m`이에요.

[역주] 원문은 "a onscreen window", "values abouve", "beampositionq queries"로 적어요. an onscreen window, above, beamposition queries의 표기예요.
