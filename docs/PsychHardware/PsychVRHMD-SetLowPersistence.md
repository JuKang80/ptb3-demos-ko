# PsychVRHMD('SetLowPersistence') — LowPersistence 모드 조회·전환

HMD 디스플레이의 잔상(motion blur)을 줄이는 LowPersistence 모드의 이전 설정을 반환하고 켜거나(`1`) 끄는(`0`) 명령입니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychVRHMD('SetLowPersistence', hmd, 1);  % LowPersistence 켜기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `enable` | `1`=켜기, `0`=끄기 | 현재 설정만 조회 |

## 주의할 점

- OpenXR 등 일부 최신 런타임 드라이버에서는 하위 호환용 무동작 명령일 수 있으므로 사용하는 하위 드라이버 문서를 함께 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychOpenXR('SetLowPersistence')](PsychOpenXR-SetLowPersistence.md), [PsychVRHMD('SetFastResponse')](PsychVRHMD-SetFastResponse.md)</sub>
