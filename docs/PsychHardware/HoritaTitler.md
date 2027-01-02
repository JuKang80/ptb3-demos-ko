# HoritaTitler — HORITA SCT-50 비디오 자막기 시리얼 제어

> 📘 원문 번역본: [HoritaTitler — 원문 충실 번역](../../docs-full-ko/PsychHardware/HoritaTitler.md)

시리얼 포트로 연결된 HORITA SCT-50 비디오 타이틀러(자막기)와 호환 장치에 텍스트·날짜·시간 오버레이 명령을 전송합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('DeleteSerial');
HoritaTitler('Open');
HoritaTitler('Write', 'TRIAL 01', 1, 1);
HoritaTitler('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 하위 명령(`'Open'`, `'Close'`, `'DeleteSerial'`, `'SetAddress'`, `'Write'`, `'WriteCont'`, `'Clear'`, `'ClearLine'`, `'Reset'`, `'BackgroundOn'`/`'Off'`, `'TextWhite'`, `'TimeOn'`/`'Off'`/`'Set'`/`'Posit'`/`'Format'`, `'DateOn'`/`'Off'`/`'Set'`/`'Posit'`/`'Format'`) | 필수 |
| `arg1, arg2, ...` | 하위 명령별 포트명, 주소(`'00'`~`'99'`), 텍스트·숫자, 행(`1`~`9`), 열(`1`~`20`), 형식 코드 등 | 명령별 기본값 |

## 주의할 점

- 화면은 9행 20열(위치 001~180)이며, `Clear`는 약 100ms, `Reset`은 약 300ms가 소요됩니다.
- 데이지체인 구성에서 `SetAddress`에 `'00'`을 지정하면 연결된 모든 HORITA 장치에 동시 브로드캐스트됩니다.
- 이전 연결 잔류 오류를 막으려면 초기화 전 `HoritaTitler('DeleteSerial')`을 실행하고, 시리얼 포트 이름은 `FindSerialPort()`로 찾을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-23 · 관련: [Horita-SCT-50](Horita-SCT-50.md), [HoritaTitler('Open')](HoritaTitler-Open.md), [HoritaTitler('Write')](HoritaTitler-Write.md), [HoritaTitler('Close')](HoritaTitler-Close.md), [FindSerialPort](FindSerialPort.md)</sub>
