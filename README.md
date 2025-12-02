# Aula Exemplo Arquitetura SOA com Docker
Disciplina de Sistemas Distribuídos


## Recursos da Arquitetura construida:
[x] Service Discovery com Consul
[x] Circuit Breaker no API Gateway
[x] Kafka para comunicação assíncrona
[x] Prometheus para monitoramento
[x] Docker para orquestração

## Como executar:

#### Windows:

Executar Docker
```bash
# inicialização completa
scripts\start-complete.bat
```
```bash
# passo a passo
# Iniciar infraestrutura
scripts\start-docker.bat

# Testar API
scripts\test-api.bat

# Configurar monitoramento
scripts\monitoring-setup.bat
```

Utilitários
```bash
# Ver status completo
scripts\check-services.bat
scripts\health-check.bat

# Verificar métricas e monitoramento
scripts\check-metrics.bat
scripts\check-kafka.bat

# Parar tudo
scripts\stop-docker.bat
scripts\delete-k8s.bat

# Limpar ambiente completamente
scripts\cleanup.bat

# Reiniciar serviços
scripts\restart-docker.bat
```

## Testando API com cURL

```bash
# Teste completo automatizado
scripts\test-api-enhanced.bat

# Ou manualmente:

# Registrar usuário
curl -X POST http://localhost:8000/usuarios/registrar \
  -H "Content-Type: application/json" \
  -d '{"username":"john","password":"secret"}'

# Login
curl -X POST http://localhost:8000/usuarios/login \
  -H "Content-Type: application/json" \
  -d '{"username":"john","password":"secret"}'

# Criar post
curl -X POST http://localhost:8000/posts \
  -H "Content-Type: application/json" \
  -d '{"text":"Meu primeiro post","user_id":1}'

# Listar posts
curl http://localhost:8000/posts

# Verificar métricas
curl http://localhost:8000/metrics

# Health check
curl http://localhost:8000/health
```