# 사용할 Node.js 기본 이미지 선택
# 더 작은 이미지 크기와 빠른 빌드를 위해 alpine 버전을 권장합니다.
FROM node:20-alpine

# 컨테이너 내 작업 디렉토리 설정
WORKDIR /app

# package.json 및 package-lock.json을 먼저 복사하여 의존성 캐싱 활용
# 이는 소스 코드가 변경되더라도 의존성이 변경되지 않으면 npm install을 다시 실행하지 않도록 합니다.
COPY package*.json ./

# 애플리케이션 의존성 설치
RUN npm install express

# 모든 소스 코드 파일을 컨테이너의 작업 디렉토리로 복사
COPY . .

# Express 서버가 수신할 포트 노출
# 이는 Docker에게 해당 포트가 사용될 것임을 알리는 역할만 하며,
# 실제 외부 접근을 위해서는 'docker run' 명령에서 -p 옵션을 사용해야 합니다.
EXPOSE 3000

# 컨테이너가 시작될 때 실행될 명령어 정의
# package.json에 정의된 "start" 스크립트를 실행합니다.
# CMD [ "npm", "start" ]
CMD [ "node", "app.js" ]
