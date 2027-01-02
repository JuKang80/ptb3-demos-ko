# IOPort('BytesAvailable') — 포트에서 읽을 수 있는 바이트 수 조회

> 📘 원문 번역본: [IOPort('BytesAvailable') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-BytesAvailable.md)

열려 있는 `IOPort` 입출력 장치의 수신 버퍼에 현재 대기 중인 데이터 바이트 수를 반환합니다.

## 자주 쓰는 예시

```matlab
numBytes = IOPort('BytesAvailable', portHandle);
if numBytes > 0
    [data, when] = IOPort('Read', portHandle, 0, numBytes);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `IOPort('OpenSerialPort')` 등으로 얻은 입출력 포트 핸들 | 필수 |
| `navailable` *(반환)* | 수신 버퍼에서 즉시 읽을 수 있는 바이트 수 | — |

## 주의할 점

- 비차단(non-blocking) 폴링 루프에서 `BytesAvailable`로 도착 바이트 수를 먼저 확인한 뒤 `IOPort('Read')`를 호출하면 불필요한 대기 시간을 피할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-BytesAvailable](https://psychtoolbox.org/docs/IOPort-BytesAvailable) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('Write'/'Read')](IOPort-Write-Read.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md), [IOPort('Flush')](IOPort-Flush.md)</sub>
