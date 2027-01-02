# ImagingStereoDemo — 이미징 파이프라인 입체 자극 데모

> 📘 원문 번역본: [ImagingStereoDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ImagingStereoDemo.md)

Psychtoolbox 이미징 파이프라인을 활성화해 다양한 입체(stereo) 표시 모드로 3D 자극을 제시하는 데모입니다. 애너글리프, 프레임 순차, 이중 디스플레이, 인터리브, VR HMD까지 주요 입체 표시 방식을 시연합니다.

## 자주 쓰는 예시

```matlab
ImagingStereoDemo;              % 기본 적청 애너글리프(stereoMode=8)로 입체 자극 실행
ImagingStereoDemo(4, 0, 0, 0);  % 자유 융합 이중 디스플레이 모드(stereoMode=4) 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `stereoMode` | 입체 표시 모드(`0` 단안, `1` 프레임 순차 셔터 안경, `2/3` 상하 CrystalEyes·DataPixx, `4/5` 자유·교차 융합 이중 화면, `6~9` 애너글리프, `10` macOS 이중 헤드, `11` Screen 내장 프레임 순차, `100/101` 라인·열 인터리브, `102` HDMI 압축 나란히, `103` VR HMD) | `8` |
| `usedatapixx` | `0`이 아닌 값이면 연결된 VPixx DataPixx 장치를 입체 표시용으로 설정 | `0` |
| `writeMovie` | `1`이면 영상만, `2`이면 1초 비프음 10회 오디오 트랙을 포함해 현재 작업 폴더에 `MyTestMovie.mov` 저장 | `0` |
| `reduceCrossTalkGain` | `0`보다 크면 배경을 50% 회색으로 만들고 크로스토크 감소 셰이더 시연 | `0` |

## 주의할 점

- 이미징 파이프라인 기반 입체 표시는 프레임버퍼 객체(FBO)와 Shader Model 2.0(OpenGL 2.0 이상)을 지원하는 그래픽 하드웨어가 필요하며, 저사양 GPU에서 표시 영역 일부만 처리하도록 제한하는 기법도 코드에 포함되어 있습니다.
- `stereoMode=1`은 OS 지원 셔터 안경과 하단 파란 동기화 라인을 사용하며, `6~9` 외의 애너글리프 색 필터 조합은 `SetAnaglyphStereoParameters`로 색 게인을 조정해 구성합니다.
- 실행 중 `Space`로 알고리즘 모드를 전환하고 `Esc`로 종료합니다. 파일 위치는 `Psychtoolbox/PsychDemos/ImagingStereoDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ImagingStereoDemo](https://psychtoolbox.org/docs/ImagingStereoDemo) · 확인: 2026-12-26 · 관련: [ImagingStereoMoviePlayer](ImagingStereoMoviePlayer.md), [StereoDemo](StereoDemo.md), [SetAnaglyphStereoParameters](../PsychGLImageProcessing/SetAnaglyphStereoParameters.md), [PsychImaging](../PsychImaging.md)</sub>
