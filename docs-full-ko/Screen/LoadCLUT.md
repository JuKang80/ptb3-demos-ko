# Screen('LoadCLUT') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-LoadCLUT
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('LoadCLUT') — 하드웨어 CLUT 감마 테이블 로드 (구형 호환용)](../../docs/Screen/LoadCLUT.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldclut = Screen('LoadCLUT', ScreenNumber [, clut] [, startEntry=0] [, bits=8]);
```

지정한 화면의 하드웨어 감마 테이블(hardware gamma table)을 로드하거나 조회합니다. 새 `'clut'` 하드웨어 감마 테이블을 전달하는 경우 `'clut'`은 `1`행에서 `(256-startEntry)`행, 그리고 `3`열로 이루어진 행렬이어야 합니다. 각 행은 단일 색상 인덱스 값에 대응하며, 해당 색상의 픽셀을 출력하는 데 사용할 빨강(Red), 초록(Green), 파랑(Blue) 값을 담습니다. `'startEntry'`를 제공하면 하드웨어 CLUT이 인덱스 `0` 대신 색상 인덱스 `'startEntry'`부터 전달한 테이블로 덮어씌워집니다. 하드웨어 CLUT의 색상 인덱스 중 일부만 업데이트하려는 경우 몇 개의 행만 포함한 `clut`을 자유롭게 제공할 수 있습니다. 1열은 빨강 값, 2열은 초록 값, 3열은 파랑 값으로 특정 인덱스의 하드웨어 CLUT에 로드할 값입니다. 테이블의 값은 `0`(어두운 픽셀)과 `'max'`(최대 DAC 출력 강도) 사이 범위에 있어야 하며, 여기서 `'max'`는 그래픽 하드웨어의 RAMDAC이 지원하는 비트 수에 따라 달라집니다. Psychtoolbox는 현재 RAMDAC의 비트 해상도를 알 수 있는 방법이 없으므로 선택적 인자 `'bits'`로 이를 제공해야 합니다. `'bits'` 설정을 제공하지 않으면 안전한 기본값인 8비트가 사용됩니다. `'bits'` 대 `'max'`의 예시는 다음과 같습니다: 8비트(기본값) --> `max = 255`, 9비트 --> `max = 511`, 10비트 --> `max = 1023`, 12비트 --> `max = 4095`.

MacOS-X와 Linux에서는 이 함수가 임의의 CLUT 테이블을 받아들이므로 고속 CLUT 애니메이션에 적합합니다. Microsoft Windows에서는 단조 증가(monotonically increasing)하는 값을 가진 테이블만 유효한 것으로 간주됩니다. 다른 테이블은 운영체제에 의해 거부되며 — Microsoft 시스템 설계자들의 이 놀랍도록 현명한 결정에 대해 우리가 할 수 있는 일은 없습니다 :( — 따라서 Windows에서는 이 함수가 CLUT 애니메이션에 적합하지 않고 디스플레이 장치의 선형화(linearizing) 또는 보정(calibrating) 용도로만 사용할 수 있습니다.

주의(PLEASE NOTE): `LoadCLUT`은 구형 OS-9 PTB 및 구형 Windows PTB의 오래된 코드가 계속 동작하도록 하기 위해서만 제공됩니다. 이 함수는 단지 `'LoadNormalizedGammaTable'`을 감싼 래퍼(wrapper)일 뿐입니다. 새 코드에는 `'LoadNormalizedGammaTable'`을 사용하십시오. 해당 함수는 `0.0`과 `1.0` 사이의 정규화된 범위 값을 받으므로 DAC 해상도와 무관하며, 실제 DAC 해상도를 모르더라도 감마 테이블에 대해 항상 가능한 최고 해상도를 제공합니다.

이 함수는 선택적 반환 인자로 기존 CLUT을 반환합니다. `clut`을 전달하지 않으면 기존 CLUT만 반환합니다.

### 관련 항목 (See also)

`LoadNormalizedGammaTable`, `ReadNormalizedGammaTable`
