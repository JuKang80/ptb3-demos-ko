# BlurredMipmapDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BlurredMipmapDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BlurredMipmapDemo — 적응형 밉매핑 실시간 영상 블러 데모](../../docs/PsychDemos/BlurredMipmapDemo.md)

---

##### > Psychtoolbox > PsychDemos

`BlurredMipmapDemo` — 적응형 밉매핑(adaptive mipmapping)을 통해 실시간 비디오 또는 동영상에 블러(blur)를 적용하는 방법을 보여 줍니다.

이 데모는 연결된 카메라에서 캡처한 실시간 비디오 스트림이나 재생 중인 동영상의 특정 영역을 선택적으로 흐리게(blur) 처리하는 방법을 시연합니다. 여기서는 GLSL 셰이더를 사용해 각 출력 픽셀마다 개별 블러 수준을 선택합니다. 마우스 커서(예: 아이트래커로 획득한 시선 위치를 모사)에 가까운 픽셀은 선명하게 그려지고, 반경 거리가 멀어질수록 저역 통과 필터링(low-pass filtering)을 통해 점점 더 흐리게 그려집니다.

여기서 사용하는 블러 기법은 이미지 해상도 피라미드(image resolution pyramid)를 생성해 서로 다른 해상도의 비디오 이미지를 사전 계산해 두므로 계산 효율이 높고 빠릅니다. 이후 셰이더는 저역 통과 필터링된 이미지 피라미드에서 각 출력 픽셀에 알맞은 "상세 수준(level of detail)"의 색상 정보만 조회(lookup)하면 됩니다. 해상도 피라미드는 OpenGL "밉매핑(mip-mapping)"을 통해 각 이미지마다 GPU 가속으로 빠르게 자동 생성됩니다. 이 방법은 다운샘플링에 고정된 저역 통과 필터(대개 박스 필터(box filter))를 사용하지만, 실제로 사용되는 정확한 필터 유형은 시스템에 따라 다르며 그래픽 카드, 그래픽 드라이버 버전 또는 운영체제에 따라 달라질 수 있습니다.

이 데모는 최신 그래픽 하드웨어를 필요로 하며 구형 그래픽 카드에서는 동작하지 않습니다.

### 사용법 (Usage)

```matlab
BlurredMipmapDemo([deviceIndexOrMoviename=0][, gazeRadius=25][, customMipmap=0])
```

- `gazeRadius`: 픽셀 단위의 감쇠 반경(falloff radius)입니다. 커서 위치에서 멀어질수록 해상도가 얼마나 빠르게 저하되는지를 제어합니다. 값이 작을수록 모사되는 "중심와 영역(foveal area)"이 좁아집니다.
- `deviceIndexOrMoviename` (선택): 비디오 캡처 장치 인덱스 또는 동영상 파일의 전체 경로입니다. 기본값은 자동 선택되는 기본 비디오 소스입니다.
- `customMipmap` (선택): 0이 아닌 값을 지정하면 GPU의 비교적 단순한 내장 필터 대신 밉맵 생성 과정의 다운샘플링에 사용자 정의 셰이더(custom shader)를 사용합니다.

아무 키나 누르면 데모가 종료됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/BlurredMipmapDemo.m`
