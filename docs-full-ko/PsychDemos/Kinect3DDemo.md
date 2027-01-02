# Kinect3DDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Kinect3DDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Kinect3DDemo — Kinect 영상·깊이 데이터 3D 표시 데모](../../docs/PsychDemos/Kinect3DDemo.md)

---

##### > Psychtoolbox > PsychDemos

`Kinect3DDemo` — Kinect 장치에서 비디오 및 깊이(depth) 데이터를 캡처해 표시합니다.

### 사용법 (Usage)

```matlab
Kinect3DDemo([stereomode=0])
```

USB 버스에 연결된 Microsoft Kinect 장치에 연결한 뒤 Kinect가 전달하는 비디오 및 깊이 데이터를 캡처하여 표시합니다.

이 데모는 초기 프로토타입입니다.

### 조작 키와 의미 (Control keys and their meaning)

- `'a'`: 물체를 관찰자로부터 멀리 이동시켜 축소(Zoom out)합니다.
- `'z'`: 물체를 관찰자에게 가까이 이동시켜 확대(Zoom in)합니다.
- 왼쪽/오른쪽 화살표 키(Left- and Right cursor keys): 수직축(vertical axis) 기준으로 물체를 회전합니다.
- 위/아래 화살표 키(Up- and Down cursor keys): 수평축(horizontal axis) 기준으로 물체를 회전합니다.
- `SPACE`: 실시간 3D 피드(live 3D feed)를 전환(toggle)합니다.
- `'m'`: 메시(mesh) 표시와 포인트 클라우드(point-cloud) 표시 사이를 전환합니다.
- `ESCAPE`: 데모를 종료합니다.

### 옵션 (Options)

- `stereomode = n`: `n > 0`이면 입체(stereoscopic) 렌더링을 활성화합니다. 두 개의 약간 다른 시점에서 형상을 렌더링하며, Psychtoolbox 내장 스테레오 디스플레이 알고리즘 중 하나를 사용해 3D 자극을 제시합니다. 아직 매우 초기 구현이므로 완벽하게 동작하지는 않습니다.

자세한 정보는 `help PsychKinect`, `help PsychKinectCore`, `help InstallKinect`를 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/Kinect3DDemo.m`
