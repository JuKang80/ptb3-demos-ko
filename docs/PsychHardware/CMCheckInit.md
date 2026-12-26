# CMCheckInit — 색 측정기 초기화

- 원문: https://psychtoolbox.org/docs/CMCheckInit
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (변경 이력은 생략)

```matlab
CMCheckInit([meterType], [PortString])
```

색 측정기를 초기화해요. meterType에 맞는 하위 루틴을 호출하고, 실패하면 재시도한 뒤 사용자에게 적절한 조치를 안내해요. 성공하면 조용히 넘어가요.

## meterType

1. PR650 (기본값)
2. CVI (CVIToolbox 필요) — 아직 구현 안 됨
3. CRS Colorimeter
4. PR655
5. PR670
6. PR705
7. CRS ColorCal2

## 포트 지정 (PR 계열)

`PortString`은 시리얼 또는 Serial-over-USB 포트 이름이에요. 생략하면 Matlab/Octave 검색 경로의 'CMPreferredPort.txt' 파일을 읽어 포트 문자열을 찾고, 없으면 루틴 내장 기본값을 써요. 'PRXXXPorts'라는 보정 파일이 있으면 그쪽이 우선해요. 그 구조체에 PortString 필드가 있으면 FindSerialPort로 실제 포트를 찾고, .in 필드가 있으면 그 문자열을 직접 써요. CRS ColorCal 같은 다른 측정기는 자체 설정 방식을 쓰고, 이 루틴은 기본 설정으로 그 설정 코드를 호출만 해요.

[역주] 원문은 같은 파일을 'CMPreferredPort.txt'와 'CMPrefferedPort.txt' 두 철자로 적어요. 어느 쪽이 실제 파일명인지는 미확인이에요.
