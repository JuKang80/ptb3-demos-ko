# sca — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/sca
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [sca — 모든 화면 닫고 디스플레이 상태 복구](../../docs/PsychOneliners/sca.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
sca
```

`sca` — `Screen('CloseAll');`을 실행합니다.
자주 필요하지만 길게 입력해야 하는 이 명령을 매번 치는 수고를 덜어 주는 편의 래퍼(convenience wrapper)입니다.

또한 커서가 숨겨져 있으면 다시 표시하고, 그래픽 카드 감마 테이블(gamma table)이 변경되어 있으면 원래대로 복원하며, 다중 X-Screen Linux 환경에서 마우스 커서를 화면 0의 중앙에 위치시키는 등 기타 저수준 디스플레이 시스템 상태도 복원합니다. MATLAB에서는 해상도 전환 및 전체화면(fullscreen) 디스플레이 모드 진입·종료와 관련된 MATLAB Java GUI 버그를 우회하는 처리도 함께 구현합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/sca.m`
