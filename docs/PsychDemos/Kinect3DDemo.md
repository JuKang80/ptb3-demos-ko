# Kinect3DDemo — Kinect 영상·깊이 데이터 3D 표시 데모

> 📘 원문 번역본: [Kinect3DDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/Kinect3DDemo.md)

USB에 연결된 Microsoft Kinect 센서에서 영상과 깊이(depth) 데이터를 캡처해 3D 메시 또는 포인트 클라우드로 표시하는 초기 프로토타입 데모입니다.

## 자주 쓰는 예시

```matlab
Kinect3DDemo;     % 단안 3D 표시(stereomode=0)로 Kinect 영상·깊이 데이터 보기
Kinect3DDemo(8);  % 적청 애너글리프 입체 렌더링(stereomode=8)으로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `stereomode` | `0`이면 단안 3D 표시, `0`보다 큰 값이면 Psychtoolbox 내장 입체 표시 알고리즘 활성화 | `0` |

## 주의할 점

- USB 버스에 연결된 Microsoft Kinect 장치와 드라이버 설정(`PsychKinect`, `PsychKinectCore`, `InstallKinect` 참고)이 필요하며, 입체 렌더링(`stereomode > 0`)은 초기 예비 단계라 동작이 불안정할 수 있습니다.
- 조작 키는 `a`/`z`(축소/확대), `좌/우 화살표`(수직축 회전), `위/아래 화살표`(수평축 회전), `Space`(실시간 3D 피드 일시정지/재개), `m`(메시↔포인트 클라우드 전환), `Esc`(종료)입니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/Kinect3DDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/Kinect3DDemo](https://psychtoolbox.org/docs/Kinect3DDemo) · 확인: 2026-12-26 · 관련: [KinectDemo](KinectDemo.md), [PsychKinect](../PsychHardware/PsychKinect.md), [PsychKinectCore](../PsychHardware/PsychKinectCore.md)</sub>
