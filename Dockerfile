FROM                   docker.io/node:20
RUN                    dnf install curl unzip npm -y
RUN                    useradd expense
RUN                    mkdir -p /app
ADD                    https://expense-artifacts.s3.amazonaws.com/expense-backend-v2.zip  /tmp/expense-backend.zip
WORKDIR                /app
RUN                    unzip /tmp/expense-backend.zip -d /app
RUN                    npm install
ENTRYPOINT            ["node /app/index.js"]