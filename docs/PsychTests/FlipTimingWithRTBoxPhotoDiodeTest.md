# FlipTimingWithRTBoxPhotoDiodeTest — RTBox·포토다이오드로 Flip 타이밍 측정

- 원문: https://psychtoolbox.org/docs/FlipTimingWithRTBoxPhotoDiodeTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
FlipTimingWithRTBoxPhotoDiodeTest([configFile][, targetFolder][, usevulkan=0][, bpc=8][, useXR=0])
```

다양한 부하·조건·동작 모드에서 시각 자극 시작 시점의 타이밍 정확도와 타임스탬프 정밀도·견고성을 테스트해요. 실제 자극 시작 시점의 기준값(ground truth)을 줄 지원 외부 측정 장치가 필요해요. 현재 지원하는 조합은 이래요.

- 자체 포토다이오드가 있는 UCST RTBox (p)
- VPixx Inc.의 DataPixx·ViewPixx·ProPixx (d)
- UBW32/Bitwhacker + UCST VideoSwitcher (b)
- UCST Videoswitcher + UCST RtBox 또는 CRS Bits#로 에뮬레이션한 RtBox (v)
- TTL 트리거 타임스탬프를 내는 다른 장치 + UCST RtBox 또는 CRS Bits# (예: 포토다이오드로 쓰는 CRS-ColorCal2) (p)

외부 장비 없이도(n) 쓸 수 있는데, 이때는 자극 시작 시점 정확도만 테스트하고 타임스탬프는 간접적으로만 테스트해요. 원문은 이 문서가 아직 불완전하다고 적고 있어요.

- `configFile` — 벤치마크 설정 파일 이름이에요. 지정하지 않으면 Psychtoolbox/PsychTests/TestConfigurations/ 폴더의 fliptimingdefaultconfig.mat를 써요.
- `targetFolder` — 결과 파일을 둘 폴더예요. 지정하지 않으면 쓸 수 있는 적절한 위치, 그다음 대체 위치, 그다음 사용자 홈 디렉터리 순으로 골라요. 폴더를 지정하면 쓸 수 있을 때 그 폴더를 쓰고, 아니면 홈 디렉터리를 시도해요.
- `usevulkan` — 1이면 OpenGL 표시 백엔드 대신 Vulkan 표시 백엔드를 시도해요. 지원 하드웨어·운영체제 조합과 필요한 설정은 'help PsychVulkan'을 보라고 안내해요.
- `bpc` — 출력 프레임버퍼 색 정밀도를 요청해요. 현재 8(표준 8 bpc RGBA8), 10 bpc(RGB10A2), 16 bpc(RGBA16F 부동소수점)를 지원해요. 기본값은 8 bpc이며 모든 운영체제·그래픽 카드·디스플레이에서 지원이 보장되는 유일한 정밀도예요.
- `useXR` — 1이면 PsychVRHMD()를 통해 지원하는 VR/AR/MR/XR 디스플레이에서 타이밍 테스트를 시도해요. 까다롭고 성능이 낮을 수 있지만 불가능하지는 않다고 적혀 있어요.

설정 파일에는 구조체 변수 `conf`의 필수 변수가 들어가요. `conf.Stereo`(스테레오 모드), `conf.Priority`(실시간 우선순위), `conf.DWMEnabled`(1, 0, -1 = 켜짐, 꺼짐, 자동), `conf.SetForegroundWindow`(1, 0, -1 = 켜짐, 꺼짐, 자동), `conf.VBLTimestampingMode`(고정밀 타임스탬프 모드), `conf.CheckAsyncFlip`(0 = 동기 Flip 사용, 1 = 비동기 Flip 사용, 2 = 폴링을 곁들인 비동기 Flip, 3 = Waituntilasyncflipcertain을 곁들인 비동기 Flip)이에요. 시행 i별 파라미터로는 `conf.waitFramesSched(i)`(시작 전 기다릴 ifi 수), `conf.loadjitter(i)`(프레임 i에 적용할 최대 무작위 CPU 부하 지터), `conf.gpuLoad(i)`(프레임 i에 그릴 사각형 수, GPU 부하)가 있어요.
