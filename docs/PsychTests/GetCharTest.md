# GetCharTest — GetChar 테스트

- 원문: https://psychtoolbox.org/docs/GetCharTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
GetCharTest([startAt])
```

Psychtoolbox 함수 GetChar를 테스트해요. OS X처럼 GetCharTest가 하위 테스트로 나뉜 플랫폼에서는, `startAt`가 허용 범위 안에 있으면 그 하위 테스트부터 시작해요. 그렇지 않으면 인자를 무시하고 첫 하위 테스트부터 시작해요.

GetChar가 실패할 법한 방식을 테스트하고, CharAvail·ListenChar·FlushEvents 같은 문자 이벤트 관련 함수도 함께 테스트해요.
