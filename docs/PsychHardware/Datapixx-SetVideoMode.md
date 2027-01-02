# Datapixx('SetVideoMode') — 비디오 처리 모드 설정

> 📘 원문 번역본: [Datapixx('SetVideoMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoMode.md)

Datapixx가 입력받은 디지털 DVI 데이터를 아날로그 VGA RGB로 변환하는 비디오 처리 모드를 선택합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoMode', 2);   % M16(16비트 모노크롬 + CLUT 오버레이) 모드
Datapixx('RegWrRd');
Datapixx('SetVideoMode', 0);   % 기본 C24(8비트 RGB 패스스루) 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 비디오 처리 모드 번호(`0`=C24, `1`=L48, `2`=M16, `3`=C48, `5`=L48D, `6`=M16D, `7`=C36D, `8`=RB24) | `0` |

## 주의할 점

- 주요 모드: `0`(C24: 8비트 RGB 그대로 통과), `1`(L48: RED[7:0]으로 256×16비트 RGB CLUT 인덱싱), `2`(M16: RED+GREEN 16비트 모노크롬 + BLUE CLUT 오버레이, BLUE=0일 때 모노크롬 투과), `3`(C48: 짝·홀수 픽셀 결합으로 가로 절반 해상도 16비트 RGB).
- 12~16비트 확장 모드: `5`(L48D: RED[7:4]+GREEN[7:4] CLUT 인덱스), `6`(M16D: RED[7:3]+GREEN[7:3]+BLUE[7:2] 16비트 모노크롬), `7`(C36D: 짝·홀수 픽셀 결합 가로 절반 12비트 RGB), `8`(RB24: 12비트 RED·BLUE 출력, GREEN=0 고정).
- CLUT를 쓰는 모드(`L48`, `M16`, `L48D`)는 `SetVideoClut`로 룩업 테이블을 함께 설정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoMode](https://psychtoolbox.org/docs/Datapixx-SetVideoMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetVideoGreyscaleMode')](Datapixx-SetVideoGreyscaleMode.md), [Datapixx('SetVideoHorizontalSplit')](Datapixx-SetVideoHorizontalSplit.md), [Datapixx('SetVideoVerticalStereo')](Datapixx-SetVideoVerticalStereo.md), [Datapixx('SetVideoClut')](Datapixx-SetVideoClut.md)</sub>
