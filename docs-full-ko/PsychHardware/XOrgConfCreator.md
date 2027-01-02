# XOrgConfCreator — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/XOrgConfCreator
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [XOrgConfCreator — X11 설정 파일 자동 생성 도우미 (Linux)](../../docs/PsychHardware/XOrgConfCreator.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
XOrgConfCreator([expertmode=0])
```

X11 설정 파일을 자동으로 생성합니다.

이 친절한 소형 설정 도우미는 시스템의 그래픽 카드와 디스플레이 구성을 분석한 뒤, 디스플레이 구성을 어떻게 설정하고 싶은지 질문을 던집니다. 그런 다음 다음 로그아웃 → 로그인 주기 또는 머신 재부팅 이후 원하는 방식으로 디스플레이를 설정해 줄 설정 파일을 생성합니다.

생성된 파일은 기본적으로 `XOrgConfSelector` 도우미 스크립트가 찾아 적용할 수 있는 설정 디렉터리에 저장됩니다.

참고로 이 도우미는 여러 개의 활성 그래픽 카드가 있는 시스템은 아직 제대로 처리하지 못합니다. 일반적인 단일 그래픽 카드 구성이나 활성 그래픽 카드가 하나인 하이브리드 그래픽 노트북 전용입니다.

도우미가 잠재적으로 유용한 모든 디스플레이를 감지하고 처리할 수 있도록, 도우미를 실행할 시점에 모든 디스플레이가 연결되어 활성화되어 있어야 합니다.

- `expertmode`: 선택적 매개변수입니다. `1`로 설정하면 개발자 디버깅에만 유용하고 일반 사용자에게는 대체로 쓸모없거나 번거로운 추가 옵션을 활성화합니다. 기본값은 `0`(꺼짐)입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/XOrgConfCreator.m`
