# Datapixx('GetVideoStatus') — 비디오 입력·출력 상태 조회

> 📘 원문 번역본: [Datapixx('GetVideoStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetVideoStatus.md)

비디오 해상도·주사율, 스테레오·오버레이·픽셀 동기화·VIEWPixx 백라이트·PROPixx 설정 등 비디오 상태 전반을 구조체로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
videoStatus = Datapixx('GetVideoStatus');
refreshHz = videoStatus.verticalFrequency;  % 수직 프레임률(Hz)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | 비디오 신호·모드·하드웨어 상태 구조체 | — |
| `horizontalResolution` / `verticalResolution` / `horizontalTotal` / `verticalTotal` | 표시 픽셀·라인 수 및 블랭킹 포함 전체 도트·라인 수 | — |
| `verticalFrequency` / `horizontalFrequency` / `dotFrequency` / `overClocked` | 수직·수평·도트 주파수(Hz), 입력 클록 초과 여부(`1`/`0`) | — |
| `mode` / `greyscaleMode` / `receivingVideo` / `receivingDualLinkVideo` | `SetVideoMode`·`SetVideoGreyscaleMode` 설정, DVI 수신 여부(`1`/`0`), 듀얼링크 여부(`1`/`0`) | — |
| `stereoEye` / `verticalStereo` / `stereoBlueline` / `stereoVesaWaveform` | 좌/우안(`1`/`0`), 수직 스테레오(`1`), 블루라인(`1`), VESA 파형(`0`=타사 구형파, `1`=CrystalEyes, `2`=NVIDIA) | — |
| `horizontalSplit` / `horizontalOverlay` / `horizontalOverlayBounds*` | 좌우 분할 출력(`1`=VGA1/2 분할, `0`=미러), 수평 오버레이 여부 및 `Left`/`Right`/`Top`/`Bottom` 경계 | — |
| `pixelSyncTimeout` / `pixelSyncRasterLine` / `pixelSyncSingleLine` / `pixelSyncBlankLine` / `pixelMode` | 픽셀 동기화 타임아웃(`1`), 지정 라인, 단일 라인 인식(`1`), 블랙 마스킹(`1`), 좌상단 픽셀 DOUT 구동(`1`) | — |
| `scanningBacklight` / `backlightIntensity` / `lcd3D60Hz` / `videoClutTransparencyColorMode` | VIEWPixx 스캐닝 백라이트·밝기·3D 60Hz 극성 반전·CLUT 투명 오버레이 상태 | — |
| `propixxCeilingMount` / `propixxRearProjection` / `propixx3DCrosstalk*` / `propixxLampLed` / `propixxTScope*` / `propixxLedMask` | PROPixx 반전·3D 크로스토크(`LR`/`RL`)·LED 광원·T-Scope(`PrepAcknowledge`, `ScheduleFrame`)·LED 마스크 | — |

## 주의할 점

- 최신 DVI 신호와 `pixelSyncTimeout` 상태를 확인하려면 호출 직전에 `RegWrRd`를 실행합니다.
- 수평 해상도가 수직 해상도의 2배 이상이면 `horizontalSplit`이 자동으로 켜져 VGA OUT 1/2로 분할 출력됩니다(예제: `DatapixxStatusDemo`, `DatapixxDualDisplayInfo.m`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetVideoStatus](https://psychtoolbox.org/docs/Datapixx-GetVideoStatus) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetVideoMode')](Datapixx-SetVideoMode.md), [Datapixx('SetVideoHorizontalSplit')](Datapixx-SetVideoHorizontalSplit.md), [Datapixx('SetVideoVerticalStereo')](Datapixx-SetVideoVerticalStereo.md)</sub>
