# Ollama

## 1. 빠른 시작

1. .env 파일 생성
```bash
make env
```

2. .env 파일 설정

PORT={서비스할 포트}  
MODEL_NAME={모델명}

> 모델 예: phi3:mini, phi3:3.8b, llama3.2:1b, gemma2:2b

3. 시작 및 모델 다운로드
```bash
make up
```


## 2. 사용 가능한 명령어

### 기본 명령어
- `make up`: Docker 컨테이너 시작 및 빌드
- `make down`: Docker 컨테이너 종료
- `make restart`: 컨테이너 재시작 (down + up)
- `make env`: .env.example을 .env로 복사

### 모델 관련 명령어
- `make install-model`: 기본 모델 설치 (MODEL_NAME 환경변수 사용)
- `make install-model MODEL={model}`: 특정 모델 설치
- `make test`: 설치된 모델로 테스트 실행
- `make list-models`: 현재 설치된 모델 목록 조회
- `make installable-models`: 설치 가능한 모델 목록 조회
- `make show-model-info MODEL={model}`: 특정 모델의 상세 정보 조회


### 사용 예시
```bash
# 설치 가능한 모델들 확인
make installable-models

# 특정 모델 설치
make install-model MODEL=llama3.2:3b

# 설치된 모델들 확인
make list-models

# 모델 테스트
make test

# 인스톨 가능한 모델 목록
make intallable-models

# 특정 모델 정보 확인
make show-model-info MODEL=llama3.2:3b
```