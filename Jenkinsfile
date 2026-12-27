pipeline {
    agent any

    environment {
        API_BASE_URL = ""
    }

    stages {
        stage('1. Checkout') {
            steps {
                checkout scm
                script {
                    env.GIT_SHA = sh(script: 'git rev-parse HEAD', returnStdout: true).trim()
                    echo "Commit SHA: ${env.GIT_SHA}"
                }
            }
        }

        stage('2. Pruebas unitarias') {
            steps {
                sh 'python3 -m unittest discover -s tests -v'
            }
        }

        stage('3. Empaquetar Lambda') {
            steps {
                sh '''
                    rm -f deployment.zip
                    cd lambda && zip -j ../deployment.zip app.py
                '''
            }
        }

        stage('4. Terraform validate y apply') {
            steps {
                dir('terraform') {
                    sh '''
                        terraform init
                        terraform validate
                        terraform plan -out=tfplan
                        terraform apply -auto-approve tfplan
                    '''
                    script {
                        env.API_BASE_URL = sh(script: 'terraform output -raw api_base_url', returnStdout: true).trim()
                        echo "API_BASE_URL: ${env.API_BASE_URL}"
                    }
                }
            }
        }

        stage('5. Build imagen Docker') {
            steps {
                sh 'docker build -t sise:ea2 .'
            }
        }

        stage('6. Smoke test HTTP') {
            steps {
                sh '''
                    python3 -c "
import os, urllib.request, urllib.error, json
base = os.environ['API_BASE_URL']
def req(method, path, body=None):
    data = json.dumps(body).encode() if body else None
    r = urllib.request.Request(base + path, data=data, method=method, headers={'Content-Type': 'application/json'})
    try:
        with urllib.request.urlopen(r) as resp:
            return resp.status
    except urllib.error.HTTPError as e:
        return e.code
s = (
    req('GET', '/health'),
    req('POST', '/prestamos', {'id': 'JK-01', 'equipo': 'laptop', 'responsable': 'Jenkins Test', 'dias': 2}),
    req('GET', '/prestamos/JK-01'),
    req('POST', '/prestamos', {'id': 'JK-01', 'equipo': 'tablet', 'responsable': 'Otro', 'dias': 3}),
    req('POST', '/prestamos', {'id': 'JK-02', 'equipo': 'laptop', 'responsable': 'Test', 'dias': 9}),
    req('GET', '/prestamos/NO-EXISTE')
)
print('Codes:', s)
assert s == (200, 201, 200, 409, 400, 404), f'Smoke test fallo: {s}'
"
                '''
            }
        }
    }

    post {
        success {
            archiveArtifacts artifacts: 'deployment.zip', fingerprint: true
        }
    }
}