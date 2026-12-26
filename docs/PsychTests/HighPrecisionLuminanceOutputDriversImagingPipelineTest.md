# HighPrecisionLuminanceOutputDriversImagingPipelineTest — 고정밀 휘도 출력 드라이버 이미징 파이프라인 테스트

- 원문: https://psychtoolbox.org/docs/HighPrecisionLuminanceOutputDriversImagingPipelineTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
HighPrecisionLuminanceOutputDriversImagingPipelineTest(whichDriver, [whichScreen][,plotdiffs=0][, forcesuccess=0])
```

이미징 파이프라인과 함께 쓰는 여러 고정밀 휘도 출력 장치 드라이버("output formatters")의 올바른 동작을 테스트해요. 이 테스트 스크립트는 그래픽 카드나 그래픽 드라이버, Psychtoolbox를 업그레이드한 뒤, 또는 시스템 구성과 디스플레이 설정에 다른 큰 변경이 있은 뒤 한 번씩 실행해야 해요.

Psychtoolbox 이미지 처리 파이프라인이 고동적 범위/고비트 정밀도 휘도 이미지를 지원 고정밀 휘도 출력 장치 구동에 맞는 출력 형식으로 올바르게 변환할 수 있는지 검증해요. 예를 들어 여러 Pelli, Zhang, Watson 방식 비디오 감쇠기, Xiangru Li 등의 VideoSwitcher, Pseudo-Gray 출력 포매터 등이에요. 테스트 자극을 생성하고, "known good" Matlab 참조 구현 출력 드라이버로 올바르게 형식화된 이미지로 변환한 뒤, 이미징 파이프라인으로도 변환해요. 두 변환 결과를 다시 읽어 비교해 이미징 파이프라인이 Matlab 루틴과 정확히 같은 결과를 내는지 검증해요.

결과가 같으면 이 테스트가 성공적으로 실행됐음을 확인하는 정보 파일을 파일시스템에 쓰고, 아니면 불일치 설명과 함께 실패해요. 실패하면 이미징 파이프라인을 통한 빠른 자극 변환이 동작하지 않아요.

## whichDriver (필수)

테스트할 출력 드라이버 종류예요.

- 'GenericLUT' — 임의 장치를 다룰 수 있는 범용 조회표 기반 드라이버를 테스트해요. 다만 최대 속도는 아니에요. `whichDriver`는 `whichDriver.name = 'GenericLUT'` 필드가 있는 struct여야 해요. 범용 LUT 테스트에는 `whichDriver.bpc`(테스트할 LUT 비트 깊이, 1~16 사이 무엇이든)와 `whichDriver.nslots`(슬롯 단위 LUT 크기, 2~65536 사이 무엇이든)를 써요. 또는 직접 만든 기존 LUT로 테스트할 수 있어요. `whichDriver.lut`는 LUT를 인코딩하는 3행 x nslots열 uint8 행렬이에요. 1·2·3행이 빨강·초록·파랑 채널을 인코딩하고, nslots 열 각각이 LUT 슬롯 하나를 인코딩해요. 드라이버는 0.0~1.0 사이 휘도 값을 1~nslots 범위의 대응 LUT 슬롯에 매핑한 뒤, 저장된 열 벡터를 출력 RGBA8 픽셀로 읽어 프레임버퍼에 넣어(원문 poke)요.
- 'VideoSwitcherSimple' — VideoSwitcher 비디오 감쇠기의 "simple" 드라이버를 테스트해요. 단순 드라이버는 조회표가 필요 없어 빠른, 닫힌 형식 해법(공식)을 구현해 'BTRR' 비율만 파라미터로 써서 0.0~1.0 휘도 값을 빨강·파랑 채널 출력 값에 매핑해요. 이 드라이버를 테스트할 때는 `whichDriver.btrr` BTRR 비율을 제공하는 편이 좋고, 생략하면 Psychtoolbox 설정 디렉터리의 설정 파일에서 불러와요.
- 'VideoSwitcherCalibrated' — VideoSwitcher 비디오 감쇠기의 LUT 기반 드라이버를 테스트해요. 이 드라이버는 256개 항목 조회표에서 주어진 휘도 값을 찾아 파랑 채널 값을 계산한 뒤, 닫힌 형식 공식으로 휘도와 조회한 파랑 채널 값에서 빨강 채널 구동 값을 계산해요. 조회표 조회 때문에 더 느리고 조회표를 만드는 보정 절차도 더 복잡하지만, 잠재적으로 더 정확해요. 이 드라이버를 테스트할 때는 `whichDriver.btrr` BTRR 비율과, 파랑 채널에서 측정 휘도로의 매핑을 위한 257슬롯 `whichDriver.lut` 조회표를 제공하는 편이 좋아요. 자세한 건 help PsychVideoSwitcher를 보라고 해요. 생략하면 기본 BTRR과 LUT를 Psychtoolbox 설정 하위 디렉터리에서 불러와요.

## 선택 파라미터

- `whichScreen` — 테스트할 디스플레이의 Screen id예요. 제공하지 않으면 보조 디스플레이예요.
- `plotdiffs` — 1로 설정하면 진단 차이 이미지가 있으면 그려요. 기본으로는 그리지 않고, 차이가 없으면 어떤 이미지도 그리지 않아요.
- `forcesuccess` — 감지된 오류에도 테스트를 강제로 성공하게 하려면 1로 설정해요. 즉 GPU 변환이 쓰이게 하려는 경우예요. 정말 뭘 하는지 알 때만 쓰라고 해요.

이 테스트 스크립트는 Psychtoolbox가 시스템 프레임버퍼에 올바른 출력을 생성하는지만 테스트할 수 있어요. 전자 고정밀 변환 장치 자체가 이 데이터로 올바르게 동작하는지는 감지할 수 없어요. 전체 시스템이 올바르게 동작하는지는 육안 검사와 광도계/색도계 테스트로만 정말 알 수 있다고 해요.

원본 파일은 `Psychtoolbox/PsychTests/HighPrecisionLuminanceOutputDriversImagingPipelineTest.m`이에요.

[역주] 원문은 보조 디스플레이를 "secondardy", 시스템을 "your systems framebuffer"로 적어요. secondary와 your system's framebuffer의 표기예요.
