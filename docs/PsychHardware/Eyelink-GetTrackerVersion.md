# Eyelink('GetTrackerVersion') — 트래커 버전 조회

- 원문: https://psychtoolbox.org/docs/Eyelink-GetTrackerVersion
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[version, versionString] = Eyelink('GetTrackerVersion')
```

연결되지 않았으면 0, EyeLink I이면 1, EyeLink II이면 2를 반환해요. versionString은 'EYELINK I' 또는 'EYELINK II x.xx' 형태이고, x.xx가 소프트웨어 버전이에요.
