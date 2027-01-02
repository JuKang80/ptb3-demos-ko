# PsychOculusVR1('SetTimeWarp') — 타임워프 모드 설정 (하위 호환용)

`'TimeWarp'` 모드를 조회·전환하는 인터페이스이지만, `PsychOculusVR1`에서는 사용 중단(deprecated)된 하위 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOculusVR1('SetTimeWarp', hmd, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `enable` | `1`=켜기, `0`=끄기(하위 호환용, 무시됨) | 현재 설정만 조회 |
| `oldSetting` *(반환)* | 이전 설정값(호환용) | — |

## 주의할 점

- Oculus SDK 1.x 런타임에서는 컴포지터가 타임워프를 자체 관리하므로 이 명령은 하위 호환용으로만 존재하며 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR('SetTimeWarp')](PsychOculusVR-SetTimeWarp.md)</sub>
