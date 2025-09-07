const cors = require('cors');
const express = require('express');
const bodyParser = require('body-parser');
const { Pool } = require('pg');
const app = express();

app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// Configure a conexão com o banco de dados
const pool = new Pool({
  user: 'postgres',         // Substitua pelo seu usuário do PostgreSQL
  host: 'localhost',            // ou o IP do seu servidor PostgreSQL
  database: 'hotel_db',    // Substitua pelo nome do banco de dados
  password: '1234',        // Substitua pela sua senha
  port: 5432,                   // Porta padrão do PostgreSQL
});

// Exemplo de rota para testar a conexão com o banco de dados
app.get('/', (req, res) => {
  res.send('Servidor está rodando!');
});

// Inicia o servidor
app.listen(3000, () => {
  console.log('Servidor rodando na porta 3000');
});

// Cadastro cliente
app.post('/cadastrarCliente', async (req, res) => {
  const { nome, email, cpf, telefone } = req.body;

  try {
    const query = `
        INSERT INTO hotel_schema.hospedes (nome_hosp, email_hosp, cpf_hosp, telefone_hosp)
        VALUES ($1, $2, $3, $4)
        RETURNING *;
      `;
    const values = [nome, email, cpf, telefone];
    const result = await pool.query(query, values);

    res.status(201).json({ message: 'Hospede cadastrado com sucesso!', hospede: result.rows[0] });
  } catch (error) {
    console.error('Erro ao cadastrar hospede:', error);
    res.status(500).json({ error: 'Erro ao cadastrar hospede' });
  }
});

app.get('/quartosDisponiveis', async (req, res) => {
  try {
    const query = `SELECT id_quarto FROM hotel_schema.quartos WHERE status_quarto = 'vago'`;
    const result = await pool.query(query);
    res.json(result.rows);
  } catch (error) {
    console.error('Erro ao buscar quartos disponíveis:', error);
    res.status(500).json({ error: 'Erro ao buscar quartos disponíveis' });
  }
});

app.post('/fazerReserva', async (req, res) => {
  const { quarto, hospedePrincipal, dataE, dataS, tipo_reserva } = req.body;

  try {
    const query = `
          INSERT INTO hotel_schema.reservas (
              id_quarto, 
              id_hosp, 
              data_in, 
              data_out, 
              tipo_reserva
          )
          VALUES ($1, $2, $3, $4, $5)
          RETURNING *;
      `;

    // Definindo valores na ordem correta conforme o SQL:
    const values = [
      quarto,            // $1: ID do quarto
      hospedePrincipal,  // $2: ID do hóspede selecionado
      dataE,             // $3: Data de entrada
      dataS,             // $4: Data de saída
      tipo_reserva       // $5: Tipo de reserva
    ];

    const result = await pool.query(query, values);
    res.status(201).json({ message: 'Reserva realizada com sucesso!', reserva: result.rows[0] });
  } catch (error) {
    console.error('Erro ao fazer a reserva:', error);
    res.status(500).json({ error: 'Erro ao fazer a reserva' });
  }
});


// Rota para buscar a lista de hóspedes
app.get('/hospedes', async (req, res) => {
  try {
    const result = await pool.query('SELECT id_hosp, nome_hosp FROM hotel_schema.hospedes');
    res.status(200).json(result.rows);
  } catch (error) {
    console.error('Erro ao buscar hóspedes:', error);
    res.status(500).json({ error: 'Erro ao buscar hóspedes' });
  }
});

// Rota para realizar check-in
app.post('/fazerCheckin', async (req, res) => {
  const { id_hosp } = req.body; // 'id_hosp' contém o ID do hóspede selecionado

  try {
    const updateQuery = `
          UPDATE hotel_schema.reservas 
          SET check_in = 'REALIZADO' 
          WHERE id_hosp = $1 AND check_in = 'NÃO REALIZADO'
          RETURNING *;
      `;

    const result = await pool.query(updateQuery, [id_hosp]);

    if (result.rows.length === 0) {
      return res.status(404).json({ message: 'Reserva não encontrada ou check-in já realizado.' });
    }

    res.status(200).json({ message: 'Check-in realizado com sucesso!', reserva: result.rows[0] });
  } catch (error) {
    console.error('Erro ao realizar check-in:', error);
    res.status(500).json({ error: 'Erro ao realizar check-in' });
  }
});

app.post('/fazerCheckout', async (req, res) => {
  const { hospedeCheckout } = req.body;

  try {
    const queryCheckout = `
          UPDATE hotel_schema.reservas 
          SET check_out = 'REALIZADO' 
          WHERE id_hosp = $1 AND check_out = 'NÃO REALIZADO'
          RETURNING id_quarto;
      `;

    const reservaResult = await pool.query(queryCheckout, [hospedeCheckout]);

    if (reservaResult.rows.length === 0) {
      return res.status(404).json({ message: 'Reserva não encontrada ou checkout já realizado.' });
    }

    const idQuarto = reservaResult.rows[0].id_quarto;

    const queryUpdateQuarto = `
          UPDATE hotel_schema.quartos 
          SET status_quarto = 'vago' 
          WHERE id_quarto = $1;
      `;

    await pool.query(queryUpdateQuarto, [idQuarto]);

    res.status(200).json({ message: 'Checkout realizado com sucesso!' });
  } catch (error) {
    console.error('Erro ao realizar checkout:', error);
    res.status(500).json({ error: 'Erro ao realizar checkout' });
  }
});

app.get('/consultarView', async (req, res) => {
  const { view } = req.query;

  const allowedViews = [
    'v_checkout',
    'v_quartos_reservados',
    'v_quartos_vagos',
    'v_reservas_checkin_nao_realizado',
    'v_reservas_checkin_realizado',
    'v_reservas_checkin_e_checkout_realizados'
  ];

  if (!allowedViews.includes(view)) {
    return res.status(400).json({ error: 'View não permitida.' });
  }

  try {
    const result = await pool.query(`SELECT * FROM hotel_schema.${view}`);
    const columns = result.fields.map(field => field.name); // Pega os nomes das colunas
    const rows = result.rows.map(row => Object.values(row)); // Pega os valores das linhas
    res.json({ columns, rows });
  } catch (error) {
    console.error('Erro ao consultar a view:', error);
    res.status(500).json({ error: 'Erro ao consultar a view.' });
  }
});

//http://localhost:3000 para ver se funcionou
//node C:\Users\Codey\OneDrive\Documentos\BD\TrabalhoFinal\hotel-app-backend\index.js pra rodar