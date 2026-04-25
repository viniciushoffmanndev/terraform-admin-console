# Terraform Admin Console

Este projeto utiliza **Terraform** para gerenciar de forma automatizada usuários e grupos no **Google Workspace**, além de realizar configurações básicas no **Google Cloud Platform (GCP)**.

## 🚀 Objetivo
O objetivo deste repositório é aplicar os princípios de **Infraestrutura como Código (IaC)** para gerenciar o diretório da empresa, garantindo reprodutibilidade e controle de versão sobre as permissões e estrutura organizacional.

## 🛠 Pré-requisitos

Antes de iniciar, certifique-se de ter instalado:
- [Terraform CLI](https://www.terraform.io/downloads.html) (versão >= 1.0)
- [Google Cloud SDK](https://cloud.google.com/sdk/docs/install) (opcional, mas recomendado)
- Uma conta no Google Cloud com permissões de administrador.

## ⚙️ Configuração

### 1. Habilitação de APIs
No console do Google Cloud, certifique-se de habilitar as seguintes APIs no seu projeto:
- **Admin SDK API** (Essencial para o provedor Google Workspace)
- **Cloud Resource Manager API**

### 2. Autenticação
Este projeto utiliza uma **Service Account (Conta de Serviço)** para autenticação.

1. Crie uma Service Account no GCP.
2. Gere uma chave no formato **JSON**.
3. Salve o arquivo como `serviceaccount.json` na raiz do projeto (este arquivo **NÃO** deve ser enviado ao Git).
4. Configure a **Delegação em Nível de Domínio (Domain-Wide Delegation)** no Admin Console do Google Workspace para esta Service Account, incluindo os escopos OAuth necessários.

## 🚀 Como Executar

1. **Clone o repositório:**
   ```bash
   git clone [https://github.com/viniciushoffmanndev/terraform-admin-console.git](https://github.com/viniciushoffmanndev/terraform-admin-console.git)
   cd terraform-admin-console