# Kinect3DDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Kinect3DDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Kinect3DDemo — Kinect 영상·깊이 데이터 3D 표시 데모](../../docs/PsychDemos/Kinect3DDemo.md)

---

##### > Psychtoolbox > PsychDemos

`Kinect3DDemo` — Kinect 장치에서 비디오 및 깊이(depth) 데이터를 캡처하여 표시합니다.

### 사용법 (Usage)

```matlab
Kinect3DDemo([stereomode=0])
```

USB 버스에 연결된 Microsoft Kinect 장치에 연결한 뒤 Kinect가 전달하는 비디오 및 깊이 데이터를 캡처하여 표시합니다.

이 데모는 초기 프로토타입입니다.

### 제어 키와 그 의미 (Control keys and their meaning)

- `'a'`: 객체를 관찰자로부터 멀리 이동시켜 축소(Zoom out)합니다.
- `'z'`: 객체를 관찰자에게 가까이 이동시켜 확대(Zoom in)합니다.
- 왼쪽/오른쪽 방향키: 수직 축(vertical axis)을 중심으로 객체를 회전시킵니다.
- 위쪽/아래쪽 방향키: 수평 축(horizontal axis)을 중심으로 객체를 회전시킵니다.
- `SPACE`: 실시간 3D 피드(live 3D feed)를 켜거나 끕니다.
- `'m'`: 메시 표시(mesh display)와 점군 표시(point-cloud display) 사이를 전환합니다.
- `ESCAPE`: 데모를 종료합니다.

### 옵션 (Options)

- `stereomode = n`: `n > 0`이면 입체 렌더링(stereoscopic rendering)을 활성화합니다. 약간 다른 두 시점에서 형상을 렌더링하고 Psychtoolbox의 내장 스테레오 디스플레이 알고리즘 중 하나를 사용하여 3D 자극을 제시합니다. 매우 초기 단계의 구현이므로 아직은 그다지 잘 동작하지 않습니다.

자세한 정보는 `help PsychKinect`, `help PsychKinectCore`, `help InstallKinect`를 참조하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/Kinect3DDemo.m`
