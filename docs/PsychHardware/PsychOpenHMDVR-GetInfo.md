# PsychOpenHMDVR('GetInfo') — OpenHMD 장치 정보 구조체 조회

열려 있는 OpenHMD 장치의 핸들, 드라이버, 모델명 및 눈별 자세 지원 여부 등 메타데이터 구조체를 반환합니다.

## 자주 쓰는 예시

```matlab
info = PsychOpenHMDVR('GetInfo', hmd);
fprintf('Model: %s (separateEyePoses=%d)\n', info.modelName, info.separateEyePosesSupported);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `info` *(반환)* | `handle`, `driver`, `type`, `modelName`, `separateEyePosesSupported` 등을 담은 구조체 | — |

## 주의할 점

- 장기 호환이 보장되는 표준 필드는 `handle`, `driver`(`@PsychOpenHMDVR`), `type`(`'OpenHMD'`), `modelName`, `separateEyePosesSupported`(이 드라이버에서는 항상 `0`)입니다.
- `separateEyePosesSupported`가 `0`이므로 `GetEyePose` 호출을 생략하고 `PrepareRender`만 사용하는 편이 효율적입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('GetEyePose')](PsychOpenHMDVR-GetEyePose.md), [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md)</sub>
