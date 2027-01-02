# Datapixx('GetVideoStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetVideoStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetVideoStatus') — 비디오 입력·출력 상태 조회](../../docs/PsychHardware/Datapixx-GetVideoStatus.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
status = Datapixx('GetVideoStatus');
```

다음과 같은 비디오 상태 정보를 담은 구조체(`struct`)를 반환합니다.

- `horizontalResolution`: 하나의 수평 스캔 라인(horizontal scan line)에 있는 가시 픽셀 수입니다.
- `verticalResolution`: 하나의 수직 프레임(vertical frame)에 있는 가시 라인 수입니다.
- `horizontalTotal`: 수평 블랭킹 구간(horizontal blanking interval)을 포함하여 하나의 수평 스캔 라인에 해당하는 비디오 도트 타임(video dot time) 수입니다.
- `verticalTotal`: 수직 블랭킹 구간(vertical blanking interval)을 포함하여 하나의 수직 프레임에 해당하는 비디오 라인 수입니다.
- `verticalFrequency`: 수직 프레임 레이트(Hz 단위)입니다.
- `horizontalFrequency`: 수평 라인 레이트(Hz 단위)입니다.
- `dotFrequency`: 픽셀 도트 레이트(Hz 단위)입니다.
- `mode`: `SetVideoMode`로 설정된 비디오 처리 모드입니다.
- `greyscaleMode`: `SetVideoGreyscaleMode`로 설정된 비디오 그레이스케일(greyscale) 모드입니다.
- `receivingVideo`: Datapixx가 현재 DVI 링크를 통해 비디오 데이터를 수신 중이면 `1`입니다. 비디오 입력 케이블이 분리되거나 그래픽 보드가 절전 모드에 들어가면 `receivingVideo`는 `0`이 됩니다.
- `receivingDualLinkVideo`: 현재 듀얼 링크(dual-link) DVI 비디오를 수신 중이면 `1`, 싱글 링크(single-link) 비디오이면 `0`입니다.
- `stereoEye`: Datapixx가 좌안(left-eye) 데이터를 표시하고 있으면 `1`, 우안(right-eye) 데이터를 표시하고 있으면 `0`입니다.
- `verticalStereo`: Datapixx가 주사율(refresh rate)을 두 배로 높여 연속된 비디오 프레임에 영상의 상단 절반과 하단 절반을 번갈아 표시하고, 스테레오 고글용 mini-DIN-3 VESA 스테레오 커넥터를 구동하고 있으면 `1`입니다.
- `stereoBlueline`: Datapixx가 각 비디오 프레임 하단의 블루라인(blueline) 코드를 기반으로 mini-DIN-3 VESA 스테레오 커넥터를 구동하고 있으면 `1`입니다.
- `stereoVesaWaveform`: 다음 값 중 하나를 가질 수 있습니다.
  - `0`: VESA 포트가 서드파티 이미터용 직선 L/R 구형파(squarewave)를 구동합니다.
  - `1`: VESA 포트가 `CrystalEyes` 3D 고글용 3DPixx IR 이미터를 구동합니다.
  - `2`: VESA 포트가 NVIDIA 3D 고글용 3DPixx IR 이미터를 구동합니다.
- `horizontalSplit`: Datapixx가 영상의 왼쪽 절반을 VGA OUT 1에, 오른쪽 절반을 VGA OUT 2에 표시하고 있으면 `1`입니다. 수평 해상도가 수직 해상도의 두 배 이상이면 Datapixx가 자동으로 이 모드로 동작합니다. `horizontalSplit`이 `0`이면 Datapixx는 미러(mirror) 모드로 동작하여 두 VGA 출력에 동일한 영상을 표시합니다. 자세한 내용은 `DatapixxDualDisplayInfo.m`을 참고하십시오.
- `horizontalOverlay`: Datapixx가 비디오 영상의 왼쪽/오른쪽 절반을 겹쳐 합성한 오버레이(overlay composite)를 표시하고 있으면 `1`입니다.
- `horizontalOverlayBoundsLeft/Right/Top/Bottom`: 오버레이의 경계 범위를 나타냅니다.
- `pixelSyncTimeout`: 마지막 `RegWrPixelSync` 또는 `RegWrRdPixelSync` 호출이 타임아웃(timed out)되었으면 `1`입니다.
- `overClocked`: Datapixx가 너무 높은 클럭 주파수로 비디오를 수신하고 있으면 `1`입니다.
- `pixelSyncRasterLine`: 픽셀 동기화(pixel sync)가 예상되는 래스터 라인입니다.
- `pixelSyncSingleLine`: 픽셀 동기화가 단일 라인에서만 인식되면 `1`입니다.
- `pixelSyncBlankLine`: 픽셀 동기화 래스터 라인이 검은색으로 표시되면 `1`입니다.
- `scanningBacklight`: `VIEWPixx` 스캐닝 백라이트(scanning backlight)가 활성화되어 있으면 `1`입니다.
- `backlightIntensity`: `VIEWPixx` LED 백라이트 밝기(intensity)입니다.
- `lcd3D60Hz`: `VIEWPixx`/3D 픽셀 극성 반전(pixel polarity inversion)이 활성화되어 있으면 `1`입니다.
- `videoClutTransparencyColorMode`: `VIEWPixx`/`PROPixx` CLUT 오버레이에서 투명도(transparency)가 활성화되어 있으면 `1`입니다.
- `pixelMode`: 디지털 출력이 좌측 상단 픽셀의 값에 의해 구동되고 있으면 `1`입니다.
- `propixxCeilingMount`: `PROPixx`가 영상을 수평 및 수직으로 반전(flip)하고 있으면 `1`입니다.
- `propixxRearProjection`: `PROPixx`가 영상을 수평으로 반전(flip)하고 있으면 `1`입니다.
- `propixx3DCrosstalk`: `PROPixx` 3D 좌안 <-> 우안 크로스토크 제거 계수(crosstalk elimination factor)입니다.
- `propixx3DCrosstalkLR`: `PROPixx` 좌안 -> 우안 3D 크로스토크 제거 계수입니다.
- `propixx3DCrosstalkRL`: `PROPixx` 좌안 <- 우안 3D 크로스토크 제거 계수입니다.
- `propixxLampLed`: `PROPixx` LED 광원이 켜져 있으면 `1`입니다.
- `propixxTScopePrepAcknowledge`: `PROPixx` T-Scope가 커버 페이지(cover page) 로드를 완료했으면 `1`입니다.
- `propixxTScopeScheduleFrame`: `PROPixx` T-Scope 자극 프레임 수를 셉니다.
- `propixxLedMask`: `LEDs`에 적용된 현재 마스크입니다.

예시는 `DatapixxStatusDemo`를 참고하십시오.

### 관련 항목 (See also)

`SetVideoMode`, `SetVideoHorizontalSplit`, `SetVideoVerticalStereo`
