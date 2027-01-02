# Datapixx('SetVideoClut') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoClut
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoClut') — 색상 룩업 테이블(CLUT) 전송](../../docs/PsychHardware/Datapixx-SetVideoClut.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoClut', clut);
```

256행 × 3열 색상 룩업 테이블(CLUT)을 Datapixx로 전송합니다. 세 열은 각각 빨강(red), 초록(green), 파랑(blue) 성분을 담습니다. 데이터는 `0`–`1` 범위이며 Datapixx의 16비트 비디오 DAC 값으로 매핑되어, `0`은 DAC 값 `0`에, `1`은 DAC 값 `65535`에 매핑됩니다. 색상 룩업 테이블은 Datapixx가 `LUT_48` 비디오 모드일 때 사용되며, `M16` 비디오 모드에서는 오버레이(overlay)에 사용됩니다. CLUT은 USB를 통해 Datapixx로 전송되며, 다음 수직 귀선 기간(vertical blanking interval) 동안 하드웨어 CLUT으로 복사됩니다.

### 관련 항목 (See also)

`SetVideoMode`, `RegWrRdVideoSync`
