# RenderDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/RenderDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [RenderDemo — CIE xyY 색 패치 보정 렌더링 4단계 데모](../../docs/PsychDemos/RenderDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
RenderDemo
```

원하는 CIE `xyY` 좌표의 균일한 색상 패치(uniform color patch)를 생성하는 간단한 작업을 통해 캘리브레이션 인터페이스를 설명합니다.

계산은 현재 PTB 데모용 캘리브레이션 파일을 기준으로 수행됩니다.

이 데모는 순수 MATLAB 기반 방식에서 시작해 더 고급 방식으로 발전하면서 이를 구현하는 여러 가지 방법을 보여 줍니다. 마지막 데모에서는 이를 그래픽 하드웨어 가속으로 자동 수행하는 방법을 보여 줍니다.

### 데모 1 (Demo 1)

RGB 값은 감마 보정(gamma corrected)되어 있으며 `[0,1]` 범위에 놓입니다. 값에 `0` 또는 `1`이 포함되어 있다면 요청한 `xyY` 좌표가 색역(gamut)을 벗어났을 수 있습니다. MATLAB figure 창에 균일한 색상 패치가 표시됩니다. 이는 정밀하게 제어되는 표시 방식은 아니지만, 캘리브레이션 파일이 디스플레이를 합리적으로 설명한다면 패치 색상을 대략 파악하는 데 도움이 됩니다. 바로 이어서 캘리브레이션 측정 당시 사용한 것과 동일한 감마 테이블을 불러온 PTB 화면 창(onscreen window)에 같은 색상 패치를 표시합니다. 이렇게 하면 정확한 자극이 렌더링되어야 합니다.

### 데모 2 (Demo 2)

데모 1과 동일하지만 화면 창에 표시하면서 `SensorToSettings()` 루틴으로 비선형 디스플레이에 자극을 맞추는 대신, 그래픽 카드에 올바른 역감마 룩업 테이블(inverse gamma lookup tables)을 로드해 감마 보정을 수행함으로써 선형화된 디스플레이에 제시합니다.

마지막 두 데모인 데모 3과 데모 4는 최신 그래픽 카드가 필요하며, 모든 색 공간 변환과 캘리브레이션 표시를 그래픽 카드에서 자동으로 하드웨어 가속 처리합니다. NVidia GeForce-8000 이상, AMD Radeon X-1000 이상, 또는 Intel HD 그래픽 카드라면 이 데모들을 지원해야 합니다.

### 데모 3 (Demo 3)

자극이 XYZ 삼자극치 색 공간(tristimulus color space)으로 정의되며, `'cal'`의 캘리브레이션 데이터를 고려해 `Screen()`이 자동으로 RGB 출력 형식으로 변환합니다.

### 데모 4 (Demo 4)

자극이 `xyY` 색도(chromaticity) + 휘도(luminance) 형식으로 직접 정의되며, 모든 변환과 캘리브레이션이 `Screen()`에 의해 자동으로 수행됩니다.

### 변경 이력

- `4/26/97 dhb`: 최초 작성.
- `7/25/97 dhb`: 초기화 개선.
- `3/12/98 dgp`: `Ask` 사용.
- `3/14/02 dhb`: `OpenWindow`용으로 업데이트.
- `4/03/02 awi`: Windows 변경 사항 병합. Windows에서는 결과를 클립보드에 복사하지 않음.
- `4/13/02 awi`: `"SetColorSpace"`를 새 이름 `"SetSensorColorSpace"`로 변경. `"LinearToSettings"`를 새 이름 `"SensorToSettings"`로 변경.
- `12/21/02 dhb`: 이제 구식이 된 `OpenWindow`/`CloseWindow` 의존성 제거.
- `11/16/06 dhb`: PTB-3에서 동작하도록 수정 시작.
- `11/22/06 dhb`: `Ask()` 수정이 필요한 부분을 제외하고 수정 완료.
- `6/16/11 dhb`: PTB 표시 구간이 오래되어 동작하지 않아 제거함.
- `1/26/13 mk`: 표준 PTB 표시와 더불어 이미징 파이프라인 기반 방식 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/RenderDemo.m`
