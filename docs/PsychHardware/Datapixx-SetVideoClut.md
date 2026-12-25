# Datapixx('SetVideoClut') — 색상 룩업 테이블 전송

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoClut
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoClut', clut);`

256행 × 3열 색상 룩업 테이블을 Datapixx로 보내요.

세 열은 각각 빨간색, 초록색, 파란색 성분을 담아요. 데이터는 0~1 범위이고 Datapixx 16비트 비디오 DAC 값에 대응하는데, 0은 DAC 값 0에, 1은 DAC 값 65535에 대응해요. 색상 룩업 테이블은 Datapixx가 비디오 모드 LUT_48일 때, 그리고 비디오 모드 M16일 때 오버레이에 쓰여요. CLUT는 USB로 Datapixx에 전송되고, 다음 수직 귀선 구간(vertical blanking interval)에 하드웨어 CLUT로 복사돼요.

원문은 비디오 모드를 LUT_48로 적어요.
[역주] `SetVideoMode` 문서에서는 같은 계열 모드를 L48로 적어요. 두 표기가 같은 모드를 가리키는지는 미확인이에요.

같이 보기: `SetVideoMode`, `RegWrRdVideoSync`
