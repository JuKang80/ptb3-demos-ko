# StereoViewer — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/StereoViewer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [StereoViewer — 스테레오 이미지 쌍 뷰어](../../docs/PsychDemos/StereoViewer.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
StereoViewer(leftimfile, rightimfile [,stereoMode=8] [,imaging=0])
```

스테레오 이미지 쌍(stereo image pairs)을 위한 최소 구성 뷰어입니다. `'leftimfile'` 파일에서 왼쪽 눈 이미지를 읽고, `'rightimfile'` 파일에서 오른쪽 눈 이미지를 읽습니다.

`'stereoMode'`는 제시 모드이며 기본값은 모드 `8`(적-청 애너글리프, Red-Blue Anaglyph)입니다. `'imaging'`을 `1`로 설정하면 스테레오 표시에 Psychtoolbox 이미징 파이프라인(imaging pipeline)을 사용하며, 이를 통해 애너글리프 스테레오의 이득(gains)을 설정할 수 있습니다.

이 뷰어는 단순히 이미지 쌍을 표시합니다. 왼쪽 이미지는 화면 중앙에 놓이며, 양안 간격(inter-eye distance)에 맞춰 정렬할 수 있도록 마우스 커서를 움직여 오른쪽 이미지의 위치를 이동할 수 있습니다. 아무 키나 누르면 뷰어를 종료합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/StereoViewer.m`
