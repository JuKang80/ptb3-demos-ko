# XOrgConfSelector — 적용할 Linux X11 설정 파일 선택 도우미

> 📘 원문 번역본: [XOrgConfSelector — 원문 충실 번역](../../docs-full-ko/PsychHardware/XOrgConfSelector.md)

`XOrgConfCreator`로 만들어 둔 X11 설정 파일 중 하나를 선택해 시스템의 `/etc/X11/xorg.conf.d/` 디렉터리에 복사·적용하는 Linux 설정 도우미입니다.

## 자주 쓰는 예시

```matlab
XOrgConfSelector;                        % 기본 설정 폴더에서 xorg.conf 선택
XOrgConfSelector('/path/to/xorgconfs');  % 사용자 지정 폴더에서 선택
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sdir` | X11 설정 파일을 검색할 디렉터리 경로 | `PsychtoolboxConfigDir` 하위 기본 폴더 |

## 주의할 점

- 선택한 설정 파일은 `/etc/X11/xorg.conf.d/`로 복사되므로 관리자 권한이 필요할 수 있으며, 다음 로그아웃→재로그인 또는 X 서버 재시작 시 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/XOrgConfSelector](https://psychtoolbox.org/docs/XOrgConfSelector) · 확인: 2026-12-23 · 관련: [XOrgConfCreator](XOrgConfCreator.md), [SyncTrouble](../SyncTrouble.md)</sub>
