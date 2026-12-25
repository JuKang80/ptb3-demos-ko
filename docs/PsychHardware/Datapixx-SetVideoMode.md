# Datapixx('SetVideoMode') — 비디오 처리 모드 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoMode
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoMode' [, mode=0]);`

Datapixx 비디오 처리 모드를 설정해요.

Datapixx는 디지털 DVI 데이터를 입력받아 아날로그 비디오를 출력해요. 비디오 `mode`는 디지털 데이터를 아날로그 RGB로 어떻게 변환할지를 정해요. `mode`는 다음 값 중 하나를 취할 수 있어요.

- 0: C24, DVI 8비트 RGB에서 VGA RGB로 그대로 통과시켜요.
- 1: L48, DVI RED[7:0]을 256개 항목의 16비트 RGB 색상 룩업 테이블 인덱스로 써요.
- 2: M16, DVI RED[7:0]과 GREEN[7:0]을 이어 붙여 VGA 16비트 값을 만들고 세 RGB 성분 모두에 보내요. 이 모드에는 파란 성분으로 인덱싱하는 256개 항목의 색상 룩업 테이블 오버레이도 들어 있어요. 파란 성분을 0으로 설정하면 16비트 모노크롬 데이터가 비쳐 보여요.
- 3: C48, 짝수/홀수 픽셀 RED/GREEN/BLUE[7:0]을 이어 붙여 수평 해상도의 절반으로 16비트 RGB 성분을 만들어요.
- 5: L48D, DVI RED[7:4]와 GREEN[7:4]를 이어 붙여 256개 항목의 16비트 RGB 색상 룩업 테이블에 대한 8비트 인덱스를 만들어요.
- 6: M16D, DVI RED[7:3], GREEN[7:3], BLUE[7:2]를 이어 붙여 VGA 16비트 값을 만들고 세 RGB 성분 모두에 보내요.
- 7: C36D, 짝수/홀수 픽셀 RED/GREEN/BLUE[7:2]를 이어 붙여 수평 해상도의 절반으로 12비트 RGB 성분을 만들어요.
- 8: RB24, DVI RED[7:0]과 GREEN[7:4]를 이어 붙여 12비트 RED 값을 만들고, DVI BLUE[7:0]과 GREEN[3:0]을 이어 붙여 12비트 BLUE 값을 만들며, GREEN은 0으로 강제해요.

원문 목록에는 모드 4가 없어요. 모드 4의 의미는 미확인이에요.

같이 보기: `SetVideoGreyscaleMode`, `SetVideoHorizontalSplit`, `SetVideoVerticalStereo`, `SetVideoClut`
