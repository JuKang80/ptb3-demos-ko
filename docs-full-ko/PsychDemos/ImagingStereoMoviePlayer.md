# ImagingStereoMoviePlayer — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ImagingStereoMoviePlayer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ImagingStereoMoviePlayer — 스테레오·VR·HDR 동영상 플레이어](../../docs/PsychDemos/ImagingStereoMoviePlayer.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ImagingStereoMoviePlayer(moviefile [, stereoMode=8][, imaging=1][, anaglyphmode=0][, screenid=max][, hdr=0][, topBottom=0])
```

스테레오 동영상을 위한 최소 구성 동영상 플레이어입니다. `'moviefile'` 파일에서 동영상을 읽어 들입니다. 각 동영상 프레임의 왼쪽 절반에는 좌안 이미지가, 오른쪽 절반에는 우안 이미지가 들어 있어야 합니다.

- `stereoMode`: 제시 모드이며 기본값은 모드 `8`(빨강-파랑 애너글리프)입니다. `stereoMode`를 `103`으로 설정하면 VR HMD에서 스테레오 디스플레이를 활성화합니다.
- `imaging`: `1`로 설정하면 스테레오 표시에 Psychtoolbox 이미징 파이프라인(imaging pipeline)을 사용하여 애너글리프 스테레오의 이득(gains) 설정 및 더 발전된 여러 애너글리프 알고리즘을 사용할 수 있게 합니다.
- `anaglyphmode`: 이미징 파이프라인이 활성화되었을 때 애너글리프 알고리즘 유형을 선택합니다.
  - `0`: 표준 애너글리프(Standard anaglyphs).
  - `1`: 회색조 애너글리프(Gray anaglyphs).
  - `2`: 하프 컬러 애너글리프(Half-color anaglyphs).
  - `3`: 최적화된 컬러 애너글리프(Optimized color anaglyphs).
  - `4`: 풀 컬러 애너글리프(Full color anaglyphs).
  - 자세한 설명과 참고 문헌은 `help SetAnaglyphStereoParameters`를 참조하십시오.
- `screenid`: 다중 디스플레이 환경에서 대상 디스플레이 화면의 화면 ID입니다. 기본값으로는 최대 ID를 가진 화면을 사용합니다.
- `hdr`: 선택 플래그 `'hdr'`에 0이 아닌 값을 지정하면, 데모는 온스크린 윈도우가 HDR-10 지원 디스플레이 장치 및 시스템에 표시될 것으로 기대하고 HDR 모드로 전환을 시도합니다. 운영체제 + GPU 드라이버 + GPU + 디스플레이 조합이 HDR을 지원하지 않으면 데모는 오류와 함께 중단됩니다. 그렇지 않으면 동영상이 HDR-10으로 인코딩되어 있다고 가정하고 적절히 표시를 시도합니다. 플래그 `1`은 바로 이 동작을 수행합니다. 플래그 `2`는 동영상의 가정 EOTF를 수동으로 PQ 유형으로 강제합니다. 즉, 동영상이 일반적인 Perceptual Quantizer 인코딩의 HDR-10 동영상이라고 가정합니다. 이는 설치된 GStreamer 버전이 1.18.0 미만이어서 GStreamer가 HDR을 완전히 지원하지 않는 시스템에서 HDR 콘텐츠를 재생하고자 할 때 유용하며, 이 임시 방편으로 어쨌든 재생이 가능해질 수 있습니다. 또 다른 제약은 반환되는 HDR 메타데이터가 없다는 점으로, 사용 중인 HDR 디스플레이가 메타데이터를 필요로 한다면 최상의 화질을 얻지 못합니다. HDR 재생을 위해서는 GStreamer 1.18 이상으로 업그레이드하는 것을 권장합니다. `stereoMode`가 `4` 또는 `5`인 경우에는 듀얼 디스플레이 HDR 재생을 위해 Linux/X11에서만 사용 가능한 대체 HDR 디스플레이 방식을 사용합니다. 이 방식은 현재 다른 운영체제에서는 지원되지 않으며, 다른 OS에서는 HDR 재생 시 단일 디스플레이 스테레오만 사용할 수 있습니다.
- `topBottom`: 이 선택 플래그를 `1`로 설정하면 동영상에 상하(top-bottom) 인코딩이 사용된 것으로 가정하고 그에 맞게 처리하며, 그렇지 않으면 좌우(left-right) 인코딩으로 가정합니다.

좌안 이미지는 화면 중앙에 배치되며, 우안 이미지의 위치는 마우스 커서를 움직여 양안 간 거리(inter-eye distance)에 맞게 정렬할 수 있습니다.

아무 키나 누르면 플레이어를 종료합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ImagingStereoMoviePlayer.m`
