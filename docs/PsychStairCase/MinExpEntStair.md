# MinExpEntStair — 최소 기대 엔트로피 베이지안 적응형 계단 절차

> 📘 원문 번역본: [MinExpEntStair — 원문 충실 번역](../../docs-full-ko/PsychStairCase/MinExpEntStair.md)

다음 시행의 정보 이득이 최대가 되도록 기대 엔트로피를 최소화하는 프로브(probe) 값을 선택하는 베이지안 적응형 계단 절차 클래스입니다.

## 자주 쓰는 예시

```matlab
stair = MinExpEntStair();
stair.init(-15:0.5:15, -10:0.2:10, (0.5:0.1:5).^2, 0.05, 0.5);
probe = stair.get_next_probe();
stair.process_resp(response);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `probeset` | 자극으로 제시할 후보 프로브 값 벡터 (`init` 인자) | 필수 |
| `meanset` | 탐색할 PSE(위치·평균) 매개변수 후보 벡터 (`init` 인자) | 필수 |
| `slopeset` | 탐색할 기울기(분산) 매개변수 후보 벡터 (`init` 인자) | 필수 |
| `lapse_rate` | 무작위 실수 비율 (`0.05` 이상 권장, `1e-10` 미만은 자동 보정) | 필수 |
| `guess_rate` | 실험 설계상 최소 정답률 (`0`: 변별 과제, `1/n`: n-AFC 탐지 과제) | `0` (변별 과제) |

## 주의할 점

- 수렴 부근에서 `25%`와 `75%` 지점을 번갈아 진동하는 현상을 막고 초기 오반응에 강건해지도록 `toggle_use_resp_subset_prop` 등으로 무작위 반응 부분집합을 사용하는 것이 권장됩니다.
- 계단 절차가 양 끝 경계에 고착된다면 `slopeset`의 부호가 반응 코딩 방향(`> 0`은 `1`, `<= 0`은 `0`으로 처리되어 `{0, 1}`과 `{1, -1}` 모두 호환)과 일치하는지 점검합니다.
- 온라인 계단 절차는 작은 `lapse_rate`(예: `0.05`)를 두고 돌리되, 최종 오프라인 심리측정 함수 적합에는 `get_fit`·`get_PSE_DL` 대신 Palamedes 같은 전용 도구를 사용하는 편이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/MinExpEntStair](https://psychtoolbox.org/docs/MinExpEntStair) · 확인: 2026-12-26 · 관련: [MinExpEntStairDemo](../PsychDemos/MinExpEntStairDemo.md)</sub>
