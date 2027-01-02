# ImagingStereoMoviePlayer — 스테레오·VR·HDR 동영상 플레이어

> 📘 원문 번역본: [ImagingStereoMoviePlayer — 원문 충실 번역](../../docs-full-ko/PsychDemos/ImagingStereoMoviePlayer.md)

좌우(또는 상하) 스테레오 인코딩된 동영상을 이미징 파이프라인으로 재생하는 최소 구성 플레이어입니다. 애너글리프, VR HMD(`stereoMode=103`), HDR-10 동영상 재생까지 지원합니다.

## 자주 쓰는 예시

```matlab
ImagingStereoMoviePlayer('stereo.mov');                        % 기본 적청 애너글리프(mode 8) 재생
ImagingStereoMoviePlayer('stereo_hdr.mp4', 8, 1, 3, [], 1, 0); % 최적화 컬러 애너글리프 + HDR-10 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviefile` | 재생할 스테레오 동영상 파일 경로(기본은 왼쪽 절반=왼눈, 오른쪽 절반=오른눈) | (필수) |
| `stereoMode` | 입체 제시 모드(`8` 적청 애너글리프, `4/5` 이중 디스플레이, `103` VR HMD 등) | `8` |
| `imaging` | `1`이면 이미징 파이프라인을 사용해 애너글리프 게인 및 고급 알고리즘 활성화 | `1` |
| `anaglyphmode` | 이미징 활성화 시 애너글리프 알고리즘(`0` 표준, `1` 회색, `2` 반컬러, `3` 최적화 컬러, `4` 풀컬러) | `0` |
| `screenid` | 다중 디스플레이 구성에서 대상 화면의 Screen ID | 최대 ID 화면 |
| `hdr` | `1`이면 HDR-10 모드 전환, `2`이면 PQ EOTF 수동 강제(GStreamer 1.18 미만 임시 우회용) | `0` |
| `topBottom` | `1`이면 상하(top-bottom) 인코딩으로 처리, `0`이면 좌우 인코딩 가정 | `0` |

## 주의할 점

- `hdr`를 켜면 OS·GPU 드라이버·GPU·디스플레이가 모두 HDR을 지원해야 하며 미지원 시 오류로 중단됩니다. `hdr=2` 우회 모드는 HDR 메타데이터가 반환되지 않아 화질이 떨어질 수 있으므로 GStreamer 1.18 이상 업그레이드를 권장합니다.
- `stereoMode` 4·5의 이중 디스플레이 HDR 재생은 Linux/X11에서만 지원되며 다른 OS에서는 단일 디스플레이 스테레오 HDR만 가능합니다.
- 왼쪽 이미지는 화면 중앙에 고정되고 마우스 커서로 오른쪽 이미지 위치를 동공 간 거리에 맞게 조절할 수 있으며, 아무 키나 누르면 종료합니다. 파일 위치는 `Psychtoolbox/PsychDemos/ImagingStereoMoviePlayer.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ImagingStereoMoviePlayer](https://psychtoolbox.org/docs/ImagingStereoMoviePlayer) · 확인: 2026-12-26 · 관련: [ImagingStereoDemo](ImagingStereoDemo.md), [SetAnaglyphStereoParameters](../PsychGLImageProcessing/SetAnaglyphStereoParameters.md), [PsychHDR](../PsychGLImageProcessing/PsychHDR.md), [PlayMoviesDemo](PlayMoviesDemo.md)</sub>
