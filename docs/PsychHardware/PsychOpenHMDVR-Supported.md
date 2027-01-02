# PsychOpenHMDVR('Supported') — OpenHMD 드라이버 동작 가능 여부 확인

OpenHMD 런타임 라이브러리가 정상 설치·초기화되어 `PsychOpenHMDVR` 드라이버를 사용할 수 있는지 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
if PsychOpenHMDVR('Supported')
    hmd = PsychOpenHMDVR('AutoSetupHMD', 'Tracked3DVR');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| 없음 | 별도 입력 인자 없음 | — |
| `isSupported` *(반환)* | OpenHMD 런타임 초기화 성공 시 `1`, 실패 또는 미설치 시 `0` | — |

## 주의할 점

- 필요한 OpenHMD 런타임 공유 라이브러리가 시스템에 설치되어 있지 않으면 `0`을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('AutoSetupHMD')](PsychOpenHMDVR-AutoSetupHMD.md), [PsychOpenHMDVRCore('GetCount')](PsychOpenHMDVRCore-GetCount.md)</sub>
