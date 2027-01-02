# PsychDataPixx('PsyncTimeoutFrames') — PSYNC 인식 타임아웃 조회·설정

DataPixx 장치가 비디오 스트림에서 PSYNC 마커 토큰을 기다리는 최대 대기 시간(비디오 주사율 주기 수)을 조회하거나 설정합니다.

## 자주 쓰는 예시

```matlab
oldTimeout = PsychDataPixx('PsyncTimeoutFrames', 600);   % 600 프레임으로 제한
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `timeoutFrames` | PSYNC 대기 타임아웃(`1`~`65535` 비디오 주사율 주기; 기본값 약 5분 상당) | 현재 타임아웃 조회만 수행 |
| `oldtimeout` *(반환)* | 변경 전 타임아웃(비디오 프레임 주기 수) | — |

## 주의할 점

- 지정한 프레임 수 안에 PSYNC 토큰이 도착하지 않으면 장치 멈춤(hang)을 막기 위해 토큰을 받은 것처럼 처리를 이어 갑니다.
- 기본값(약 5분)은 충분히 넉넉하므로 특수한 디버깅이나 빠른 타임아웃 복구가 필요할 때만 변경합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('RequestPsyncedUpdate')](PsychDataPixx-RequestPsyncedUpdate.md), [PsychDataPixx('ExecuteAtFlipCount')](PsychDataPixx-ExecuteAtFlipCount.md)</sub>
