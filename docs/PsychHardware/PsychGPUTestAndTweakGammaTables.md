# PsychGPUTestAndTweakGammaTables — GPU 감마 테이블 검사·조정

- 원문: https://psychtoolbox.org/docs/PsychGPUTestAndTweakGammaTables
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

GPU 하드웨어 감마 테이블을 검사하고 조정하는 도우미 함수예요. CRS Bits#이나 VPixx DataPixx/ViewPixx/ProPixx 같은 고정밀 디스플레이 장치는 프레임버퍼 픽셀 데이터가 GPU나 중간 인코더 회로의 간섭 없이 영상 출력으로 그대로 통과(identity passthrough)해야 하는데, 이 함수가 그걸 돕는 역할이에요.

LoadIdentityClut 같은 함수를 보완해서, 그 함수만으로는 고칠 수 없을 만큼 깨진 GPU를 영상 신호 실측으로 다루려 해요. 특수 디스플레이 출력 하드웨어용 툴박스가 호출하며, 그 하드웨어의 전용 함수를 되불러 매개변수 조정과 측정을 반복하는 피드백 루프를 돌려 감마 테이블을 최적화해요. 예컨대 PsychDatapixx와 BitsPlusPlus의 'GPUEncoderTest'/'CheckGPUSanity' 기능이 이 루틴을 써요.

- 입력(필수): `win`은 외부 고정밀 디스플레이로 나가는 온스크린 창 핸들, `deviceType`은 장치 종류(0 = VPixx Data-/View-/Pro-Pixx, 1 = CRS Bits#), `injectFault`는 1이면 조정 절차를 시험하려고 일부러 살짝 잘못된 LUT를 설정하고 0이면 그러지 않아요.
- 출력: 성공하면 0, 실패하면 1이에요.
