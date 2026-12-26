# CLUTMappingBugTest — 소프트웨어 CLUT 매핑 버그 테스트

- 원문: https://psychtoolbox.org/docs/CLUTMappingBugTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
CLUTMappingBugTest([CLUTMapLength=[256, 2048]])
```

`CLUTMapLength`는 테스트할 CLUT 길이예요. 합리적인 값은 256부터 2048까지이고, 현대 GPU에서는 8192까지, 2017년 최신 세대 하드웨어에서는 16384까지 동작할 수 있어요. 생략하면 256과 2048로 스스로 실행해요.

이 테스트는 Denis Pelli가 쓴 `CLUTMappingBug.m`에서 나왔고, 2017년 5월 PTB 릴리스에 있던 버그가 지금은 고쳐졌음을 확인하는 용도예요. 당시 버그는 부동소수점 색상(`FillRect` 인자)을 소프트웨어 CLUT 인덱스로 바꾸는 반올림 규칙이 바뀌어, 자극이 잘못된 CLUT 항목을 거쳐 표시되는 문제였어요.

프로그램은 CLUT에 회색 램프를 올리고 두 항목(rectEntry와 screenEntry)을 초록으로 둔 뒤, 화면 전체를 screenEntry 색으로, 작은 사각형을 rectEntry 색으로 채워요. 정상이면 둘 다 같은 초록으로 보여야 해요. 버그가 있을 때는 CLUT 길이가 길거나 항목 번호가 클 때 실패했고, 크기가 2048이면 항목 1에서도 실패했어요. 한 항목만 어긋나도 초록 항목이 둘뿐이라 실패가 눈에 띄게 드러나요.

원본 파일은 `Psychtoolbox/PsychTests/CLUTMappingBugTest.m`이에요.

[역주] 원문은 "and and", "clut" 소문자 표기를 써요. and 중복과 CLUT 대문자 표기의 차이예요.
