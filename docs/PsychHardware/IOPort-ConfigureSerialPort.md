# IOPort('ConfigureSerialPort') — 시리얼 포트 (재)설정

- 원문: https://psychtoolbox.org/docs/IOPort-ConfigureSerialPort
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
IOPort('ConfigureSerialPort', handle, configString);
```

handle로 지정한 시리얼 포트 장치를 (다시) 설정해요.

configString은 공백 같은 구분자로 나눈 paramName=paramValue 쌍의 문자열이에요. 특정 시리얼 포트 파라미터 paramName에 값 paramValue를 지정해요. 모든 파라미터가 모든 운영체제에서 지원되지는 않고, 모든 설정에는 합리적인 기본값이 있어요. 특정 운영체제가 모르는 설정은 무시돼요.

가능한 설정 목록은 'OpenSerialPort' 도움말을 보라고 안내해요. 이 문서 자체에는 파라미터 목록이 없어요.

## 같이 보기
'OpenSerialPort'
