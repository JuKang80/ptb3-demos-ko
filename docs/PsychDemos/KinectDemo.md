# KinectDemo — Kinect 영상·깊이 데이터 캡처 데모

> 📘 원문 번역본: [KinectDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/KinectDemo.md)

USB에 연결된 Microsoft Kinect 센서에서 영상과 깊이(depth) 데이터를 실시간으로 캡처해 화면에 표시하는 기본 데모입니다. 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
KinectDemo;  % 연결된 Microsoft Kinect의 영상·깊이 데이터 캡처 및 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 함수 | — |

## 주의할 점

- USB 버스에 연결된 Microsoft Kinect 장치와 드라이버 설치가 필요하며, 상세 설정은 `PsychKinect`, `PsychKinectCore`, `InstallKinect` 도움말을 참고합니다.
- 3D 메시·포인트 클라우드 시각화 예제는 `Kinect3DDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/KinectDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/KinectDemo](https://psychtoolbox.org/docs/KinectDemo) · 확인: 2026-12-26 · 관련: [Kinect3DDemo](Kinect3DDemo.md), [PsychKinect](../PsychHardware/PsychKinect.md), [PsychKinectCore](../PsychHardware/PsychKinectCore.md)</sub>
