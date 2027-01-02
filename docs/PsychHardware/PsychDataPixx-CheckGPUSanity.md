# PsychDataPixx('CheckGPUSanity') — GPU 감마 테이블·인코더 온라인 검사

GPU 항등 감마 테이블(identity gamma table)과 DVI-D 디스플레이 인코더 상태를 온라인으로 검사하고, 감마 테이블 오류 수정 및 공간·시간 디더링 감지를 시도하는 내부 명령입니다.

## 자주 쓰는 예시

```matlab
rc = PsychDataPixx('CheckGPUSanity', window, 0);
if rc > 0
    warning('GPU 감마 테이블 또는 디더링 이상 감지 (rc=%d)', rc);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `window` | 검사할 온스크린 창 핸들 | 필수 |
| `xoffset` | 검사 패턴을 배치할 가로 오프셋(픽셀) | 필수 |
| `rc` *(반환)* | 완전 성공 시 `0`, 이상 감지 또는 실패 시 `0`보다 큰 값 | — |

## 주의할 점

- 주로 Psychtoolbox 내부에서 DataPixx 출력 무결성을 점검할 때 사용하는 내부 명령입니다.
- `rc > 0`이 반환되면 픽셀 동기화(PSYNC)나 고비트 심도 출력이 깨질 수 있으므로 GPU 감마 설정과 디더링 옵션을 점검합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('PerformPostWindowOpenSetup')](PsychDataPixx-PerformPostWindowOpenSetup.md), [PsychGPUTestAndTweakGammaTables](PsychGPUTestAndTweakGammaTables.md)</sub>
