# LocalStack para os testes de S3

Mock de S3 local, sem TLS, sem DNS publico e sem token de autenticacao, usado pelos testes de S3 do
pacote. Serve em `http://127.0.0.1:4566` (apenas loopback, estilo path, qualquer credencial
nao-vazia e aceita, regiao ignorada).

## Uso

Na raiz do repositorio:

```sh
./stack-up
Rscript -e 'devtools::test()'
./stack-down
```

`./stack-up` executa `docker compose -f dev/localstack/docker-compose.yml up -d --wait` e
`./stack-down` executa o `down` correspondente; argumentos extras sao repassados ao
`docker compose` (por exemplo `./stack-up --force-recreate` ou `./stack-down -v`). Os dois scripts
ficam fora do git (`.gitignore`); sem eles, rode os comandos `docker compose` diretamente.

`--wait` garante que o bucket esta semeado: o container so fica `healthy` depois que
`init/ready.d/seed.sh` termina com sucesso. Se o seed falhar, `up --wait` retorna com erro em cerca de
150 s; use `docker compose -f dev/localstack/docker-compose.yml logs localstack` para diagnosticar.

## Dados semeados

O estado e efemero: cada `up` recria o bucket `ons-pem-historico` e copia `inst/extdata/input/`
(montado somente leitura em `/fixtures`) para `s3://ons-pem-historico/solar/weolIO-teste/`.
O prefixo `s3://ons-pem-historico/solar/` e apenas uma chave interna do mock; os dados sao eolicos.
O arquivo `artifact/curvas_vp.txt` tambem e copiado, mas a listagem de arquivos do pacote o
descarta pela extensao.

## Skip, falha e erro

Os testes de S3 abrem com `skip_if_no_localstack()`, que segue a variavel de ambiente
`WEOLIO_REQUIRE_LOCALSTACK`:

- nao definida (padrao): com o LocalStack inacessivel, os testes de S3 sao pulados;
- `WEOLIO_REQUIRE_LOCALSTACK=true` (usado no CI): o LocalStack inacessivel vira falha;
- LocalStack acessivel mas sem os dados semeados: sempre erro, com ou sem a variavel.

## Convivencia com o dbinterface

O dbinterface tem um harness equivalente (projeto compose `dbinterface-localstack`) na mesma porta
`127.0.0.1:4566`; o deste repositorio e o projeto `weolio-localstack`. Os projetos sao
independentes, mas apenas um pode estar de pe por vez: derrube o do dbinterface (`./stack-down` na
raiz dele) antes de rodar `./stack-up` aqui, e vice-versa. Com a porta ocupada, `up` falha. Se o
LocalStack do dbinterface estiver de pe no lugar deste, os testes de S3 do weolIO encontram o
bucket sem os dados semeados e terminam em erro.

## Imagem

A imagem esta fixada em `localstack/localstack:4.14.0`, a ultima tag da comunidade que roda sem
`LOCALSTACK_AUTH_TOKEN`; desde 2026-03-23 as imagens atuais exigem o token. A escolha mantem os
testes offline e o CI sem segredos, ao custo de nao receber correcoes de seguranca nem atualizacoes
de paridade com a AWS. Nao atualize a tag sem reavaliar essa decisao.

## Credenciais

As credenciais `test`/`test` sao ficticias: o LocalStack aceita qualquer valor nao-vazio. Nao
coloque credenciais reais neste diretorio.
