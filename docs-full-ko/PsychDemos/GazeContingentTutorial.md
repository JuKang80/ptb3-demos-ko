# GazeContingentTutorial — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GazeContingentTutorial
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GazeContingentTutorial — 시선 연동 알파 블렌딩 튜토리얼](../../docs/PsychDemos/GazeContingentTutorial.md)

---

##### > Psychtoolbox > PsychDemos > PsychTutorials

범용 시선 연동 디스플레이(gaze-contingent display)의 데모 구현입니다.

입력 이미지 하나를 받아 영상 처리를 거쳐 두 개의 이미지를 생성합니다. 하나는 아이트래커(eye-tracker)에 따라 피험자가 응시하는 화면 위치에 표시할 이미지이고, 다른 하나는 피험자 시야의 주변부(periphery)에 표시할 이미지입니다. 이 두 이미지는 가우시안 가중치 마스크(gaussian weight mask, 조리개/aperture)를 통해 서로 블렌딩됩니다. 마스크는 시선 중심(center of gaze)에 맞춰져 두 이미지 사이가 부드럽게 전환되도록 합니다.

이 튜토리얼은 공간 가우시안 가중치 마스크를 기반으로 두 이미지를 합성(compositing)하는 OpenGL 알파 블렌딩(Alpha blending)의 응용 사례를 보여 줍니다. 합성은 그래픽 하드웨어에서 수행됩니다.

참고 항목(See also): `PsychDemos`, `MovieDemo`, `DriftDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychTutorials/GazeContingentTutorial.m`
