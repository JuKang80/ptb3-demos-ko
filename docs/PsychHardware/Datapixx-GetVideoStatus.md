# Datapixx('GetVideoStatus') — 비디오 상태 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-GetVideoStatus
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 필드 설명 전부)

`status = Datapixx('GetVideoStatus');`

다음 비디오 상태 정보를 담은 구조체를 반환해요.

- `horizontalResolution`: 수평 주사선 하나의 보이는 픽셀 수예요.
- `verticalResolution`: 수직 프레임 하나의 보이는 라인 수예요.
- `horizontalTotal`: 수평 블랭킹 구간을 포함한 수평 주사선 하나의 비디오 도트 시간 수예요.
- `verticalTotal`: 수직 블랭킹 구간을 포함한 수직 프레임 하나의 비디오 라인 수예요.
- `verticalFrequency`: Hz 단위 수직 프레임률이에요.
- `horizontalFrequency`: Hz 단위 수평 라인률이에요.
- `dotFrequency`: Hz 단위 픽셀 도트률이에요.
- `mode`: `SetVideoMode`로 설정한 비디오 처리 모드예요.
- `greyscaleMode`: `SetVideoGreyscaleMode`로 설정한 비디오 회색조 모드예요.
- `receivingVideo`: Datapixx가 지금 DVI 링크로 비디오 데이터를 받고 있으면 1이에요. 비디오 입력 케이블이 뽑히거나 그래픽 보드가 절전 모드에 들어가면 0이 돼요.
- `receivingDualLinkVideo`: 지금 듀얼링크 DVI 비디오를 받고 있으면 1, 싱글링크 비디오면 0이에요.
- `stereoEye`: Datapixx가 왼쪽 눈 데이터를 보이면 1, 오른쪽 눈 데이터를 보이면 0이에요.
- `verticalStereo`: Datapixx가 주사율(refresh rate)을 두 배로 해 이미지 위쪽·아래쪽 절반을 연속 비디오 프레임에 보이고 스테레오 고글용 mini-DIN-3 VESA 스테레오 커넥터를 구동하면 1이에요.
- `stereoBlueline`: Datapixx가 각 비디오 프레임 아래쪽 블루라인 코드를 바탕으로 mini-DIN-3 VESA 스테레오 커넥터를 구동하면 1이에요.
- `stereoVesaWaveform`: 0이면 VESA 포트가 타사 에미터용 곧은 L/R 구형파를 구동해요. 1이면 CrystalEyes 3D 고글용 3DPixx IR 에미터를, 2이면 NVIDIA 3D 고글용 3DPixx IR 에미터를 구동해요.
- `horizontalSplit`: Datapixx가 이미지 왼쪽 절반을 VGA OUT 1에, 오른쪽 절반을 VGA OUT 2에 보이면 1이에요. 수평 해상도가 수직 해상도의 최소 두 배면 Datapixx가 자동으로 이렇게 해요. 0이면 미러 모드라 두 VGA 출력에 같은 이미지를 보여요. 자세한 내용은 `DatapixxDualDisplayInfo.m`을 보라고 안내해요.
- `horizontalOverlay`: Datapixx가 비디오 이미지 왼쪽·오른쪽 절반의 오버레이 합성을 보이면 1이에요.
- `horizontalOverlayBoundsLeft/Right/Top/Bottom`: 오버레이 범위를 보여줘요.
- `pixelSyncTimeout`: 마지막 `RegWrPixelSync`나 `RegWrRdPixelSync` 호출이 시간 초과됐으면 1이에요.
- `overClocked`: Datapixx가 너무 높은 클록 주파수로 비디오를 받고 있으면 1이에요.
- `pixelSyncRasterLine`: 픽셀 동기화가 예상되는 래스터 라인이에요.
- `pixelSyncSingleLine`: 픽셀 동기화가 한 라인에서만 인식되면 1이에요.
- `pixelSyncBlankLine`: 픽셀 동기화 래스터 라인이 검게 표시되면 1이에요.
- `scanningBacklight`: VIEWPixx 스캐닝 백라이트가 켜져 있으면 1이에요.
- `backlightIntensity`: VIEWPixx LED 백라이트 강도예요.
- `lcd3D60Hz`: VIEWPixx/3D 픽셀 극성 반전이 켜져 있으면 1이에요.
- `videoClutTransparencyColorMode`: VIEWPixx/PROPixx CLUT 오버레이에 투명도가 켜져 있었으면 1이에요.
- `pixelMode`: 디지털 출력이 맨 위 왼쪽 픽셀 값으로 구동되고 있으면 1이에요. 원문은 "being driving"이라고 적어요.
[역주] "being driven"의 오타로 보여요.
- `propixxCeilingMount`: PROPixx가 이미지를 가로·세로로 뒤집고 있으면 1이에요.
- `propixxRearProjection`: PROPixx가 이미지를 가로로 뒤집고 있으면 1이에요.
- `propixx3DCrosstalk`: PROPixx 3D 왼쪽↔오른쪽 눈 크로스토크 제거 계수예요.
- `propixx3DCrosstalkLR`: PROPixx 왼쪽→오른쪽 눈 3D 크로스토크 제거 계수예요.
- `propixx3DCrosstalkRL`: PROPixx 왼쪽←오른쪽 눈 3D 크로스토크 제거 계수예요.
- `propixxLampLed`: PROPixx LED 광원이 켜져 있으면 1이에요.
- `propixxTScopePrepAcknowledge`: PROPixx T-Scope가 커버 페이지 로딩을 마쳤으면 1이에요.
- `propixxTScopeScheduleFrame`: PROPixx T-Scope 자극 프레임을 세요.
- `propixxLedMask`: LED의 현재 마스크예요.

`DatapixxStatusDemo` 예시를 보라고 안내해요.

같이 보기: `SetVideoMode`, `SetVideoHorizontalSplit`, `SetVideoVerticalStereo`
