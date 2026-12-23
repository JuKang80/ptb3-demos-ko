# IOPort('Flush') — 쓰기 대기 데이터 비우기

- 원문: https://psychtoolbox.org/docs/IOPort-Flush
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
IOPort('Flush', handle);
```

handle로 지정한 장치에 쓰려고 대기 중인 데이터를 모두 내보내고(flush), 쓰기가 완전히 끝날 때까지 기다려요. 버리는 게 아니라 전송 완료를 보장하는 쪽이에요.

원문의 같이 보기는 'Flush'로 자기 자신을 가리켜요.
[역주] 'Purge' 쪽 같이 보기가 'Flush'인 것과 달리, 이 페이지는 자기 참조라 다른 명령 안내로는 쓸 수 없어요.

## 같이 보기
'Flush' (원문 표기 그대로)
