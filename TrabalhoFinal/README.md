# 🏨 ONEb Hotel - Sistema de Gerenciamento

Sistema web para gerenciamento de hotel com funcionalidades de cadastro de clientes, reservas, check-in/check-out e consultas.

## 📋 Pré-requisitos

- **Node.js** (versão 12 ou superior)
- **PostgreSQL** (com banco de dados `hotel_db` configurado)
- **Navegador web**

## 🚀 Como iniciar a aplicação

### 1. Configurar o Banco de Dados
- Certifique-se de que o PostgreSQL está rodando
- Execute o arquivo `TrabalhoFinal.sql` para criar as tabelas necessárias
- Verifique se o banco `hotel_db` existe com o schema `hotel_schema`

### 2. Configurar e iniciar o servidor backend

```bash
# Navegue para o diretório do backend
cd hotel-app-backend

# Instale as dependências (apenas na primeira vez)
npm install

# Inicie o servidor
node index.js
```

O servidor será iniciado na porta **3000** e você verá a mensagem: `Servidor rodando na porta 3000`

### 3. Abrir a aplicação web

Abra o arquivo `oneB.html` no seu navegador

## 🎯 Como utilizar

### 📝 **Cadastro de Clientes**
- Preencha nome, email, CPF e telefone
- Clique em "Cadastrar Cliente"
- Uma mensagem de confirmação será exibida

### 🛏️ **Reservas** 
- Selecione um quarto disponível
- Escolha o hóspede
- Defina datas de entrada e saída
- Selecione o tipo de reserva
- Clique em "Fazer Reserva"

### ✅ **Check-in**
- Selecione o hóspede para check-in

### ✅ **Check-out**
- Selecione o hóspede para check-out

### 📊 **Consultas**
- Escolha uma das opções de consulta disponíveis

## ⚙️ Configuração do Banco de Dados

O arquivo `index.js` está configurado com as seguintes credenciais padrão:
- **Usuário:** postgres
- **Senha:** 1234
- **Host:** localhost
- **Porta:** 5432
- **Banco:** hotel_db

Se suas credenciais forem diferentes, edite o arquivo `hotel-app-backend/index.js` na seção:

```javascript
const pool = new Pool({
  user: 'postgres',         // Seu usuário
  host: 'localhost',        
  database: 'hotel_db',     // Seu banco
  password: '1234',         // Sua senha
  port: 5432,              
});
```

## 📁 Estrutura do Projeto

```
TrabalhoFinal/
├── oneB.html              # Interface web principal
├── styles.css             # Estilos da aplicação
├── TrabalhoFinal.sql      # Script do banco de dados
├── README.md              # Este arquivo
└── hotel-app-backend/     # Servidor backend
    ├── index.js           # Servidor Node.js/Express
    ├── package.json       # Dependências do projeto
    └── node_modules/      # Módulos instalados
```
