# FindSerialPort — 시리얼 포트 찾기

- 원문: https://psychtoolbox.org/docs/FindSerialPort
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
PortNumber = FindSerialPort([PortString][, forIOPort=1][, dontFail=0])
```

입력 문자열에 해당하는 시리얼 포트 번호/이름을 찾아요. `PortString`을 생략하면 내장 기본 시리얼 포트 이름 목록으로 검색하고, 주면 이름이 맞는 포트를 찾아요.

`forIOPort` 플래그는 이제 의미가 없어 무시되고, 옛 코드와의 호환을 위해서만 남아 있어요. 반환값 PortNumber는 항상 IOPort 시리얼 드라이버에 쓸 수 있는 장치 문자열이에요.

기본 동작은 맞는 포트를 못 찾거나 여러 개가 걸려 모호하면 오류로 중단하는 거예요. `dontFail`을 1로 주면 오류 없이 계속 진행해요. 못 찾으면 빈 []를, 여러 개면 처음 찾은 포트를 반환해요.

PR-650 계열 광도계와 함께 쓰는 자세한 설명은 원본 소스 코드 주석을 보라고 안내해요.

[역주] 원문의 "intersting"은 interesting의 오타예요.
