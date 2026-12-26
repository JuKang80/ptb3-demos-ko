# BitsPlusEncodeClutRow — CLUT를 이미지 행으로 인코딩

- 원문: https://psychtoolbox.org/docs/BitsPlusEncodeClutRow
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
bitsPlusClutRow = BitsPlusEncodeClutRow(theClut)
```

Cambridge Research Systems BITS++ 14비트 비디오 DAC용 함수예요. 원하는 CLUT(color look up table) 내용을 받아, 이미지의 첫 줄(또는 마지막 줄)에 넣을 수 있게 인코딩해요. BITS++가 "unlock" 코드를 감지해 CLUT 데이터를 256개 항목, 3채널, 14비트 CLUT로 옮겨요.
