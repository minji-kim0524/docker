# 어떤 이미지를 만들건지 기재
# 프로젝트에 어떤 것이 필요한지 기재

# 1. 처음시작은 항상 베이스 이미지로 시작한다. (FROM baseImage)
FROM node:18-alpine

# 2. 실행할 경로 명시
WORKDIR /app

# 3. 필요한 프로젝트 파일들을 복사한다.
COPY package.json package-lock.json ./

# 4. 필요한 패키지들을 설치한다.
# RUN npm install 을 하면 package.json에 명시된 패키지를 설치할 때 최신 버전이 있다면 최신 버전으로 설치한다.
# 그래서 RUN npm intall 대신 RUN npm ci를 사용한다. npm ci는 package-lock.json에 명시된 버전으로 패키지를 설치한다.
RUN npm ci

# 5. 소스파일을 복사하고
COPY index.js .

# 6. 소스파일을 실행시킨다.
ENTRYPOINT [ "node", "index.js" ]
