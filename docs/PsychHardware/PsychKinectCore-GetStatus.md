# PsychKinectCore('GetStatus') — Kinect 현재 상태 구조체 조회

> 📘 원문 번역본: [PsychKinectCore('GetStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-GetStatus.md)

지정한 Microsoft Kinect 장치의 현재 상태 정보를 구조체로 반환하도록 예약된 명령입니다.

## 자주 쓰는 예시

```matlab
status = PsychKinect('GetStatus', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | `PsychKinect('Open')`으로 얻은 Kinect 장치 핸들 | 필수 |
| `status` *(반환)* | 장치 상태 반환값(현재 미완성 구현) | — |

## 주의할 점

- 공식 문서에 따르면 이 명령은 아직 완전히 구현되지 않았으며, 실제 상태 구조체 대신 콘솔에 디버그 출력만 표시합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-GetStatus](https://psychtoolbox.org/docs/PsychKinectCore-GetStatus) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('Open')](PsychKinectCore-Open.md), [PsychKinectCore('GrabFrame')](PsychKinectCore-GrabFrame.md)</sub>
