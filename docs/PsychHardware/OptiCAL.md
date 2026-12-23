# OptiCAL — CRS OptiCAL 휘도계 인터페이스

- 원문: https://psychtoolbox.org/docs/OptiCAL
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

CRS OptiCAL 휘도계 장치에 IOPort로 연결하는 인터페이스예요.

```matlab
handle = OptiCAL('Open', port)
lum = OptiCAL('Read', handle)
OptiCAL('Close', handle)
OptiCAL('CloseAll')
```

- 입력: command는 'Open', 'Read', 'Close', 'CloseAll' 중 하나예요. port는 장치 문자열(예: '/dev/ttyS0'), handle은 double 핸들이에요.
- 출력: handle은 double 핸들, lum은 cd/m^2 단위 휘도예요.

시리얼 포트에 대한 읽기·쓰기 권한이 필요해요(Ubuntu에서는 사용자를 dialout 그룹에 추가). USB-시리얼 어댑터로는 아직 테스트되지 않았어요.
