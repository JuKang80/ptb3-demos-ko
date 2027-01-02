# XOrgConfSelector — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/XOrgConfSelector
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [XOrgConfSelector — 적용할 X11 설정 파일 선택 (Linux)](../../docs/PsychHardware/XOrgConfSelector.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
XOrgConfSelector([sdir])
```

적용할 X11 설정 파일을 선택합니다.

기본적으로 설정 파일은 `XOrgConfCreator`가 파일을 생성해 기본 저장하는 `PsychtoolboxConfigDir` 하위 폴더에서 선택됩니다.

선택적 인자 `'sdir'`에 다른 폴더 경로를 제공하여 설정 파일이 위치한 디렉터리 선택을 재정의할 수 있습니다.

선택된 설정 파일은 X-Server가 다음 로그아웃 → 로그인 주기 또는 재시작 시 읽어 적용할 수 있도록 시스템의 `/etc/X11/xorg.conf.d/` 폴더로 복사됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/XOrgConfSelector.m`
