# ApriltagsDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ApriltagsDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ApriltagsDemo — AprilTag 마커 3D 추적 데모](../../docs/PsychDemos/ApriltagsDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ApriltagsDemo([camId][, colordepth=1][, tagSize=0.017][, tagFamily='tag16h5'][, targetMarkers])
```

`ApriltagsDemo`를 사용하여 실시간 영상(live-video)에서 AprilTag 마커를 추적하고 시각화합니다.

비디오 데이터를 캡처하고 PsychCV에 내장된 apriltag 마커 추적 기능을 사용하여 기준 마커(fiducial markers)의 강체(rigid) 위치와 방향(orientation)을 탐지·추적한 뒤, OpenGL로 실시간 마커 영상 위에 해당하는 3D 물체를 시각화하는 최소한의 데모입니다.

이 데모는 출발점으로만 활용할 수 있다는 점에 유의하십시오. 구체적인 사용 사례에 맞게 설정해야 할 매개변수가 매우 많아 모든 항목을 함수 인자로 전달할 수는 없습니다. 코드를 읽고 검토한 뒤 필요에 맞게 수정하여 사용하십시오.

### 선택 매개변수 (Optional parameters)

- `camId`: 사용할 카메라 ID. `[]`를 지정하면 기본 카메라를 선택합니다.
- `colordepth`: 비디오 캡처 모드. `1` = 흑백/회색조(Mono/Gray), `3` = RGB 컬러, `4` = RGBA 컬러.
- `tagSize`: AprilTag의 크기(한 변의 길이, 미터 단위). 3D 자세 추정(3D pose estimation)에 필요합니다.
- `tagFamily`: 사용할 AprilTag 패밀리.
- `targetMarkers`: 추적하고 반환할 마커 ID 목록. 기본값은 `[]`이며 "모든 마커"를 의미합니다.

아무 키나 누르면 데모가 종료됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ApriltagsDemo.m`
