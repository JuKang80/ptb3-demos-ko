# FDFDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FDFDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FDFDemo — moglFDF 형태 없는 점 필드(SFM) 자극 데모](../../docs/PsychDemos/FDFDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

```matlab
FDFDemo(dotDensity, dotLifetime)
```

`moglFDF`를 이용한 "형태 없는 점 필드(formless dot field)" 자극 데모입니다.

이 데모는 형태 없는 점 필드 렌더링용 `moglFDF` 함수를 사용해 운동으로부터의 구조(structure from motion, SFM) 지각을 유도하는 간단한 무작위 점 운동(random dot motion) 자극을 생성합니다. 자세한 내용은 `help moglFDF`를 참고하십시오.

데모에서는 무작위 점 자극으로 렌더링된 회전하는 단순 3D 구체를 보여 줍니다.

### 선택 매개변수 (The following optional parameters can be provided to FDFDemo)

- `dotDensity`: 배경 분포와 전경 분포 모두에 사용할 점의 개수입니다. 기본값은 `10000`입니다.
- `dotLifetime`: 프레임 단위의 점 수명(lifetime)입니다. 기본값은 `10` 프레임입니다.

### 조작 키 (Control keys)

- `ESC` 키: 데모를 종료합니다.
- `SPACE` 키: 천천히 회전하는 구체와 정지한 구체 사이를 전환합니다.
- `d`: 형태 없는 점 필드 자극과 디버그 시각화(debug visualization) 표시 사이를 전환합니다.
- `t`: 그려지는 객체의 텍스처 맵에 정의된 색상으로 전경 점을 그릴지 여부를 전환합니다.
- `r`: 점 분포를 빈 상태로 초기화한 뒤 점진적으로 다시 생성합니다.
- `h`: 점 분포를 완전히 새로운 무작위 분포로 재설정합니다.
- 왼쪽/오른쪽 화살표 키: 점 밀도(`dotDensity` 매개변수)를 5% 단위로 감소/증가시킵니다.
- 위/아래 화살표 키: `dotLifetime`을 `+/- 1` 단위로 조절합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/FDFDemo.m`
