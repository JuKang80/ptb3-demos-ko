# VRRTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VRRTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VRRTest — 가변 주사율(VRR) 자극 타이밍 정확도 테스트](../../docs/PsychTests/VRRTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
VRRTest([test='sine'][, n=2000][, maxFlipDelta=0.2][, hwmeasurement=0][, testImage][, saveplots=0][, screenNumber=max][, usevulkan=0][, jitterFrac=0])
```

가변 타이밍을 사용하는 VRR 자극("FreeSync", "DisplayPort Adaptive Sync", "HDMI VRR", 또는 "G-Sync")의 정확도를 테스트합니다.

적합한 시스템에서 VRR 동작을 점검합니다. 설정 방법, 일반 정보 및 주의 사항은 `"help VRRSupport"`를 참조하십시오.

연속된 `Flip` 사이에 다양한 `'delay'`를 적용한 OpenGL 버퍼 스왑 / `Flip`을 제출하고, 하드웨어가 요청된 타이밍을 얼마나 잘 따르는지 측정하여 플롯합니다.

### 사용법

모든 매개변수는 선택 사항입니다.

#### `'test'` 매개변수는 테스트 패턴을 선택합니다:
- `'sine'`: 부드럽게 변하는 사인파. 저프레임률 보정(LFC, low framerate compensation)을 테스트하기 위해 VRR 범위를 벗어납니다. 매개변수를 생략하면 `'sine'`이 기본 패턴입니다.
- `'random'`: VRR 범위 내에서 `Flip`마다 무작위 변경.
- `'maxrandom'`: VRR 범위 밖까지 확장하여 `Flip`마다 무작위 변경.
- `'upsweep'`: 지속 시간을 선형적으로 증가.
- `'downsweep'`: 지속 시간을 선형적으로 감소.
- `'upstep'`: 60회 `Flip`마다 지속 시간을 단계적으로 증가.
- `'downstep'`: 60회 `Flip`마다 지속 시간을 단계적으로 감소.
- `'const'`: 일정한 프레임 지속 시간으로 실행.

- `'n'`: 실행할 `Flip` / 시행 수입니다. 기본값은 `2000`입니다.
- `'maxFlipDelta'`: 최대 프레임 지속 시간(초)입니다. 기본값은 `0.2`초(= 200 ms)입니다.

#### `'hwmeasurement'` 타이밍 실측 기준값(ground-truth)을 얻기 위해 외부 측정 하드웨어를 사용합니다:
- `0`: 꺼짐(기본값). 서로 다른 자극 타이밍 조건에서 VRR 디스플레이가 얼마나 깜빡이는지 확인할 수 있도록 정적 `'testImage'`를 표시합니다.
- `1`: VPixx DataPixx 또는 유사한 VPixx 장치.
- `2`: VideoSwitcher + RTBox TTL 펄스 입력 포트. RTBox뿐 아니라 CRS Bits#의 에뮬레이션 RTBox에서도 동작하며, VideoSwitcher에서 TTL 펄스 입력을 받습니다. 이를 선택하면 측정 세션 시작과 종료 시 VideoSwitcher 활성화/비활성화 시퀀스를 실행합니다.
- `3`: 트리거 출력에서 트리거 입력 BNC 포트로 루프백 케이블을 연결한 CRS Bits#. 주의: 자극 시작 시점 신호/트리거에 T-Lock을 사용하므로 다소 결함이 있는 설계입니다. 저프레임률 보정이 작동하지 않는 동안에는 동작하지만, 그렇지 않으면 CRS 하드웨어의 기준 타임스탬프가 완전히 쓸모없는 잘못된 값이 됩니다.
- `4`: `2`와 유사(RTBox 펄스 입력)하지만, VideoSwitcher 대신 RTBox / Bits# BNC 트리거 입력으로 TTL 펄스를 보내는 ColorCal2 또는 포토다이오드와 함께 사용합니다.
- `5`: `PsychPhotodiode()`를 통해 지원되는 포토다이오드로 측정합니다.
- `6`: 외부 포토다이오드를 구동하기 위한 광 플래시 패턴만 생성하고 자체 기록은 하지 않습니다.

- `'testImage'`: 이미지 파일 이름 또는 색상 값이 담긴 `m × n` 혹은 `m × n × 3` 수치 행렬입니다. `hwmeasurement == 0` 모드에서 이미지 파일에서 읽거나 전달된 이미지 행렬이 전체 창을 덮도록 표시됩니다. 매개변수를 생략하면 Psychtoolbox 기본 데모 이미지 중 하나가 표시됩니다. 이 정적 이미지 표시의 목적은 다양한 VRR 자극 타이밍 조건에서 디스플레이 장치가 얼마나 깜빡이는지 테스트하는 것입니다.
- `'saveplots'`: 결과 플롯을 파일 시스템에 저장할지 여부입니다. 기본값은 `0`(아니오), `1`은 예입니다.
- `'screenNumber'`: 테스트할 화면 번호입니다. 기본값은 최대 X-Screen입니다.
- `'usevulkan'`: `1`로 설정하면 OpenGL 백엔드 대신 Vulkan 디스플레이 백엔드를 사용합니다. 기본값은 `0`(표준 OpenGL 백엔드 사용)입니다.
- `'jitterFrac'`: `Flip` 제출 전 지연에 도입할 무작위 타이밍 노이즈의 양입니다. `0`~`1` 범위가 의미 있으며 기본값은 `0`입니다.

`ESC` 키를 누르면 테스트를 조기에 중단할 수 있습니다.

메인 플롯 그림에는 연속 `Flip` 간의 실제 측정 지연(파란색)이 요청된 최적 지속 시간(빨간색)과 함께 표시됩니다. 그래프 하단에는 차이(초록색)와 중앙값 오차(빨간색)도 표시됩니다. 마지막으로 중앙값/평균 오차와 표준 편차가 콘솔에 출력됩니다. 플롯은 현재 작업 디렉터리에 PDF 파일로도 저장됩니다.

### Linux 5.2 대상 패치셋 예비 테스트 결과

Linux 5.3 커널에서의 테스트 결과, 테스트된 AMD DCE-8(Sea Islands), DCE-11(Polaris), DCN-1(Raven) GPU에서 모니터의 VRR 범위 내 동작이 양호했습니다. 또한 DCN-1에서는 저프레임률 보정(LFC)을 사용하여 최소 VRR 주사율 미만의 `Flip` 속도에서도 상당히 좋은 동작을 보였습니다. DCE-8 및 DCE-11 GPU에서는 LFC 성능이 엇갈렸습니다. `'upsweep'`, `'upstep'` 및 일부 `'const'` 지속 시간에서는 상당히 합리적이거나 DCN-1만큼 양호했지만, `'downsweep'`, `'downstep'` 및 일부 `'const'` 지속 시간에서는 LFC가 잘 동작하지 않아 실제 프레임 지속 시간이 요청된 값에서 수십 밀리초씩 벗어나는 경우가 잦았습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/VRRTest.m`
