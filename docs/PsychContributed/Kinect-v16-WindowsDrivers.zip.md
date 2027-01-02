# Kinect-v16-WindowsDrivers.zip — Windows용 Kinect 드라이버 묶음

Microsoft Windows 환경에서 Microsoft Xbox Kinect 장치를 `PsychKinect`로 사용하기 위해 필요한 드라이버와 설치 프로그램을 묶어 둔 압축 파일입니다.

## 자주 쓰는 예시

```matlab
% Windows에서 Kinect 드라이버 설치 절차 확인
help PsychKinect;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(설치 압축 파일)* | `PsychContributed` 폴더에 포함된 Windows용 Kinect v1.6 드라이버 패키지 | — |

## 주의할 점

- 대응하는 소스 코드는 Psychtoolbox 소스 배포본의 `PsychSourceGL/Cohorts/Kinect-v16-withsource.zip`에 포함되어 있습니다.
- Windows 전용 드라이버 묶음이며, Linux에서는 대신 `linux_blacklist_kinectvideo` 설정과 `libfreenect` 구성을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [PsychKinect](../PsychHardware/PsychKinect.md), [linux_blacklist_kinectvideo](linux_blacklist_kinectvideo.md), [PsychContributed](PsychContributed.md)</sub>
