# MultiWindowVulkanTest — Vulkan 다중 창·다중 디스플레이 테스트

- 원문: https://psychtoolbox.org/docs/MultiWindowVulkanTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
MultiWindowVulkanTest([nmax=inf][, reverse=0][, screenId=max])
```

Linux/X11에서 Vulkan으로 전체 화면 독점 직접 디스플레이 모드의 다중 창·다중 디스플레이 동작을 테스트해요.

주로 회귀 테스트용이에요. 2021년 10월 기준으로 amdvlk가 설치된 AMD GPU가 필요해요. amdvlk가 아닌 드라이버(radv)나 Intel, Adreno 같은 다른 GPU로 테스트하려면 별도 프로세스에서 여러 인스턴스를 실행해야 해요.

이 스크립트로 RandR 출력 임대의 X-Server 버그를 진단하고 고칠 수 있었고, 버그 수정은 master의 일부로 X-Server 21.1에 들어갈 예정이며 운이 좋으면 server 1.20에도 들어갈 수 있다고 원문이 적어요.

전체 화면 창이 열린 뒤 아무 키나 누르면 모든 전체 화면 창을 다시 닫고 테스트를 끝내요.

선택 파라미터는 이래요. `nmax`는 동시에 테스트할 출력 수, `reverse`는 1로 두면 창을 역순으로 닫는 것을 테스트하고, `screenId`는 테스트할 화면이에요.

원본 파일은 `Psychtoolbox/PsychTests/MultiWindowVulkanTest.m`이에요.

[역주] 원문은 "This mostly", "gpu’s"로 적어요. is가 빠진 문장과 GPUs의 표기 차이예요.
