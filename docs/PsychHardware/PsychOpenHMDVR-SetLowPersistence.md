# PsychOpenHMDVR('SetLowPersistence') — 저잔상 모드 설정 (호환용 무동작)

`'LowPersistence'` 모드를 조회·전환하는 인터페이스이지만, 현재 `PsychOpenHMDVR`에서는 구현되지 않아 아무 동작도 하지 않습니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOpenHMDVR('SetLowPersistence', hmd, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `enable` | `1`=켜기, `0`=끄기(현재 미지원) | 현재 설정만 조회 |
| `oldSetting` *(반환)* | 이전 `'LowPersistence'` 설정값 | — |

## 주의할 점

- `PsychOpenHMDVR`에서는 현재 지원되지 않으며 다른 VR 드라이버와의 인터페이스 호환용으로 유지됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVRCore('SetLowPersistence')](PsychOpenHMDVRCore-SetLowPersistence.md)</sub>
