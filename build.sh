#!/bin/bash
# filepath: build_and_copy_resources.sh

# Caminho para a pasta de recursos conforme sua estrutura original
RESOURCE_DIR="src/edu/wisc/cs/will/FOPC_MLN_ILP_Parser"
# Caminho para o .jar gerado (ajuste conforme o nome do seu projeto)
JAR_PATH="target/$(ls target | grep '.jar$' | head -n1)"

# 1. Gera o .jar com Maven
mvn clean package

# 2. Verifica se o .jar foi criado
if [ ! -f "$JAR_PATH" ]; then
  echo "Arquivo .jar não encontrado em $JAR_PATH"
  exit 1
fi

# 3. Copia os arquivos da pasta de recursos para dentro do .jar
for file in "$RESOURCE_DIR"/*; do
  if [ -f "$file" ]; then
    jar uf "$JAR_PATH" -C src edu/wisc/cs/will/FOPC_MLN_ILP_Parser/$(basename "$file")
  fi
done

echo "Arquivos copiados para o .jar com sucesso!"