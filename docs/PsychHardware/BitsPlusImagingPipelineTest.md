# BitsPlusImagingPipelineTest — Mono++/Color++ 이미징 파이프라인 테스트

- 원문: https://psychtoolbox.org/docs/BitsPlusImagingPipelineTest
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (선택 인자 전부 포함)

```matlab
BitsPlusImagingPipelineTest([whichScreen=max][,plotdiffs=0][, forcesuccess=0][, winrect=[]][, bitsSharpPortName][, acceptableerror=1])
```

이미징 파이프라인으로 Mono++와 Color++ 모드가 제대로 동작하는지 테스트해요. 그래픽 카드나 그래픽 드라이버, Psychtoolbox를 업그레이드할 때마다 한 번 실행해야 해요.

Psychtoolbox 이미지 처리 파이프라인이 고동적범위 이미지를 Cambridge Research Systems Bits++/Bits# 박스의 Mono++·Color++ 모드용으로 제대로 변환할 수 있는지 테스트해요. VPixx DataPixx·ViewPixx·ProPixx 장치도 CRS 장치와 같은 종류의 픽셀 데이터 색 인코딩을 기대하므로, 이 스크립트로 제대로 동작하는지 검증할 수 있어요.

테스트 자극을 만들고, Matlab BitsPlusPlus 툴박스와 이미징 파이프라인으로 Bits++ 이미지로 변환한 뒤, 둘의 변환 결과를 읽어 비교해 이미징 파이프라인이 Matlab 루틴과 정확히 같은 결과를 내는지 검증해요. 결과가 같으면 이 테스트가 성공적으로 실행됐음을 확인하는 정보 파일을 파일시스템에 써요.

## 선택 인자

- `whichScreen`: 테스트할 디스플레이의 Screen id예요. 원문은 "secondardy"라고 적어요.
[역주] secondary의 오타예요. 제공하지 않으면 보조 디스플레이예요.
- `plotdiffs`: 1로 설정하면 차이가 감지될 때 진단용 차이 이미지를 그려요. 기본으로는 그리지 않고, 차이가 없으면 이미지도 그리지 않아요.
- `forcesuccess`: 감지된 오류에도 테스트를 강제로 성공시키고 GPU 변환을 쓰고 싶을 때 1로 설정해요. 정말 뭘 하는지 알 때만 쓰라고 해요.
- `winrect`: 선택적인 창 배치 사각형이에요. 기본값은 전체 화면이에요.
- `bitsSharpPortName`: Bits# 장치가 연결된 시리얼 포트의 선택적 이름이에요. 생략하면 전역 Bits# 설정 파일에서 portName을 가져오거나 자동 감지해요.
- `acceptableerror`: 절대 출력 강도 차이의 최대 허용 오차예요. 이 값보다 작은 차이는 GPU 테스트의 성공적인 "통과"로 봐요. 기본값은 1, 즉 65535 중 1단위예요. CRS Bits+와 Bits#에서는 16비트 범위 중 14비트만 쓰므로 측정 가능한 오차가 생기지 않아요. 즉 강도의 최하위 비트 오차는 어차피 나타나지 않아요. VPixx Data/View/ProPixx 장치에서는 오차가 너무 작아 부정확한 디스플레이 보정이나 감마 보정, 조명 조건, 작동 온도·전압 변동에 따른 디스플레이 하드웨어 차이 같은 다른 오차 원인의 잡음·오차 속으로 사라져요. 기본 설정 1이면 충분하고, 더 높은 값(아마 최대 10까지)도 실제로는 괜찮다고 해요.

이 테스트 스크립트는 Psychtoolbox가 시스템 프레임버퍼에 올바른 출력을 만드는지만 테스트할 수 있어요. Bits++ 박스 자체가 이 데이터로 제대로 동작하는지는 감지할 수 없어요. 전체 시스템이 제대로 동작하는지는 눈으로 검사하고 포토미터·색도계 테스트를 해야만 알 수 있다고 해요.
