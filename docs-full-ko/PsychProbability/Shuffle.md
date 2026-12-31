# Shuffle — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Shuffle
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Shuffle — 벡터·행렬·고차원 배열 무작위 섞기](../../docs/PsychProbability/Shuffle.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
[Y,index] = Shuffle(X [, bindDim])
```

`X`를 무작위로 정렬(섞기)합니다.

- `X`가 벡터이면 `X` 전체를 무작위로 정렬하므로 `Y = X(index)`가 됩니다.
- `X`가 `m-by-n` 행렬이면 `X`의 각 열을 무작위로 정렬합니다.

```matlab
for j=1:n, Y(:,j)=X(index(:,j),j).
```

선택적 `bindDim` 매개변수를 사용하면 `bindDim`에 걸쳐 동일한 순서로 섞을 수 있습니다. 이 기능은 고차원 배열에서도 동작합니다. 예를 들어 `n x m` 행렬 `X`가 있을 때 각 열을 독립적으로 섞는 대신 모든 열을 같은 무작위 순서로 섞고(즉, 행 단위로 섞고) 싶다면 `Shuffle(X, 2)`를 실행할 수 있습니다. 이 함수는 고차원 배열에서도 작동합니다. 예를 들어 3차원 배열에서 2번째 차원을 묶으면 각 페이지(page)의 행을 서로 독립적으로 섞습니다. 2번째와 3번째 차원을 함께 묶으면 3차원 배열의 레이어(layer) 단위로 섞습니다.

### 예시 (Examples)

2차원 배열 생성:

```matlab
x = repmat((1:4)',1,5)
```

`x`의 각 열을 독립적으로 섞기:

```matlab
y1 = Shuffle(x)
```

`x`의 열들을 동일한 순서로 섞기:

```matlab
y2 = Shuffle(x,2)
```

각 열이 벡터 `[1:4]'`을 담고 있는 3차원 배열(`4 x 5 x 3`) 생성:

```matlab
x = reshape(repmat(reshape(kron([1,1,1],1:4),4,3),5,1),4,5,3)
```

각 페이지에서 각 열을 독립적으로 섞기:

```matlab
[y,ind]=Shuffle(x)
```

각 페이지에서 `1*5` 행을 독립적으로 섞기:

```matlab
[y,ind]=Shuffle(x,[2])
```

각 열에서 `1*1*3` 행을 독립적으로 섞기:

```matlab
[y,ind]=Shuffle(x,[3])
```

각 행이 벡터 `[1:4]`를 담고 있는 3차원 배열(`3 x 4 x 5`) 생성:

```matlab
x = reshape(repmat(reshape(kron(1:4,[1,1,1]),3,4),1,5),3,4,5)
```

2번째 차원을 따라 `3*1*5` 페이지를 섞기:

```matlab
[y,ind]=Shuffle(x,[1,3])
```

위 작업은 다음과 동일합니다.

```matlab
y2 = RandDim(x,2)
x = reshape(repmat(reshape(repmat(reshape(kron(1:4,[1,1,1]),3,4),1,5),3,4,5),1,2),3,4,5,2)
[y,ind]=Shuffle(x,[1,3])
```

---

### 관련 항목 (See also)

`SORT`, `Sample`, `Randi`, `RandDim`, `RandSample`

- 원문 파일 경로: `Psychtoolbox/PsychProbability/Shuffle.m`
