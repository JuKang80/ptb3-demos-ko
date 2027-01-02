# FlipTimingWithRTBoxPhotoDiodeTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FlipTimingWithRTBoxPhotoDiodeTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FlipTimingWithRTBoxPhotoDiodeTest — RTBox·포토다이오드 기반 Flip 타이밍 검증](../../docs/PsychTests/FlipTimingWithRTBoxPhotoDiodeTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
FlipTimingWithRTBoxPhotoDiodeTest([configFile][, targetFolder][, usevulkan=0][, bpc=8][, useXR=0])
```

다양한 부하, 조건 및 동작 모드에서 시각 자극 제시 시점(onset) 타이밍 정확도와 시각 자극 제시 타임스탬핑의 정밀도·견고성을 테스트합니다. 이를 위해서는 실제 자극 제시 시점의 "기준 참값(ground truth)"을 제공할 수 있는 지원 외부 측정 장치 중 하나가 필요합니다. 현재 지원되는 장치는 다음과 같습니다:

- 자체 포토다이오드가 달린 UCST RTBox (`p`)
- VPixx Inc. DataPixx/ViewPixx/ProPixx (`d`)
- UBW32/Bitwhacker + UCST VideoSwitcher (`b`)
- UCST Videoswitcher + UCST RtBox 또는 CRS Bits# 에뮬레이션 RtBox (`v`)
- 기타 TTL 트리거 타임스탬프 방출 장치 + UCST RtBox 또는 CRS Bits#(예: 포토다이오드로 사용하는 CRS-ColorCal2) (`p`)

이 스크립트는 외부 장비 없이(`n`) 타임스탬핑에 대한 간접 테스트만으로 자극 제시 정확도만 테스트하는 데에도 사용할 수 있습니다.

이 문서는 현재 미완성 상태입니다. 행운을 빕니다!

- `'configFile'`: 벤치마크 설정 파일의 파일 이름입니다. 지정하지 않으면 합리적인 기본 테스트 설정을 위해 `Psychtoolbox/PsychTests/TestConfigurations/` 폴더의 `fliptimingdefaultconfig.mat` 파일이 사용됩니다.
- `'targetFolder'`: 결과 파일을 저장할 대상 폴더입니다. 지정하지 않으면 적절한 위치가 존재하고 쓰기 가능한 경우 해당 위치를 선택하며, 그렇지 않으면 대체 위치를 선택하고, 그것도 안 되면 사용자의 홈 디렉터리를 선택합니다. 폴더를 지정한 경우 쓰기 가능하면 그 폴더를 사용하고, 그렇지 않으면 사용자의 홈 디렉터리를 대상으로 시도합니다.
- `'usevulkan'`: `1`이면 OpenGL 디스플레이 백엔드 대신 Vulkan 디스플레이 백엔드 사용을 시도합니다. 지원되는 하드웨어 + 운영체제 조합 및 필요한 설정은 `'help PsychVulkan'`을 참고하십시오.
- `'bpc'`: 특정 출력 프레임버퍼 색상 정밀도를 요청합니다. 현재 표준 8 bpc RGBA8 프레임버퍼용 `8`, RGB10A2용 `10` bpc, RGBA16F 부동소수점 프레임버퍼용 `16` bpc가 지원됩니다. 기본값은 `8` bpc이며, 모든 운영체제·그래픽 카드·디스플레이에서 지원이 보장되는 유일한 정밀도입니다.
- `'useXR'`: `1`이면 `PsychVRHMD()`를 통해 지원되는 VR/AR/MR/XR 디스플레이에서 타이밍 테스트를 시도합니다. 까다롭고 성능이 낮을 수 있지만 불가능하지는 않습니다.

### 설정 파일의 필수 변수(구조체 변수 `'conf'`의 필드)

- `conf.Stereo` = 사용할 스테레오 모드.
- `conf.Priority` = 사용할 실시간 우선순위(Realtime priority).
- `conf.DWMEnabled` = `1`, `0`, `-1` = 켜기(On), 끄기(Off), 자동(Auto)
- `conf.SetForegroundWindow` = `1`, `0`, `-1` = 켜기(On), 끄기(Off), 자동(Auto)
- `conf.VBLTimestampingMode` = 고정밀 타임스탬핑 모드.
- `conf.CheckAsyncFlip` = `0, 1, 2`: `0` = 끄기(동기 flip 사용), `1` = 비동기 flip 사용, `2` = 폴링 방식 비동기 flip 사용, `3` = `Waituntilasyncflipcertain`을 사용하는 비동기 flip.

### 시행 `i`에 대한 시행별 매개변수 (Per trial parameters for trial i):

- `conf.waitFramesSched(i)` = 시행 `i`에서 자극 제시 전 대기할 `ifi` 횟수.
- `conf.loadjitter(i)` = 프레임 `i`에 적용할 최대 무작위 CPU 부하 지터(load jitter).
- `conf.gpuLoad(i)` = 프레임 `i`에서 그릴 사각형 수(GPU 부하).

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/FlipTimingWithRTBoxPhotoDiodeTest.m`
