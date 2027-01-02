# MultiWindowVulkanTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MultiWindowVulkanTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MultiWindowVulkanTest — Vulkan 다중 창·다중 디스플레이 테스트](../../docs/PsychTests/MultiWindowVulkanTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
MultiWindowVulkanTest([nmax=inf][, reverse=0][, screenId=max])
```

Vulkan을 사용하는 Linux/X11 환경의 전체 화면 독점 직접 디스플레이 모드(fullscreen exclusive direct display mode)에서 다중 창 / 다중 디스플레이 동작을 테스트합니다.

이 스크립트는 주로 회귀 테스트(regression testing) 용도입니다. 2021년 10월 현재 `amdvlk`가 설치된 AMD GPU가 필요합니다. `amdvlk` 이외의 드라이버(`radv`)나 Intel, Adreno 등 다른 GPU에서 테스트하려면 별도의 프로세스로 여러 인스턴스를 실행해야 합니다.

이 스크립트를 통해 RandR 출력 리스(output leasing)의 X-Server 버그를 진단하고 수정할 수 있었습니다. 해당 버그 수정은 master에 포함되었으며 X-Server 21.1에 포함될 예정이고, 운이 좋으면 어느 시점에 서버 1.20에도 포함될 수 있습니다. 참고용 서버 master 커밋:
https://gitlab.freedesktop.org/xorg/xserver/-/commit/f467f85ca1f780d5c7cf3c20888e399708d761ac

모든 전체 화면 창이 열린 뒤 아무 키나 누르면 창들이 다시 닫히고 테스트가 종료됩니다.

### 선택적 매개변수

- `'nmax'`: 동시에 테스트할 출력 수.
- `'reverse'`: `1`로 설정하면 역순으로 창 닫기를 테스트합니다.
- `'screenId'`: 테스트할 화면 번호.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/MultiWindowVulkanTest.m`
