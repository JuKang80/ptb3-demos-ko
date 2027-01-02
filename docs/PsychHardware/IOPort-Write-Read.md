# IOPort('Write') / IOPort('Read') — 데이터 쓰기·읽기

열린 `IOPort` 장치로 바이트 데이터를 전송(`Write`)하거나 입력 버퍼에서 데이터를 읽어 옵니다(`Read`).

## 자주 쓰는 예시

```matlab
[nWritten, writeTime, errMsg] = IOPort('Write', portHandle, uint8(1), 1);
[data, readTime, errMsg] = IOPort('Read', portHandle, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `IOPort('OpenSerialPort')`로 얻은 포트 핸들 | 필수 |
| `data` (`Write`) | 전송할 `uint8` 벡터 또는 1바이트 문자열(행렬은 열 우선 순서로 전송) | 필수 |
| `blocking` | `Write`: `0`=비동기, `1`=완료 대기, `2`/`3`=폴링 대기(미지원 OS는 `1`로 동작) / `Read`: `0`=즉시 반환, `1`=`amount`만큼 대기 | `Write`: `1`, `Read`: `0` |
| `amount` (`Read`) | 읽을 최대(또는 대기) 바이트 수(`blocking=1`일 때 필수) | 버퍼에 쌓인 전체 바이트 |
| `nwritten`, `data`, `when`, `errmsg` *(반환)* | 쓴 바이트 수 / 읽은 바이트 행 벡터 / 완료 타임스탬프 / 오류 문자열(정상이면 빈 문자열) | — |

## 주의할 점

- `Write`의 `when` 타임스탬프는 블로킹 모드에서만 의미가 있으며, 추가 반환값 `prewritetime`·`postwritetime`·`lastchecktime`은 저수준 디버깅용입니다.
- `Read`에서 `blocking=0`일 때 대기 데이터가 없으면 빈 행렬(`[]`)을 반환합니다. `blocking=1`이라도 타임아웃이나 오류가 나면 요청한 `amount`보다 적게 반환될 수 있습니다.
- 읽기 타임아웃 값은 `IOPort('OpenSerialPort')` 또는 `IOPort('ConfigureSerialPort')`의 설정 문자열(`ReceiveTimeout`)로 조정합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-Write](https://psychtoolbox.org/docs/IOPort-Write), [IOPort-Read](https://psychtoolbox.org/docs/IOPort-Read) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md), [IOPort('ConfigureSerialPort')](IOPort-ConfigureSerialPort.md), [IOPort('Flush')](IOPort-Flush.md), [IOPort('Purge')](IOPort-Purge.md)</sub>
