# linux_blacklist_kinectvideo — Linux 표준 Kinect 비디오 드라이버 차단 파일

Linux 커널의 기본 Kinect 비디오 드라이버가 장치를 점유하지 않도록 차단하여 `PsychKinect()` 드라이버가 Microsoft Kinect에 직접 접근할 수 있게 하는 modprobe 블랙리스트 파일입니다.

## 자주 쓰는 예시

```bash
# Linux에서 표준 Kinect 비디오 드라이버 비활성화용 블랙리스트 복사
sudo cp PsychContributed/linux_blacklist_kinectvideo /etc/modprobe.d/blacklist-kinectvideo.conf
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(modprobe 설정 파일)* | 커널 모듈 블랙리스트 디렉터리에 복사해 적용하는 Linux 설정 파일 | — |

## 주의할 점

- 복사 후 커널 모듈 설정을 반영하려면 시스템을 재부팅하거나 관련 모듈을 언로드해야 합니다.
- 상세한 설치 절차와 배포판별 modprobe 디렉터리 경로는 MATLAB에서 `help InstallKinect`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [PsychKinect](../PsychHardware/PsychKinect.md), [Kinect-v16-WindowsDrivers.zip](Kinect-v16-WindowsDrivers.zip.md), [PsychContributed](PsychContributed.md)</sub>
