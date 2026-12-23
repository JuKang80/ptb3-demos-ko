# IOPort('Purge') — 읽기·쓰기 대기 데이터 버리기

- 원문: https://psychtoolbox.org/docs/IOPort-Purge
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
IOPort('Purge', handle);
```

handle로 지정한 장치에서 읽거나 쓰려고 대기 중인 데이터를 모두 버려요(purge). 아직 읽지 않은 데이터와 아직 쓰지 않은 데이터가 모두 폐기돼요. 전송 완료를 기다리는 'Flush'와 반대 방향이에요.

## 같이 보기
'Flush'
