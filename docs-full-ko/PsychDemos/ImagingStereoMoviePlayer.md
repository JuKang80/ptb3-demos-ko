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

스테레오 동영상용 최소 구성 동영상 플레이어입니다. `'moviefile'` 파일에서 동영상을 읽어 들입니다. 동영상의 각 비디오 프레임에서 왼쪽 절반에는 왼쪽 눈 이미지가, 오른쪽 절반에는 오른쪽 눈 이미지가 들어 있어야 합니다.

- `stereoMode`: 제시 모드이며 기본값은 모드 `8`(Red-Blue Anaglyph)입니다.
- `imaging`: `1`로 설정하면 스테레오 표시에 Psychtoolbox 이미징 파이프라인을 사용합니다. 이를 통해 아나글리프 스테레오의 이득(gains) 설정 및 더 고급 아나글리프 알고리즘을 사용할 수 있습니다.
- `stereoMode 103`은 VR HMD에서의 스테레오 디스플레이를 활성화합니다.
- `anaglyphmode`: 이미징 파이프라인이 활성화되어 있을 때 아나글리프 알고리즘 유형을 선택할 수 있습니다.
  - `0` = 표준 아나글리프(Standard anaglyphs)
  - `1` = 그레이 아나글리프(Gray anaglyphs)
  - `2` = 하프 컬러 아나글리프(Half-color anaglyphs)
  - `3` = 최적화된 컬러 아나글리프(Optimized color anaglyphs)
  - `4` = 풀 컬러 아나글리프(Full color anaglyphs)
  자세한 설명과 참고 문헌은 `help SetAnaglyphStereoParameters`를 참고하십시오.
- `screenid`: 다중 디스플레이 구성에서 대상 디스플레이 화면의 screen ID입니다. 기본값은 가장 큰 ID를 가진 화면입니다.
- `hdr`: 이 선택적 플래그를 0이 아닌 값으로 지정하면, 데모는 화면 창(onscreen window)이 HDR-10을 지원하는 디스플레이 장치 및 시스템에 표시될 것으로 기대하고 HDR 모드로 전환을 시도합니다. 운영체제+GPU 드라이버+GPU+디스플레이 조합이 HDR을 지원하지 않으면 데모는 오류와 함께 중단됩니다. 지원하는 경우 동영상이 HDR-10으로 인코딩되어 있다고 가정하고 적절히 표시하려고 시도합니다. 플래그 `1`이 바로 이 동작을 수행합니다. 플래그 `2`는 동영상의 가정 EOTF를 수동으로 PQ 유형으로 강제 지정합니다. 즉, 동영상이 일반적인 Perceptual Quantizer 인코딩의 HDR-10 동영상이라고 가정합니다. 이는 `GStreamer` 버전이 1.18.0 미만으로 설치되어 `GStreamer`가 HDR을 완전히 지원하지 않는 시스템에서 HDR 콘텐츠를 재생하고자 할 때 유용하며, 이러한 우회 방식으로 어떻게든 재생을 이어갈 수 있게 해 줍니다. 또 다른 제한 사항은 반환되는 HDR 메타데이터가 없다는 점으로, 사용 중인 HDR 디스플레이가 메타데이터를 필요로 한다면 최상의 화질을 얻지 못할 수 있습니다. HDR 재생에는 `GStreamer` 1.18 이상으로 업그레이드하는 것을 권장합니다.
  `stereoMode`를 `4` 또는 `5`로 지정하면 Linux/X11에서만 지원되는 듀얼 디스플레이 HDR 재생용 대안 HDR 디스플레이 방식을 사용합니다. 현재 다른 운영체제에서는 지원되지 않으며, 다른 OS에서는 HDR 재생 시 단일 디스플레이 스테레오만 사용할 수 있습니다.
- `topBottom`: 이 선택적 플래그를 `1`로 설정하면 동영상이 상하(top-bottom) 인코딩되어 있다고 가정하고 그에 맞게 처리합니다. 그렇지 않으면 좌우(left-right) 인코딩으로 가정합니다.

왼쪽 이미지는 화면 중앙에 배치되며, 오른쪽 이미지의 위치는 마우스 커서를 움직여 양안 간 거리(inter-eye distance)에 맞게 정렬할 수 있습니다.

아무 키나 누르면 플레이어가 종료됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ImagingStereoMoviePlayer.m`
