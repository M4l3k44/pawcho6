### Polecenie budowy obrazu
docker build -t web_lab5:v1.0 --build-arg VERSION=1.0.0 .

### Polecenie uruchomienia kontenera
docker run -d -p 8080:80 --name myweb_lab5 web_lab5:v1.0

### Polecenie weryfikacji działania kontenera
docker ps --filter name=myweb_lab5
