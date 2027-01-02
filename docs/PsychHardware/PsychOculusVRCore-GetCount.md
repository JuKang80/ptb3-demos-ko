# PsychOculusVRCore('GetCount') — 연결된 Oculus HMD 개수 조회

> 📘 원문 번역본: [PsychOculusVRCore('GetCount') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-GetCount.md)

현재 시스템에 연결되어 감지된 Oculus HMD 장치의 총 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
numHMDs = PsychOculusVRCore('GetCount');
if numHMDs > 0
    oculusPtr = PsychOculusVRCore('Open', 0);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| 없음 | 별도 입력 인자 없음 | — |
| `numHMDs` *(반환)* | 연결된 HMD 수 (`-1`=런타임 또는 VR 서버 초기화 실패) | — |

## 주의할 점

- 반환값이 `-1`이면 Oculus 런타임 또는 백그라운드 VR 서버 연결에 실패한 상태이므로 장치 열기 전에 원인을 확인해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-GetCount](https://psychtoolbox.org/docs/PsychOculusVRCore-GetCount) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('Open')](PsychOculusVRCore-Open.md)</sub>
