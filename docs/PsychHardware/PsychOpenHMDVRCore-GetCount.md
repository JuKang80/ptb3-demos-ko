# PsychOpenHMDVRCore('GetCount') — 연결된 OpenHMD 장치 개수 조회

현재 시스템에 연결되어 감지된 OpenHMD 지원 VR HMD의 총 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
numHMDs = PsychOpenHMDVRCore('GetCount');
if numHMDs > 0
    openhmdPtr = PsychOpenHMDVRCore('Open', 0);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| 없음 | 별도 입력 인자 없음 | — |
| `numHMDs` *(반환)* | 연결된 HMD 수 (`-1`=OpenHMD 런타임 초기화 실패) | — |

## 주의할 점

- 반환값이 `-1`이면 OpenHMD 런타임 라이브러리 초기화에 실패한 상태입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-GetCount](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetCount) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('Open')](PsychOpenHMDVRCore-Open.md)</sub>
