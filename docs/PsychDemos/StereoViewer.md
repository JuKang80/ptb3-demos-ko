# StereoViewer — 스테레오 이미지 쌍 뷰어

> 📘 원문 번역본: [StereoViewer — 원문 충실 번역](../../docs-full-ko/PsychDemos/StereoViewer.md)

왼눈·오른눈 이미지 파일 쌍을 불러와 스테레오로 표시하는 최소 구성 뷰어입니다. 마우스로 오른눈 이미지 위치를 조절해 눈 사이 거리에 맞출 수 있으며 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
StereoViewer('left.png', 'right.png');        % 기본 적청 애너글리프(모드 8)로 표시
StereoViewer('left.png', 'right.png', 8, 1);  % 이미징 파이프라인을 켜고 스테레오 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `leftimfile` | 화면 중앙에 표시할 왼쪽 눈 이미지 파일 경로 | *(필수)* |
| `rightimfile` | 마우스로 위치를 조정해 표시할 오른쪽 눈 이미지 파일 경로 | *(필수)* |
| `stereoMode` | 스테레오 표시 모드 번호 | `8` (적청 애너글리프) |
| `imaging` | Psychtoolbox 이미징 파이프라인 사용 여부 (`1`: 활성화해 애너글리프 게인 설정 가능) | `0` |

## 주의할 점

- 왼쪽 이미지는 화면 중앙에 고정되고, 마우스 커서를 움직여 오른쪽 이미지 위치를 눈 사이 거리에 맞게 조절할 수 있습니다.
- `imaging`을 `1`로 설정하면 Psychtoolbox 이미징 파이프라인이 활성화되어 애너글리프 스테레오 게인을 조정할 수 있습니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/StereoViewer.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/StereoViewer](https://psychtoolbox.org/docs/StereoViewer) · 확인: 2026-12-26 · 관련: [ImagingStereoDemo](ImagingStereoDemo.md), [StereoDemo](StereoDemo.md)</sub>
