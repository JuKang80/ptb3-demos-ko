# VRRFixedRateSwitchingTest — VRR 기반 빠른 고정 주사율 전환 정확도 테스트

- 원문: https://psychtoolbox.org/docs/VRRFixedRateSwitchingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
VRRFixedRateSwitchingTest([test='upstep'][, n=2000][, hwmeasurement=0][, testImage][, saveplots=0][, screenNumber=max])
```

빠른 주사율(refresh rate) 전환을 VRR 기능("FreeSync", "G-Sync", "DisplayPort Adaptive Sync")으로 돕는 고정 주사율(FRR) 자극의 정확도를 테스트해요.

FRR 전환은 비디오 주사율을 세밀하게 제어하고 싶은 패러다임에 유용해요. 예를 들어 특정 프레임률로 영화를 재생하거나 애니메이션을 보여 주며 매우 안정적인 타이밍을 원하지만, 프레임률 전환은 가끔만 필요한 경우예요. FRR 전환은 빨라서 비디오 주사 사이클 한 번, 많아도 두 번이면 돼요. 다만 그 1~2 사이클 동안 디스플레이가 비거나 깜빡일 수 있어요. 깜빡임을 피하려면 연속 시행 사이에서 FRR 전환을 하는 편이 좋아요. 일반 VRR 모드도 똑같이 세밀한 타이밍 제어와 프레임 단위 길이의 완벽히 매끄러운 변경을 허용하지만, 현재 구현은 타이밍 안정성 면에서 조금 더 시끄러울 수 있어요.

적합한 시스템에서 빠른 FRR 전환을 구동해요. 현재는 Linux X11에서 DisplayPort로 연결한 VRR 디스플레이 모니터를 쓰는 AMD 그래픽 카드만 지원하고, 다른 그래픽 카드·HDMI 연결 디스플레이·그 밖의 디스플레이는 지원하지 않아요. PsychLinuxConfiguration()을 실행해 deep color 설정 파일이 설치·갱신되게 하고, 많은 Linux 커널에서는 한 번 재부팅해야 할 수 있어요.

연속 Flip 사이 'delay'가 달라지는 OpenGL 버퍼 스왑/Flip을 제출하고, 하드웨어가 요청 타이밍을 얼마나 잘 따르는지 측정해 그려요. 적절할 때 디스플레이의 고정 주사율을 빠른 전환으로 바꿔 요청 delay에 최대한 가깝거나 동일한 프레임 간격을 얻어요. 이는 디스플레이 VRR 범위 안에서 특히 잘 동작하는데, 보통 48Hz부터 디스플레이 최대 주사율까지예요. 모든 파라미터는 선택 사항이에요.

## test 패턴

- 'upstep' — 60 Flip마다 단계적으로 길어져요.
- 'downstep' — 60 Flip마다 단계적으로 짧아져요.
- 'const' — 일정한 프레임 길이로 돌려요.

- `n` — 실행할 Flip/시행 수예요. 기본값 2000이에요.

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

ESC 키를 눌러 테스트를 일찍 중단할 수 있어요. 메인 그림은 연속 Flip 사이 실제 측정 delay(파랑)를 요청한 최적 길이(빨강)와 비교해 그리고, 아래쪽에 차이(초록)와 중앙값 오차(빨강)도 보여 줘요. 중앙값/평균 오차와 표준편차는 마지막에 콘솔에 출력돼요. 그림은 현재 작업 디렉터리에 PDF 파일로도 저장돼요.

원본 파일은 `Psychtoolbox/PsychTests/VRRFixedRateSwitchingTest.m`이에요.

[역주] 원문은 "occassionally", 행렬을 "matric", 정적 이미지 표시를 "This display a static"으로 적어요. occasionally, matrix, This displays의 표기예요.
