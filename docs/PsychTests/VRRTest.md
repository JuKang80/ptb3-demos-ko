# VRRTest — 가변 주사율(VRR) 자극 타이밍 정확도 테스트

- 원문: https://psychtoolbox.org/docs/VRRTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (예비 결과 수치는 핵심만)

```matlab
VRRTest([test='sine'][, n=2000][, maxFlipDelta=0.2][, hwmeasurement=0][, testImage][, saveplots=0][, screenNumber=max][, usevulkan=0][, jitterFrac=0])
```

가변 타이밍 VRR 자극의 정확도를 테스트해요. "FreeSync", "DisplayPort Adaptive Sync", "HDMI VRR", "G-Sync"이라고도 불러요. 적합한 시스템에서 VRR을 구동하며, 설정 안내와 일반 정보·주의점은 "help VRRSupport"를 보라고 해요. 연속 Flip 사이 'delay'가 달라지는 OpenGL 버퍼 스왑/Flip을 제출하고, 하드웨어가 요청 타이밍을 얼마나 잘 따르는지 측정해 그려요. 모든 파라미터는 선택 사항이에요.

## test 패턴

- 'sine' — 부드럽게 바뀌는 사인파예요. 저프레임률 보상(lfc)을 테스트하려고 VRR 범위를 넘어서요. 파라미터를 생략하면 기본 패턴이에요.
- 'random' — VRR 범위 안에서 Flip마다 무작위예요.
- 'maxrandom' — VRR 범위 밖까지 확장해 Flip마다 무작위예요.
- 'upsweep' — 길이가 선형으로 늘어나요.
- 'downsweep' — 길이가 선형으로 줄어들어요.
- 'upstep' — 60 Flip마다 단계적으로 길어져요.
- 'downstep' — 60 Flip마다 단계적으로 짧아져요.
- 'const' — 일정한 프레임 길이로 돌려요.

- `n` — 실행할 Flip/시행 수예요. 기본값 2000이에요.
- `maxFlipDelta` — 최대 프레임 길이(초)예요. 기본값 0.2초, 즉 200밀리초예요.

## hwmeasurement (외부 측정 하드웨어로 타이밍 기준값 측정)

- 0 — 끔(기본값)이에요. 정적 `testImage`를 표시해 서로 다른 자극 타이밍 체제에서 VRR 디스플레이가 얼마나 깜빡이는지 확인할 수 있게 해요.
- 1 — VPixx DataPixx나 비슷한 VPixx 장치예요.
- 2 — VideoSwitcher + RTBox TTL 펄스 입력 포트예요. RTBox뿐 아니라 CRS Bits#의 에뮬레이션 RTBox로도 동작하고, VideoSwitcher에서 TTL 펄스 입력을 받아요. 고르면 측정 세션 시작과 끝에 VideoSwitcher 켜기/끄기 순서를 실행해요.
- 3 — 트리거 출력에서 트리거 입력 BNC 포트로 루프백 케이블을 연결한 CRS Bits#예요. 주의: 신호/트리거에 T-Lock을 써서 설계가 꽤 부족해요. 저프레임률 보상이 걸리지 않는 한 동작하지만, 걸리면 CRS 하드웨어의 기준 타임스탬프가 완전히 쓸모없는 쓰레기가 돼요.
- 4 — 2와 같지만(RtBox 펄스 입력) VideoSwitcher 대신 RtBox/Bits# BNC 트리거 입력으로 TTL 펄스를 보내는 ColorCal2나 포토다이오드용이에요.
- 5 — PsychPhotodiode()를 통한 지원 포토다이오드로 측정해요.
- 6 — 외부 포토다이오드를 구동할 빛 번쩍임 패턴을 만들어요. 직접 기록하지는 않아요.

- `testImage` — 이미지 파일 이름이거나 색 값이 든 숫자 m x n 또는 m x n x 3 행렬이에요. 파일에서 읽은 이미지나 주어진 행렬이 hwmeasurement == 0 모드에서 창 전체를 덮어 표시돼요. 생략하면 Psychtoolbox 기본 데모 이미지 중 하나가 표시돼요. 이 정적 이미지 표시의 목적은 서로 다른 VRR 자극 타이밍에서 디스플레이 장치가 얼마나 깜빡이는지 테스트하는 거예요.
- `saveplots` — 결과 그림을 파일시스템에 저장할지예요. 기본값 0은 '아니오', 1은 '예'예요.
- `screenNumber` — 테스트할 화면 번호예요. 기본값은 최대 X-Screen이에요.
- `usevulkan` — 1로 설정하면 OpenGL 백엔드 대신 Vulkan 디스플레이 백엔드를 써요. 기본값 0은 표준 OpenGL 백엔드예요.
- `jitterFrac` — Flip 제출 전 delay에 넣을 무작위 타이밍 노이즈 양이에요. 0~1이 의미 있고 기본값은 0이에요.

ESC 키를 눌러 테스트를 일찍 중단할 수 있어요. 메인 그림은 연속 Flip 사이 실제 측정 delay(파랑)를 요청한 최적 길이(빨강)와 비교해 그리고, 아래쪽에 차이(초록)와 중앙값 오차(빨강)도 보여 줘요. 중앙값/평균 오차와 표준편차는 마지막에 콘솔에 출력돼요. 그림은 현재 작업 디렉터리에 PDF 파일로도 저장돼요.

## 예비 결과 (Linux 5.2 대상 패치셋)

Linux 5.3 커널 테스트에서 테스트한 AMD DCE-8(Sea Islands), DCE-11(Polaris), DCN-1(Raven) GPU가 모니터 VRR 범위 안에서 좋은 동작을 보였어요. 저프레임률 보상을 쓰는 DCN-1은 최소 VRR 속도 아래 Flip 속도에서도 꽤 좋았어요. lfc 성능은 DCE-8·DCE-11 GPU에서 엇갈렸어요. 'upsweep', 'upstep', 일부 'const' 길이에서는 꽤 합리적이거나 DCN-1만큼 좋았지만, 'downsweep', 'downstep', 일부 'const' 길이에서는 lfc가 잘 동작하지 않아 실제 프레임 길이가 요청값에서 수십 밀리초씩 벗어나는 일이 잦았어요.

원본 파일은 `Psychtoolbox/PsychTests/VRRTest.m`이에요.

[역주] 원문은 행렬을 "matric", 정적 이미지 표시를 "This display a static"으로 적어요. matrix와 This displays의 표기예요.
