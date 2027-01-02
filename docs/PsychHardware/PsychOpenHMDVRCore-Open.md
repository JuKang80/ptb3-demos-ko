# PsychOpenHMDVRCore('Open') — OpenHMD VR HMD 저수준 연결 열기

지정한 인덱스의 OpenHMD 장치(또는 에뮬레이션 HMD)에 저수준 연결을 열고, 핸들·모델명·패널 해상도·컨트롤러 정보를 반환합니다.

## 자주 쓰는 예시

```matlab
[openhmdPtr, modelName, panelX, panelY, ctrlTypes, ctrlFlags] = PsychOpenHMDVRCore('Open', 0);
PsychOpenHMDVRCore('Close', openhmdPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | HMD 장치 인덱스 (`0`부터 시작; `-1`=센서 입력 없는 디버깅용 에뮬레이션 HMD) | `0` (첫 감지 장치) |
| `openhmdPtr`, `modelName` *(반환)* | 열린 OpenHMD 핸들 / 장치 모델명 문자열 | — |
| `panelSizeX`, `panelSizeY` *(반환)* | 디스플레이 패널 가로·세로 해상도(픽셀) | — |
| `controllerTypes`, `controllerFlags` *(반환)* | 연결 컨트롤러 `OVR.ControllerType_XXX` 비트마스크 / 기능 비트마스크 (`+1`=회전, `+2`=위치, `+4`=햅틱) | — |

## 주의할 점

- 실제 HMD가 연결되어 있지 않아도 `deviceIndex=-1`로 에뮬레이션 장치를 열어 VR 렌더링 코드를 테스트·디버깅할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-Open](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-Open) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('GetCount')](PsychOpenHMDVRCore-GetCount.md), [PsychOpenHMDVRCore('Close')](PsychOpenHMDVRCore-Close.md)</sub>
