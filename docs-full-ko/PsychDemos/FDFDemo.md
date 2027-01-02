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

이 데모는 형태 없는 점 필드 렌더링용 `moglFDF` 함수를 사용하여 "움직임에 의한 구조 지각(structure from motion)"을 유도하는 단순한 "형태 없는 점 필드" 무작위 점 움직임(random dot motion) 자극을 생성합니다. 자세한 내용은 `help moglFDF`를 참조하십시오.

이 데모는 무작위 점 자극으로 렌더링된 단순한 회전하는 3D 구체를 보여 줍니다.

### `FDFDemo`에 지정할 수 있는 선택 매개변수 (The following optional parameters can be provided to FDFDemo)

- `dotDensity`: 배경 분포와 전경 분포 모두에 사용할 점의 개수입니다. 기본값은 `10000`입니다.
- `dotLifetime`: 프레임 단위의 점 수명(lifetime)입니다. 기본값은 `10` 프레임입니다.

### 제어 키 (Control keys)

- `ESC` 키: 데모를 종료합니다.
- `SPACE` 키: 천천히 회전하는 구체와 정지한 구체 사이를 전환합니다.
- `'d'`: 형태 없는 점 필드 자극과 디버그 시각화(debug visualization) 사이에서 표시 모드를 전환합니다.
- `'t'`: 그려지는 객체의 텍스처 맵(texture map)에 정의된 색상으로 전경 점을 그릴지 여부를 전환합니다.
- `'r'`: 분포를 비운 뒤 점진적으로 다시 생성합니다.
- `'h'`: 분포를 완전히 새로운 무작위 분포로 재설정합니다.
- 왼쪽/오른쪽 방향키: 점의 밀도(`dotDensity` 매개변수)를 5% 단위로 감소/증가시킵니다.
- 위쪽/아래쪽 방향키: `dotLifetime`을 `+/- 1` 단위로 조절합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/FDFDemo.m`
