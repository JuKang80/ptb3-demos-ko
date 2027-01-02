# PsychOpenXRCore('GetCount') — 연결된 XR 장치 수 조회

현재 시스템에 연결된 OpenXR 장치 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
numDevices = PsychOpenXRCore('GetCount');
if numDevices < 1
    error('사용 가능한 OpenXR 장치가 없습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numDevices` *(반환)* | 연결된 XR 장치 개수(런타임·서버 초기화 실패 시 `-1`) | — |

## 주의할 점

- 반환값이 `0`이면 런타임은 초기화됐으나 연결된 장치가 없는 상태이고, `-1`이면 OpenXR 런타임이나 서버 자체를 초기화하지 못한 상태입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-GetCount](https://psychtoolbox.org/docs/PsychOpenXRCore-GetCount) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Open')](PsychOpenXRCore-Open.md)</sub>
