# IOPort('Write') / IOPort('Read') — 데이터 쓰기·읽기

- 원문: https://psychtoolbox.org/docs/IOPort-Write , https://psychtoolbox.org/docs/IOPort-Read
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[nwritten, when, errmsg, prewritetime, postwritetime, lastchecktime] = IOPort('Write', handle, data [, blocking=1]);
[data, when, errmsg] = IOPort('Read', handle [, blocking=0] [, amount]);
```

## Write

handle이 지정한 장치에 데이터를 써요. data는 uint8 벡터이거나 문자당 1바이트인 문자열이어야 하고, 행렬이면 열 우선 순서로 전송돼요.

blocking=0이면 막지 않고 바로 반환해 배경에서 전송해요. 기본값 1은 전송이 실제로 끝날 때까지 기다려요. blocking=2는 완료를 폴링하는 방식이라 일부 응용에서 지연이 줄 수 있고, blocking=3은 Linux 일부 하드웨어에서 더 적극적인 폴링을 써요. 원문은 이를 "agressive"라고 적어요.
[역주] aggressive의 철자 오타예요.

지원하지 않는 시스템에서는 2와 3이 표준 블로킹 쓰기로 처리돼요. 반환값 nwritten은 쓴 바이트 수, when은 쓰기 완료 타임스탬프(블로킹 모드에서만 의미 있음), errmsg는 오류 메시지예요. 원문은 "if something wen't wrong"이라고 적어요.
[역주] went의 철자 오타예요.

prewritetime, postwritetime, lastchecktime은 저수준 디버깅용 타임스탬프예요.

## Read

handle이 지정한 장치에서 데이터를 읽어요. data는 읽은 바이트의 행 벡터, when은 읽기 완료 수신 타임스탬프, errmsg는 오류가 있으면 설명 문자열이고 없으면 빈 문자열이에요. 원문은 "if any error occured"라고 적어요.
[역주] occurred의 철자 오타예요.

blocking 기본값 0이면 막지 않고 내부 입력 큐에 있는 만큼, amount를 지정하면 최대 그만큼만 반환해요. 데이터가 없으면 빈 행렬을 반환해요. blocking=1이면 amount를 반드시 지정해야 하고, 그만큼 데이터가 모일 때까지 기다려요. 그래도 설정된 시간 안에 데이터가 오지 않으면 반환하며, 오류 상황에서는 요청보다 적게 반환될 수 있어요.

원문 Read 페이지는 이 설정을 'ReadTimeout'이라고 부르고 OpenSerialPort 도움말을 보라고 해요.
[역주] OpenSerialPort 페이지에는 ReceiveTimeout으로 적혀 있어 이름이 서로 달라요. 어느 이름이 실제 설정명인지는 미확인이에요.

## 같이 보기
Write, OpenSerialPort, ConfigureSerialPort
