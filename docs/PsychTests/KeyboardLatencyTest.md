# KeyboardLatencyTest — 음향 트리거 기반 입력 장치 지연 측정 테스트

> 📘 원문 번역본: [KeyboardLatencyTest — 원문 충실 번역](../../docs-full-ko/PsychTests/KeyboardLatencyTest.md)

`PsychPortAudio`로 마이크의 키 타격음을 고정밀 캡처해 기준 시각으로 삼고, 키보드·마우스·반응 버튼 박스·터치 장치의 입력 지연과 변동성을 측정하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
KeyboardLatencyTest;             % 기본 마이크·키보드(modality=0) 입력 지연 측정
KeyboardLatencyTest(0.02, 1);    % 트리거 임계값 0.02로 마우스(modality=1) 지연 측정
KeyboardLatencyTest(0.01, 3, 0); % USTC RTBox(modality=3) ClockRatio 보정 포함 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `triggerlevel` | 키 타격음 녹음 트리거로 인식할 마이크 진폭 임계값 | `0.01` |
| `modality` | 측정 장치 종류 (`0`: 키보드, `1`: 마우스, `2`: `KbTriggerWait` HID, `3`/`4`: USTC RTBox, `5`: Cedrus RB-x30, `6`: PST, `7`: CMU, `8`: Bitwhacker, `9`: fORP, `10`: 터치 장치) | `0` |
| `submode` | 모드별 세부 설정 (`2`: `KbName` 키코드/버튼 번호, `3`/`4`: `0`=ClockRatio 보정/`1`=보정 생략/`2`=사후 타임스탬프 생략, `6~9`: `1`=FTDI 최적화) | 모드별 기본값 (`modality=2` 키보드는 SPACE) |
| `portString` | 장치 인덱스(macOS/Linux 키보드, Linux 마우스, `modality=2` HID, `modality=10` 터치 장치) 또는 시리얼 포트 경로 | 자동 감지 / 기본 장치 |
| `audioDevice` | 소리 캡처에 사용할 사운드 카드 장치 인덱스 | 녹음 가능 장치 자동 선택 |

## 주의할 점

- `modality = 2`에서 키보드가 아닌 HID 장치를 테스트할 때는 `submode`에 실제 존재하는 키·버튼 번호를 반드시 지정해야 합니다. 존재하지 않는 번호를 지정하면 중단할 방법이 없어 MATLAB/Octave가 무한 대기 상태에 빠집니다.
- `modality = 4`는 이전 `modality = 3` 호출로 열린 RTBox 연결을 재사용해 재보정 없이 반복 측정합니다. `modality = 10`(터치)은 일부 OS에서 표시된 온스크린 창 안쪽을 터치해야 입력이 등록됩니다.
- 음향 트리거 특성상 마이크 품질과 오디오 하드웨어에 따른 측정 불확실성이 존재하지만, 키보드·마우스에 내재한 지연 수준을 실측 파악하는 데 유용합니다. 파일 위치는 `Psychtoolbox/PsychTests/KeyboardLatencyTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/KeyboardLatencyTest](https://psychtoolbox.org/docs/KeyboardLatencyTest) · 확인: 2026-12-25 · 관련: [PsychPortAudio](../PsychSound/PsychPortAudio.md), [KbTriggerWait](../PsychBasic/KbTriggerWait.md), [KbName](../PsychBasic/KbName.md), [PsychRTBox](../PsychHardware/PsychRTBox.md), [GetTouchDeviceIndices](../PsychHardware/GetTouchDeviceIndices.md), [HIDIntervalTest](HIDIntervalTest.md)</sub>
