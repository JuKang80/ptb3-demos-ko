# HoritaTitler — HORITA SCT-50 비디오 자막기 제어

- 원문: https://psychtoolbox.org/docs/HoritaTitler
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (명령 목록 전체 포함)

```matlab
HoritaTitler(command [, arg1, arg2, ...])
```

HORITA SCT-50 비디오 자막기(타이틀러)와 호환 장치에 시리얼 포트로 연결해 명령을 실행해요. 명령은 SCT-50 사용 설명서를 따릅니다.

## 연결·주소

- `Open` [, serialPort] [, HORITAaddress]: 가장 먼저 호출해야 해요. 시리얼 포트를 열어 통신을 시작해요. 포트를 생략하면 기본값은 Windows 'COM4', macOS '/dev/tty.KeySerial1', Linux '/dev/ttyS0'예요. FindSerialPort로 포트를 자동으로 찾는 데 도움을 받을 수 있어요. 기본 주소는 '02'예요.
- `Close`: 시리얼 연결을 닫아요.
- `SetAddress`, HORITAaddress: 대상 장치 주소를 바꿔요. 데이지체인으로 연결된 여러 장치 중 하나를 고를 때 써요. 유효 주소는 '00'~'99', 기본값 '02'이고, '00'은 연결된 모든 장치에 동시 실행을 지시하는 브로드캐스트 주소예요.
- `DeleteSerial`: 모든 시리얼 포트를 닫아요. 이전 연결이 남아 있을 수 있으니 초기화 전에 먼저 실행하면 좋아요.

## 텍스트 쓰기

화면은 9행 20열, 위치 번호는 001(왼쪽 위)부터 180(오른쪽 아래)까지예요.

- `Write` [, text, row, column]: 지정 위치에 텍스트를 써요. 자동으로 대문자로 바뀌고, 행·열을 생략하면 1행 1열이에요. 텍스트를 생략하면 빈칸이 들어가고, 한 행에 안 들어가면 잘려요. 숫자도 쓸 수 있는데 double을 mat2str로 문자열로 바꿔 써요.
- `WriteCont` [, text 또는 number]: 현재 커서 위치에 이어서 써요. 생략하면 빈칸이 들어가요.
- `Clear`: 화면을 지워요(100ms 필요).
- `ClearLine` [, row]: 지정 행을 지워요. 생략하면 첫 행이에요. 행은 9 이하예요.
- `Reset`: 자막기를 초기화해요(300ms 필요). 모든 변수 데이터가 기본값으로 돌아가요.
- `BackgroundOn` / `BackgroundOff`: 텍스트 배경을 켜고 꺼요.
- `TextWhite`: 텍스트를 흰색으로 해요.

## 시간·날짜 표시

- `TimeOn` / `TimeOff`: 시간 표시를 켜고 꺼요.
- `TimeSet` [, hour, minute, second]: 시간을 정해요. 각 값은 2자리여야 하고, 생략하면 MATLAB clock 함수 기준이에요.
- `TimePosit` [, row, column, hour, minute, second]: 시간을 정해 지정 위치에 놓아요. 먼저 시간 표시를 켜 둬야 해요.
- `TimeFormat` [, format]: 시간 표시 형식을 정해요. 형식은 36가지, 기본값은 'hh:mm:ss AM'(형식 '05')이에요. '02'는 hh:mm:ss, '03'은 hh:mm:ss.ms예요.
- `DateOn` / `DateOff`: 날짜 표시를 켜고 꺼요.
- `DateSet` [, day, month, year]: 날짜를 정해요. 각 값은 2자리여야 하고, 생략하면 MATLAB clock 기준이에요.
- `DatePosit` [, row, column, day, month, year]: 날짜를 정해 지정 위치에 놓아요. 먼저 날짜 표시를 켜 둬야 해요.
- `DateFormat` [, format]: 날짜 표시 형식을 정해요. 형식은 60가지, 기본값은 'dd/mo/yy'(형식 '10', 예: 23/06/17)예요. '11'은 23/JUN/17, '59'는 23JUN17로 표시해요.

[역주] 원문에 오타가 몇 개 있어요. "ommitted"는 omitted, "colum"은 column, "porition"은 position의 오타예요. 또 검은색 텍스트 명령이 `TextWhite`로 중복 표기돼 있는데(설명만 "Sets the text to black"), 실제 명령 이름은 원문만으로 미확인이에요. DateSet 설명의 "the time is set"은 날짜를 정하는 맥락이라 date의 오기로 보여요.
