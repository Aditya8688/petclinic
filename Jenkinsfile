pipeline{
    agent any

    stages{
        stage("checkout"){
            steps{
                git branch: "main", url: "https://github.com/Aditya8688/petclinic.git"
            }
        }
        stage("package"){
            steps{
                sh "mvn clean package"
            }
        }
        stage("build"){
            steps{
                sh '''
                    docker build -t petimg:v1.0 .
                '''
            }
        }
        stage("container"){
            steps{
                sh '''
                    docker compose -f docker.prod.yml up -d
                '''
            }
        }
    }
}
