pipeline {
    agent any // 어떤 서버에서든 실행 가능

    tools {
        maven 'maven 3.9.12' // Jenkins Tools에 설치된 Maven 버전
    }

    environment {
        // 환경 변수 설정
        DOCKER_IMAGE = "demo-app" // Docker 이미지 이름
        
        CONTAINER_NAME = "springboot-container" // Docker 컨테이너 이름
        
        JAR_FILE_NAME = "app.jar" // 빌드된 JAR 파일 이름

        PORT = "8081" // 애플리케이션이 실행될 포트 번호

        REMOTE_USER = "ec2-user" // Spring 서버 사용자 이름

        REMOTE_HOST = "52.62.129.207" // Spring 서버 IP 주소

        REMOTE_DIR = "/home/ec2-user/deploy" // Spring 서버에서의 배포 경로 (디렉토리 경로)

        SSH_CREDENTIALS_ID = "c59529be-8c72-4e0b-bf5b-6cd73a7ee170" // Jenkins에 등록된 SSH 키 ID
    }

    stages {
        stage('Git Checkout') {
            steps {
                // Jenkins가 연결된 Git 저장소에서 최신 코드 체크아웃
                checkout scm // Git 저장소에서 소스 코드 체크아웃
            }
        }

        stage('Maven Build') {
            steps {
                // Maven을 사용하여 프로젝트 빌드
                sh 'mvn clean package -DskipTests' // 테스트를 건너뛰고 패키징
            }
        }

        stage('Prepare Jar') {
            steps {
                // 빌드된 JAR 파일을 준비
                sh 'cp target/demo-0.0.1-SNAPSHOT.jar ${JAR_FILE_NAME}' // target 디렉토리에서 JAR 파일 복사
            }
        }

        stage('Copy to Remote Serve') {
             steps {
                // SSH 키를 메모리에 올린 상태로 원격 명령 실행
                sshagent (credentials: [env.SSH_CREDENTIALS_ID]) {
                    // 배포 디렉토리 생성 (없으면)
                    sh "ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null ${REMOTE_USER}@${REMOTE_HOST} \"mkdir -p ${REMOTE_DIR}\""
                    // JAR과 Dockerfile을 원격 서버로 복사
                    sh "scp -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null ${JAR_FILE_NAME} Dockerfile ${REMOTE_USER}@${REMOTE_HOST}:${REMOTE_DIR}/"
                }
            }
        }

        stage('Remote Docker Build & Deploy') {
             steps {
                sshagent (credentials: [env.SSH_CREDENTIALS_ID]) {
                    sh """
ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null ${REMOTE_USER}@${REMOTE_HOST} << ENDSSH
    cd ${REMOTE_DIR} || exit 1
    docker rm -f ${CONTAINER_NAME} || true
    docker build -t ${DOCKER_IMAGE} .
    docker run -d --name ${CONTAINER_NAME} -p ${PORT}:${PORT} ${DOCKER_IMAGE}
ENDSSH
"""
                }
            }
        }
    }
}