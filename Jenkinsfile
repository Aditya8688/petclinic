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
    }
}
