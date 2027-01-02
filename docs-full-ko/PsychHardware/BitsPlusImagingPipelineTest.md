# BitsPlusImagingPipelineTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusImagingPipelineTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusImagingPipelineTest — Mono++/Color++ 이미징 파이프라인 검증 테스트](../../docs/PsychHardware/BitsPlusImagingPipelineTest.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox > BitsPlusTests

```matlab
BitsPlusImagingPipelineTest([whichScreen=max][,plotdiffs=0][, forcesuccess=0][, winrect=[]][, bitsSharpPortName][, acceptableerror=1])
```

이미징 파이프라인(imaging pipeline)을 통한 Mono++ 및 Color++ 모드의 정상 동작 여부를 테스트합니다.

이 테스트 스크립트는 그래픽 카드, 그래픽 드라이버 또는 Psychtoolbox를 업그레이드할 때마다 한 번씩 실행해야 합니다.

이 테스트는 Psychtoolbox 이미지 처리 파이프라인이 Cambridge Research Systems의 Bits++ / Bits# 장치용 Mono++ 및 Color++ 모드에 맞게 고동적 범위(high dynamic range) 이미지를 올바르게 변환할 수 있는지 검증합니다. 또한 VPixx Inc.의 DataPixx, ViewPixx, ProPixx 같은 장치도 CRS 장치와 동일한 방식의 픽셀 데이터 색상 인코딩을 사용하므로, 이 테스트 스크립트로 해당 장치의 정상 동작 여부도 검증할 수 있습니다.

검증 과정에서는 테스트 자극을 생성한 뒤, MATLAB `BitsPlusPlus` 툴박스를 이용한 방식과 이미징 파이프라인을 이용한 방식으로 각각 Bits++ 이미지로 변환합니다. 그런 다음 두 변환 결과를 다시 읽어 들여 비교함으로써 이미징 파이프라인이 MATLAB 루틴과 정확히 동일한 결과를 생성하는지 확인합니다.

두 결과가 일치하면 이 테스트가 성공적으로 실행되었음을 확인하는 정보 파일을 파일 시스템에 기록합니다.

### 선택적 매개변수 (Optional parameters)

- `whichScreen`: 테스트할 디스플레이의 `Screen` ID입니다. 지정하지 않으면 보조 디스플레이가 사용됩니다.
- `plotdiffs`: `1`로 설정하면 차이가 감지되었을 때 진단용 차이 이미지를 플롯합니다. 기본값에서는 이러한 이미지를 그리지 않으며, 차이가 없을 때도 이미지를 그리지 않습니다.
- `forcesuccess`: 오류가 감지되었더라도 테스트를 강제로 성공 처리하여 GPU 변환을 사용하고자 할 때 `1`로 설정합니다. 본인이 무엇을 하는지 정확히 알고 있는 경우에만 사용하십시오!
- `winrect`: 창 배치를 위한 선택적 사각형 영역입니다. 기본값은 전체 화면입니다.
- `bitsSharpPortName`: Bits# 장치가 연결된 시리얼 포트의 선택적 이름입니다. 생략하면 전역 Bits# 설정 파일에서 포트 이름을 가져오거나 자동으로 감지합니다.
- `acceptableerror`: 절대 출력 강도 차이에서 허용 가능한 최대 오차입니다. 이 값보다 작은 차이는 GPU의 테스트 성공("pass")으로 간주됩니다. 기본값은 `1`, 즉 65535 중 1 단위입니다. CRS Bits+와 Bits#에서는 16비트 범위 중 상위 14비트만 사용하므로 최하위 비트의 강도 오차는 어차피 나타나지 않아 측정 가능한 오차를 일으키지 않습니다. VPixx Data/View/ProPixx 장치에서도 이 오차는 너무 작아서 부정확한 디스플레이 보정이나 감마 보정, 조명 조건, 작동 온도에 따른 디스플레이 하드웨어 변화, 전압 변동 등 다른 오차 요인에 따른 노이즈/오차 속에 묻혀 사라집니다. 기본 설정 `1`은 충분히 적절하며, 실무에서는 더 큰 값(어쩌면 최대 10까지)도 괜찮을 수 있습니다.

이 테스트 스크립트는 Psychtoolbox가 시스템 프레임버퍼에 올바른 출력을 생성하는지만 검사할 수 있다는 점에 유의하십시오. Bits++ 장치 자체가 이 데이터를 올바르게 처리하고 있는지는 감지할 수 없습니다. 전체 시스템이 정상 작동하는지는 오직 육안 검사와 광도계/색도계(photometer/colorimeter) 테스트를 통해서만 확실히 알 수 있습니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusTests/BitsPlusImagingPipelineTest.m`
