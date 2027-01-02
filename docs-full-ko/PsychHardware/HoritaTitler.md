# HoritaTitler — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/HoritaTitler
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [HoritaTitler — HORITA SCT-50 비디오 자막기 시리얼 제어](../../docs/PsychHardware/HoritaTitler.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
HoritaTitler(command [, arg1, arg2, ...])
```

이 함수는 HORITA SCT-50 비디오 자막기(video titler) 및 호환 장치와 시리얼 포트 연결을 수립하고 여러 명령을 수행합니다. 모든 명령은 HORITA SCT-50 비디오 자막기 사용자 매뉴얼(`https://horita.com/`)을 기반으로 합니다.

### 명령 (Commands)

#### `HoritaTitler('Open' [, 'serialPort'][, 'HORITAaddress'])`

##### 이 함수를 가장 먼저 호출해야 합니다!!

HORITA와의 통신을 수립하는 시리얼 포트를 초기화하고 엽니다. `serialPort` 또는 `HORITAaddress`를 생략하거나 빈 값으로 두면, 기본 포트는 MS-Windows에서 `'COM4'`, Apple macOS에서 `'/dev/tty.KeySerial1'`, GNU/Linux에서 `'/dev/ttyS0'`입니다. Psychtoolbox의 `FindSerialPort()` 함수를 사용하면 연결된 시리얼 포트 장치를 자동으로 찾는 데 도움이 됩니다.

기본 `HORITAaddress`는 `'02'`입니다.

#### `HoritaTitler('Close')`

HORITA와의 시리얼 연결을 닫습니다.

#### `HoritaTitler('SetAddress', 'HORITAaddress')`

대상 HORITA 자막기 장치의 `'HORITAaddress'`를 설정합니다. 이후에 전달되는 명령은 새 주소로 전송됩니다. 이를 통해 데이지 체인(daisy-chain) 방식으로 연결된 여러 대의 HORITA 자막기 장치 중에서 원하는 장치를 선택할 수 있습니다. 유효한 `HORITAaddress`는 `'00'`부터 `'99'`까지이며, 기본 주소는 `'02'`입니다. 특수 주소 `'00'`은 연결된 모든 HORITA 장치에 브로드캐스트(전체 선택)하여 모든 장치가 같은 명령을 동시에 실행하게 합니다.

#### `HoritaTitler('Write' [, 'text', row, column])`

화면의 지정된 위치에 텍스트를 씁니다. 위치는 `001`(왼쪽 상단)부터 `180`(오른쪽 하단)까지 번호가 매겨지며, 총 9행 20열을 사용할 수 있습니다. 텍스트는 자동으로 대문자로 변환됩니다. `row`/`column`을 생략하거나 비워 두면 기본값으로 1행 1열에 씁니다. `text`를 생략하면 지정된 위치에 공백 문자 하나가 삽입됩니다. 텍스트가 한 행에 다 들어가지 않으면 길이에 맞게 잘립니다.

#### `HoritaTitler('Write' [, number, row, column])`

화면의 지정된 위치에 숫자를 씁니다. 숫자는 `mat2str(number)`를 사용해 `double` 클래스에서 문자열 클래스로 변환됩니다. `row`/`column`을 생략하거나 비워 두면 기본값으로 1행 1열에 씁니다. `number`를 생략하면 지정된 위치에 공백 문자 하나가 삽입됩니다.

#### `HoritaTitler('WriteCont' [, 'text'])`

현재 커서 위치에 텍스트를 씁니다. 텍스트를 제공하지 않으면 현재 위치에 공백 문자 하나가 삽입됩니다.

#### `HoritaTitler('WriteCont' [, number])`

현재 커서 위치에 숫자를 씁니다. 숫자는 `mat2str(number)`를 사용해 `double` 클래스에서 문자열 클래스로 변환됩니다. 숫자를 제공하지 않으면 현재 위치에 공백 문자 하나가 삽입됩니다.

#### `HoritaTitler('Clear')`

디스플레이 화면을 지웁니다(100 ms 소요).

#### `HoritaTitler('ClearLine'[, row])`

디스플레이에서 지정한 행을 지웁니다. 행 번호를 생략하면 첫 번째 행을 지웁니다. HORITA 디스플레이는 9개 행으로 이루어져 있으므로 `row <= 9`여야 합니다.

#### `HoritaTitler('Reset')`

HORITA 자막기를 초기화합니다(300 ms 소요). HORITA SCT-50의 모든 가변 데이터가 기본값으로 설정됩니다.

#### `HoritaTitler('TimeOn')`

시간 표시를 켭니다.

#### `HoritaTitler('TimeOff')`

시간 표시를 끕니다.

#### `HoritaTitler('TimeSet' [, 'hour', 'minute', 'second'])`

시간을 설정합니다. 시(`hour`)/분(`minute`)/초(`second`)는 각각 두 자리 숫자여야 합니다. 시/분/초를 생략하거나 비워 두면 MATLAB의 `clock` 함수를 기준으로 시간이 설정됩니다.

#### `HoritaTitler('TimePosit' [, row, column, 'hour', 'minute', 'second'])`

##### 먼저 시간 표시를 켜야 합니다!

시간을 설정하고 지정된 위치에 배치합니다. 위치를 지정하기 전에 먼저 시간 표시가 켜져 있어야 합니다. `row`/`column`을 생략하거나 비워 두면 시간은 1행 1열에 배치됩니다. 시/분/초는 각각 두 자리 숫자여야 합니다. 시/분/초를 생략하거나 비워 두면 MATLAB의 `clock` 함수를 기준으로 시간이 설정됩니다.

#### `HoritaTitler('TimeFormat' [, 'format'])`

시간 표시 형식을 설정합니다. 총 36가지 시간 표시 형식이 있습니다. 기본 시간 형식은 `'hh:mm:ss AM'`(즉, 형식 `'05'`)입니다. 형식 `'02'`는 `hh:mm:ss`를 표시합니다. 형식 `'03'`은 `hh:mm:ss.ms`를 표시합니다.

#### `HoritaTitler('DateOn')`

날짜 표시를 켭니다.

#### `HoritaTitler('DateOff')`

날짜 표시를 끕니다.

#### `HoritaTitler('DateSet' [, 'day', 'month', 'year'])`

날짜를 설정합니다. 월(`month`)/일(`day`)/연(`year`)은 각각 두 자리 숫자여야 합니다. 월/일/연을 생략하거나 비워 두면 MATLAB의 `clock` 함수를 기준으로 설정됩니다.

#### `HoritaTitler('DatePosit' [, row, column, 'day', 'month', 'year'])`

##### 먼저 날짜 표시를 켜야 합니다!

날짜를 설정하고 지정된 위치에 배치합니다. 위치를 지정하기 전에 먼저 날짜 표시가 켜져 있어야 합니다. `row`/`column`을 생략하거나 비워 두면 날짜는 1행 1열에 배치됩니다. 월/일/연은 각각 두 자리 숫자여야 합니다. 월/일/연을 생략하거나 비워 두면 MATLAB의 `clock` 함수를 기준으로 날짜가 설정됩니다.

#### `HoritaTitler('DateFormat' [, 'format'])`

날짜 표시 형식을 설정합니다. 총 60가지 표시 형식이 있습니다. 기본 날짜 형식은 `'dd/mo/yy'`(즉, 형식 `'10'`, 예: `23/06/17`)입니다. 형식 `'11'`은 `23/JUN/17`을 표시합니다. 형식 `'59'`는 `23JUN17`을 표시합니다.

#### `HoritaTitler('BackgroundOn')`

텍스트 배경을 켭니다.

#### `HoritaTitler('BackgroundOff')`

텍스트 배경을 끕니다.

#### `HoritaTitler('TextWhite')`

텍스트 색상을 흰색으로 설정합니다.

#### `HoritaTitler('TextWhite')`

텍스트 색상을 검정색으로 설정합니다.

#### `HoritaTitler('DeleteSerial')`

모든 시리얼 포트를 닫습니다. 이전 시리얼 연결이 아직 열려 있을 수 있으므로, HORITA를 초기화하기 직전 가장 처음에 실행해 두는 것이 좋습니다.

---

작성자: Natasa Ganea, 2017, Goldsmiths Infantlab (`natasa.ganea@gmail.com`)
MIT 오픈소스 라이선스에 따라 배포됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/HoritaTitler.m`
