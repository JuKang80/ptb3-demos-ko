# Datapixx('SetVideoMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoMode') — 비디오 처리 모드 설정](../../docs/PsychHardware/Datapixx-SetVideoMode.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoMode' [, mode=0]);
```

Datapixx의 비디오 처리 모드를 설정합니다.

Datapixx는 디지털 DVI 데이터를 입력받아 아날로그 비디오를 출력합니다. 비디오 `mode`는 디지털 데이터가 아날로그 RGB로 어떻게 변환되는지를 결정합니다. `mode`는 다음 값 중 하나를 가질 수 있습니다.

- `0`: `C24`, DVI 8비트 RGB에서 VGA RGB로의 직접 통과(straight passthrough)입니다.
- `1`: `L48`, DVI `RED[7:0]`이 256개 항목의 16비트 RGB 색상 룩업 테이블(CLUT) 인덱스로 사용됩니다.
- `2`: `M16`, DVI `RED[7:0]`과 `GREEN[7:0]`이 연결(concatenate)되어 세 RGB 성분 모두로 전송되는 VGA 16비트 값을 형성합니다. 이 모드에는 파랑(blue) 성분으로 인덱싱되는 256개 항목의 색상 룩업 테이블 오버레이(overlay)도 포함됩니다. 16비트 단색(monochrome) 데이터가 비쳐 보이도록 하려면 파랑 성분을 `0`으로 설정하십시오.
- `3`: `C48`, 짝수/홀수 픽셀의 `RED`/`GREEN`/`BLUE[7:0]`이 연결되어 수평 해상도의 절반에서 16비트 RGB 성분을 생성합니다.
- `5`: `L48D`, DVI `RED[7:4]`와 `GREEN[7:4]`가 연결되어 256개 항목의 16비트 RGB 색상 룩업 테이블에 대한 8비트 인덱스를 형성합니다.
- `6`: `M16D`, DVI `RED[7:3]`, `GREEN[7:3]`, `BLUE[7:2]`가 연결되어 세 RGB 성분 모두로 전송되는 VGA 16비트 값을 형성합니다.
- `7`: `C36D`, 짝수/홀수 픽셀의 `RED`/`GREEN`/`BLUE[7:2]`가 연결되어 수평 해상도의 절반에서 12비트 RGB 성분을 생성합니다.
- `8`: `RB24`, DVI `RED[7:0]`과 `GREEN[7:4]`가 연결되어 12비트 `RED` 값을 형성하고, DVI `BLUE[7:0]`과 `GREEN[3:0]`이 연결되어 12비트 `BLUE` 값을 형성하며, `GREEN`은 강제로 `0`이 됩니다.

### 관련 항목 (See also)

`SetVideoGreyscaleMode`, `SetVideoHorizontalSplit`, `SetVideoVerticalStereo`, `SetVideoClut`
