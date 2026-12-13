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


    }

    stages {
        stage('Git Checkout') {
            steps {
                // Jenkins가 연결된 Git 저장소에서 최신 코드 체크아웃
                checkout scm // Git 저장소에서 소스 코드 체크아웃
            }
        }
    }
}