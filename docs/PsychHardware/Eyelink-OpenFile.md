# Eyelink('OpenFile') — 트래커 컴퓨터에 EDF 파일 열기

- 원문: https://psychtoolbox.org/docs/Eyelink-OpenFile
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[status =] Eyelink('OpenFile', filename [, dontOpenExisting=0])
```

트래커 컴퓨터에 EDF 파일 `filename`을 열고, 기존에 열려 있던 파일은 닫아요. 같은 이름의 파일이 이미 있으면 덮어써요.

선택 플래그 `dontOpenExisting`은 하위 호환용으로만 있고, 스크립트에서 쓰거나 의존하지 말라고 경고하기 위한 것이에요. 의도대로 동작한 적이 한 번도 없었기 때문이에요. 지금 이 플래그를 0이 아닌 값으로 설정하면 데이터 손실을 막기 위해 Eyelink가 오류 메시지와 함께 중단해요. 원래 의도는 파일이 없을 때만 열고(즉 만들고), 이미 있으면 오류로 중단하는 것이었어요. SR-Research 측의 권위 있는 피드백에 따르면 이 기능은 동작한 적이 없고 현재 구현도 불가능해요.

반환값은 성공하면 0, 아니면 오류 코드예요.

[역주] 원문 "functionality.Returns"는 마침표 뒤 공백이 빠진 오타로 보여요. 원문 끝의 같이 보기 목록은 확인한 범위에서 비어 있어 미확인이에요.
