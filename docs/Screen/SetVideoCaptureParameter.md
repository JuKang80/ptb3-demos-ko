# Screen('SetVideoCaptureParameter') — 비디오 캡처 장치 파라미터 조회·제어

> 📘 원문 번역본: [Screen('SetVideoCaptureParameter') — 원문 충실 번역](../../docs-full-ko/Screen/SetVideoCaptureParameter.md)

비디오 캡처 장치 `capturePtr`의 카메라·버스·동기화 파라미터를 조회하거나 변경하고 이전 값 `oldvalue`를 반환합니다.

## 자주 쓰는 예시

```matlab
Screen('SetVideoCaptureParameter', capturePtr, 'PrintParameters');            % 지원 파라미터 목록 출력
oldBrightness = Screen('SetVideoCaptureParameter', capturePtr, 'Brightness'); % 현재 밝기 조회
Screen('SetVideoCaptureParameter', capturePtr, 'Exposure', 120);              % 노출 수동 설정
Screen('SetVideoCaptureParameter', capturePtr, 'AutoExposure');               % 자동 노출 모드로 전환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `capturePtr` | 비디오 캡처 장치 핸들 (`SetNextCaptureBinSpec`, 동영상용 `DebayerMethod`/`OverrideBayerPattern` 지정 시 `-1`) | 생략 불가 |
| `parameterName` | 조회·설정할 파라미터 이름 (`'Auto'` 접두사를 붙이면 지원 장치에서 자동 제어 모드로 전환) | 생략 불가 |
| `value` | 새로 적용할 값 (지정 시 수동 제어 모드로 전환; `'WhiteBalance'`·`'WhiteShading'`은 복수 값 전달) | 현재 설정값만 조회 |

주요 `parameterName` 항목:
- 일반 카메라(18종): `'Brightness'`, `'Gain'`, `'Exposure'`, `'Shutter'`, `'Sharpness'`, `'Hue'`, `'Saturation'`, `'Gamma'`, `'Iris'`, `'Focus'`, `'Zoom'`, `'Pan'`, `'Tilt'`, `'OpticalFilter'`, `'CaptureSize'`, `'CaptureQuality'`, `'FrameRate'`, `'TriggerDelay'`
- 장치·GStreamer·녹화: `'PrintParameters'`, `'GetVendorname'`, `'GetModelname'`, `'GetROI'`, `'GetFramerate'`, `'GetBandwidthUsage'`(`0.0`~`1.0`), `'SetNextCaptureBinSpec=xxx'`(GStreamer 전용), `'SetNewMoviename=xxx'`, `'SetGStreamerProcessingPipeline=xxx'`
- 프레임 카운터: `'StopAtFramecount'`, `'GetCorruptFramecount'`(`libdc1394` 전용), `'GetCurrentFramecount'`, `'GetFutureMaxFramecount'`, `'GetFetchedFramecount'`
- 포맷·디베이어: `'PreferFormat7Modes'`(`0` 기본/`1`), `'DataConversionMode'`(`0` 자동, `1` 원시 무가공, `2` 원시→표준 후처리, `3` 카메라 필터링 무가공, `4` 결함 카메라 모노→원시 후처리), `'DebayerMethod'`(`0` 빠름 ~ `7` 고품질), `'OverrideBayerPattern'`(`0` RGGB, `1` GBRG, `2` GRBG, `3` BGGR)
- 다중 카메라 동기화·트리거(`libdc1394` Linux FireWire): `'SyncMode'`(`0` 자유 실행; 역할 `1` 마스터/`2` 슬레이브 + 전략 `4` Soft-Sync/`8` Bus-Sync/`16` Hw-Sync + 선택 `32` No lock-step), `'TriggerMode'`(`0`~`7`), `'TriggerPolarity'`(`0`/`1`), `'TriggerSource'`(`0`~`3`), `'GetTriggerSources'`
- 버스·I/O·보정·Basler·플러그인: `'PIO'`, `'1394BModeActive'`, `'ISOSpeed'`(`100`~`3200` MBit/s, 기본 `400`), `'GetCycleTimer'`, `'ResetBus'`, `'ResetCamera'`, `'Temperature'`, `'WhiteBalance'`, `'WhiteShading'`, `'BaslerChecksumEnable'`, `'BaslerFrameTimestampEnable'`, `'BaslerFrameCounterEnable'`, `'LoadMarkerTrackingPlugin='`(실험적), `'SendCommandToMarkerTrackingPlugin='`(실험적)

## 주의할 점

- 지원하는 파라미터와 범위는 카메라·OS마다 크게 다르며, 미지원 파라미터를 요청하면 조용히 무시되고 매우 큰 값(`DBL_MAX`)을 반환합니다.
- 다중 카메라 `'SyncMode'`에서는 모든 슬레이브를 먼저 시작한 뒤 마지막에 마스터를 시작하고, 정지할 때는 마스터를 먼저 멈춘 뒤 슬레이브를 정지해야 합니다. 슬레이브가 도달할 수 없는 `'StopAtFramecount'`를 지정하거나 소프트웨어 전원 재시작을 지원하지 않는 Basler 카메라에서 `'BaslerFrameCounterEnable'`을 켜면 Psychtoolbox가 완전히 멈춥니다(hard hang).
- `'SetNewMoviename=xxx'`는 캡처를 중지한 뒤 파일명을 바꾸고 재시작해야 하며, `'SetGStreamerProcessingPipeline=xxx'`는 멀티스레드 캡처(`recordingflags & 16`, `dropframes = 0`)에서 `GetCapturedImage` 반환 프레임에만 적용되고 녹화 파일에는 반영되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-SetVideoCaptureParameter](https://psychtoolbox.org/docs/Screen-SetVideoCaptureParameter) · 확인: 2026-12-24 · 관련: [OpenVideoCapture](OpenVideoCapture.md), [CloseVideoCapture](CloseVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [GetCapturedImage](GetCapturedImage.md)</sub>
