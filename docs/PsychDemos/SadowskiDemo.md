# SadowskiDemo — 사도프스키 색 잔상 착시

- 원문: https://psychtoolbox.org/docs/SadowskiDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `SadowskiDemo([imgName])`이에요. 지정한 이미지 파일 `imgName`으로 사도프스키(Sadowski) 착시를 보여 주고, `imgName`을 생략하면 기본 이미지를 써요. 기본 이미지가 무엇인지는 원문에 없어 미확인이에요.

데모는 먼저 색 순응 이미지를 보여 줘요. 화면 가운데의 응시 십자가를 응시한 뒤 키를 누르면, 그레이스케일만 있는 검사 이미지를 보여 줘요. 아무 키나 누르면 순응 단계를 반복하고, ESCape 키를 누르면 데모를 끝내요. 왼쪽 방향키를 누르면 휘도 이미지 대신 흰색 검사 패치를 보여 줘요.

[역주] 원문은 문장 시작의 if를 소문자로 적고, will be show처럼 문법이 어긋난 표현을 써요. PsychDemos 목록 설명은 사도프스키 색 잔상 효과를 보여 준다고 적어요.

파일 위치는 `Psychtoolbox/PsychDemos/SadowskiDemo.m`이에요.
