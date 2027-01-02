# nvstusb-extractfw — Linux용 NVIDIA 3D Vision 펌웨어 추출 도구

Linux에서 NVIDIA 3D Vision(NVision) 스테레오 키트를 구동하는 데 필요한 펌웨어 파일(`nvstusb.fw`)을 Windows용 NVIDIA 스테레오 드라이버에서 추출하는 명령행 도구입니다.

## 자주 쓰는 예시

```bash
# Linux 터미널에서 Windows NVIDIA 드라이버 경로를 지정해 nvstusb.fw 추출
./PsychHardware/nvstusb-extractfw /path/to/windows/nvidia/nvstusb.sys
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `driverFile` | Windows용 NVIDIA 스테레오 드라이버 파일 경로(`nvstusb.fw` 추출 대상) | 필수 |

## 주의할 점

- 펌웨어 추출을 위해 설치된 Microsoft Windows용 NVIDIA 스테레오 드라이버 파일과 NVIDIA 그래픽 카드가 필요하며, 상세 설정은 MATLAB에서 `help NVision3D`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-25 · 관련: [XOrgConfCreator](XOrgConfCreator.md), [XOrgConfSelector](XOrgConfSelector.md)</sub>
