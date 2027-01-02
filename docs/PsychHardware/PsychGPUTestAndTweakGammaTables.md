# PsychGPUTestAndTweakGammaTables — GPU 감마 테이블 검사·자동 조정

> 📘 원문 번역본: [PsychGPUTestAndTweakGammaTables — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychGPUTestAndTweakGammaTables.md)

CRS Bits#이나 VPixx DataPixx/ViewPixx/ProPixx 같은 고정밀 디스플레이 장치에서 프레임버퍼 픽셀이 변형 없이 그대로 통과(identity passthrough)하도록 GPU 감마 테이블을 실측·최적화합니다.

## 자주 쓰는 예시

```matlab
failed = PsychGPUTestAndTweakGammaTables(window, 0, 0);   % VPixx 장치 검사·조정
if failed
    warning('GPU 항등 감마 테이블 보정 실패');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 외부 고정밀 디스플레이에 연결된 온스크린 창 핸들 | 필수 |
| `deviceType` | 대상 장치 종류(`0`=VPixx DataPixx/ViewPixx/ProPixx, `1`=CRS Bits#) | 필수 |
| `injectFault` | `1`이면 조정 루틴 검증을 위해 의도적으로 미세한 LUT 오류를 주입, `0`이면 정상 검사 | 필수 |
| `status` *(반환)* | 성공 시 `0`, 실패 시 `1` | — |

## 주의할 점

- `LoadIdentityClut`만으로 해결되지 않는 GPU·인코더 오차를 하드웨어 영상 신호 실측 피드백 루프로 보완합니다.
- 일반적으로 사용자가 직접 호출하기보다 `PsychDataPixx('CheckGPUSanity')`나 `BitsPlusPlus('GPUEncoderTest')` 내부에서 자동으로 호출됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychGPUTestAndTweakGammaTables](https://psychtoolbox.org/docs/PsychGPUTestAndTweakGammaTables) · 확인: 2026-12-23 · 관련: [PsychDataPixx('CheckGPUSanity')](PsychDataPixx-CheckGPUSanity.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md), [PsychGPURasterizerOffsets](PsychGPURasterizerOffsets.md)</sub>
