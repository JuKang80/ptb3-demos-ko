# BitsPlusEncodeClutRow — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusEncodeClutRow
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusEncodeClutRow — Bits++ CLUT 데이터를 이미지 행으로 인코딩](../../docs/PsychHardware/BitsPlusEncodeClutRow.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox

```matlab
bitsPlusClutRow = BitsPlusEncodeClutRow(theClut)
```

Cambridge Research Systems BITS++ 14비트 비디오 DAC용 함수입니다.

`BitsPlusEncodeClutRow`는 원하는 CLUT(color look up table) 내용을 입력받아 이미지의 첫 번째(또는 마지막) 행에 삽입할 수 있도록 인코딩합니다. BITS++ 장치는 `"unlock"` 코드를 감지하고 해당 CLUT 데이터를 256개 항목, 3채널, 14비트 CLUT로 전송합니다.

```matlab
web https://www.crsltd.com/
```

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusEncodeClutRow.m`
