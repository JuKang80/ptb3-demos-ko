# HighPrecisionLuminanceOutputDriversImagingPipelineTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/HighPrecisionLuminanceOutputDriversImagingPipelineTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [HighPrecisionLuminanceOutputDriversImagingPipelineTest — 고정밀 휘도 출력 드라이버 검증 테스트](../../docs/PsychTests/HighPrecisionLuminanceOutputDriversImagingPipelineTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
HighPrecisionLuminanceOutputDriversImagingPipelineTest(whichDriver, [whichScreen][,plotdiffs=0][, forcesuccess=0])
```

이미징 파이프라인과 함께 사용되는 다양한 고정밀 휘도 출력 장치 드라이버(이른바 "출력 포매터(output formatters)")의 정상 동작을 테스트합니다.

이 테스트 스크립트는 그래픽 카드, 그래픽 드라이버, Psychtoolbox를 업그레이드하거나 시스템 구성 및 디스플레이 설정에 중대한 변경이 있을 때마다 한 번 실행해야 합니다.

이 테스트는 Psychtoolbox 이미지 처리 파이프라인이 고동적범위(HDR)/고비트 정밀도 휘도 이미지를 지원하는 고정밀 휘도 출력 장치(예: 다양한 Pelli, Zhang, Watson 방식 비디오 감쇠기, Xiangru Li 등의 VideoSwitcher, Pseudo-Gray 출력 포매터 등)를 구동하기에 적합한 출력 형식으로 정확하게 변환할 수 있는지 검증합니다.

이를 위해 테스트 자극을 생성하고, "검증된 정상 동작(known good)" MATLAB 기준 구현의 출력 드라이버로 적절히 포맷된 이미지를 변환한 다음, 이미징 파이프라인을 사용해 다시 변환합니다. 그런 뒤 두 변환 결과를 읽어 들여 비교함으로써 이미징 파이프라인이 MATLAB 루틴과 완전히 동일한 결과를 생성하는지 검증합니다.

결과가 동일하면 이 테스트가 성공적으로 실행되었음을 확인하는 정보 파일을 파일 시스템에 기록하고, 그렇지 않으면 불일치 내용에 대한 설명과 함께 실패합니다. 실패할 경우 이미징 파이프라인을 통한 고속 자극 변환은 동작하지 않습니다.

필수 매개변수 `'whichDriver'`는 테스트할 출력 드라이버의 유형을 정의합니다. 다음 중 하나일 수 있습니다.

- `'GenericLUT'`: 최고 속도는 아니지만 임의의 장치를 처리할 수 있는 범용 룩업 테이블(LUT) 기반 드라이버를 테스트합니다. `'whichDriver'`는 다음 필드를 가진 구조체여야 합니다.
  ```matlab
  whichDriver.name = 'GenericLUT'
  ```

  ### 범용 LUT 테스트를 위한 두 가지 지정 방법 중 하나:

  ```matlab
  whichDriver.bpc = % 테스트할 LUT의 비트 심도 (1~16 사이)
  whichDriver.nslots = % 슬롯 단위의 LUT 크기 (2~65536 사이)
  ```

  또는 직접 생성한 기존 LUT로 테스트할 수 있습니다.
  - `whichDriver.lut`: LUT를 인코딩하는 3행 × `nslots`열 `uint8` 행렬입니다. 1, 2, 3행은 각각 빨강(Red), 초록(Green), 파랑(Blue) 채널을 인코딩하고, `'nslots'`개의 각 열은 LUT 슬롯 하나를 인코딩합니다. 드라이버는 `0.0`~`1.0` 사이의 휘도 값을 `1`~`nslots` 범위의 해당 LUT 슬롯에 매핑한 뒤, 프레임버퍼에 기록할 출력 RGBA8 픽셀이 저장된 열 벡터를 읽어 냅니다.

- `'VideoSwitcherSimple'`: VideoSwitcher 비디오 감쇠기용 "단순(simple)" 드라이버를 테스트합니다. 단순 드라이버는 `'BTRR'` 비율만을 매개변수로 사용하는 닫힌 형태의 공식(closed-form solution)을 구현해 `0.0`~`1.0` 사이의 휘도 값을 빨강 및 파랑 채널 출력값으로 매핑합니다. 룩업 테이블이 필요 없으므로 빠른 드라이버입니다.
  이 드라이버를 테스트할 때는 `whichDriver.btrr` BTRR 비율을 제공해야 합니다. 생략하면 Psychtoolbox 구성 디렉터리의 설정 파일에서 불러옵니다.

- `'VideoSwitcherCalibrated'`: VideoSwitcher 비디오 감쇠기용 LUT 기반 드라이버를 테스트합니다. 이 드라이버는 256개 항목의 룩업 테이블에서 주어진 휘도 값을 검색해 파랑 채널 값을 계산한 뒤, 휘도와 조회한 파랑 채널 값으로부터 닫힌 형태의 공식을 사용해 빨강 채널 구동 값을 계산합니다. 테이블 조회 때문에 더 느리고 룩업 테이블을 구축하기 위한 복잡한 보정 절차가 필요하지만, 잠재적으로 더 정확합니다.
  이 드라이버를 테스트할 때는 `whichDriver.btrr` BTRR 비율과 함께 파랑 채널을 측정 휘도로 매핑하는 257슬롯 `whichDriver.lut` 룩업 테이블을 제공해야 합니다. 자세한 내용은 `help PsychVideoSwitcher`를 참조하십시오. 이 매개변수들을 생략하면 Psychtoolbox 구성 하위 디렉터리에서 기본 BTRR과 LUT를 불러옵니다.

### 선택적 매개변수

- `whichScreen`: 테스트할 디스플레이의 화면 ID입니다. 지정하지 않으면 보조 디스플레이가 사용됩니다.
- `plotdiffs`: `1`로 설정하면 차이가 감지될 경우 진단용 차이 이미지를 플롯합니다. 기본값에서는 이미지를 플롯하지 않으며, 차이가 존재하지 않으면 플롯되지 않습니다.
- `forcesuccess`: 오류가 감지되더라도 테스트를 강제로 성공 처리(즉, GPU 변환을 사용하도록 강제)하려면 `1`로 설정합니다. 자신이 무엇을 하고 있는지 확실히 아는 경우에만 사용하십시오!

이 테스트 스크립트는 Psychtoolbox가 시스템 프레임버퍼에 올바른 출력을 생성하는지만 테스트할 수 있다는 점에 유의하십시오. 전자식 고정밀 변환 장치 자체가 이 데이터를 올바르게 처리하는지는 감지할 수 없습니다. 전체 시스템이 정상 작동하는지는 오직 육안 검사와 광도계/색도계 테스트를 통해서만 확실히 알 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/HighPrecisionLuminanceOutputDriversImagingPipelineTest.m`
