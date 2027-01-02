# PsychGPUTestAndTweakGammaTables — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychGPUTestAndTweakGammaTables
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychGPUTestAndTweakGammaTables — GPU 감마 테이블 검사·자동 조정](../../docs/PsychHardware/PsychGPUTestAndTweakGammaTables.md)

---

##### > Psychtoolbox > PsychHardware

`PsychGPUTestAndTweakGammaTables` — GPU 하드웨어 감마 테이블을 테스트하고 미세 조정(tweak)합니다.

이 함수는 CRS의 Bits#나 VPixx의 DataPixx/ViewPixx/ProPixx처럼, GPU나 기타 중간 인코더 회로의 간섭 없이 프레임버퍼 픽셀 데이터를 비디오 출력으로 그대로 통과시키는 항등 통과(identity passthrough)가 필요한 고정밀 디스플레이 장치용 헬퍼 함수입니다.

이 함수는 `LoadIdentityClut` 같은 함수를 보완하여, 실제 비디오 신호 측정 없이는 해당 함수만으로 해결할 수 없을 정도로 결함이 심한 GPU에 대처하려고 시도합니다. 특수 디스플레이 출력 하드웨어용 툴박스에서 이 함수를 호출하며, 이 함수는 해당 하드웨어 고유의 함수를 다시 콜백하여 매개변수 조정과 측정을 반복하는 피드백 루프를 실행함으로써, 다른 하드웨어 독립적 조치가 실패한 뒤에도 최적의 픽셀 통과를 위해 감마 테이블을 최적화합니다.

예를 들어, 이 루틴은 `PsychDatapixx` 및 `BitsPlusPlus` 함수의 `'GPUEncoderTest'` / `'CheckGPUSanity'` 기능에서 사용됩니다.

### 입력 매개변수 (필수)

- `'win'`: 외부 고정밀 디스플레이 장치로 출력하는 온스크린 창(onscreen window)의 창 핸들.
- `'deviceType'`: 장치 유형.
  - `0`: VPixx Inc. Data-/View-/Pro-Pixx
  - `1`: CRS Bits#
- `'injectFault'`:
  - `1`: 신호를 교란시켜 조정 절차를 테스트할 수 있도록 약간 잘못된 LUT를 의도적으로 설정합니다.
  - `0`: 의도적인 오류를 주입하지 않습니다.

### 반환값

성공 시 `0`, 실패 시 `1`을 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/PsychGPUTestAndTweakGammaTables.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/PsychGPUTestAndTweakGammaTables.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/PsychGPUTestAndTweakGammaTables.m))
