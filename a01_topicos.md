**🎯 MODELAGEM COMPLETA - LOJA ONLINE**

## **TABELAS E RELACIONAMENTOS:**

### **CLIENTES**
```sql
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,           -- PK, auto-incremento
    nome VARCHAR(100) NOT NULL,      -- Nome completo
    email VARCHAR(100) UNIQUE        -- Email único
);
```

### **PEDIDOS**
```sql
CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,           -- PK, auto-incremento  
    data DATE NOT NULL,              -- Data do pedido
    cliente_id INTEGER REFERENCES clientes(id)  -- FK para clientes
);
```

### **PRODUTOS**
```sql
CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,           -- PK, auto-incremento
    nome VARCHAR(100) NOT NULL,      -- Nome do produto
    preco DECIMAL(10,2) NOT NULL     -- Preço com 2 casas decimais
);
```

### **PEDIDOS_PRODUTOS (TABELA INTERMEDIÁRIA)**
```sql
CREATE TABLE pedidos_produtos (
    pedido_id INTEGER REFERENCES pedidos(id),   -- FK para pedidos
    produto_id INTEGER REFERENCES produtos(id), -- FK para produtos
    quantidade INTEGER NOT NULL,                -- Quantidade comprada
    PRIMARY KEY (pedido_id, produto_id)         -- PK composta
);
```

## **🔗 RELACIONAMENTOS:**
- **1 Cliente** pode fazer **N Pedidos** (1:N)
- **1 Pedido** pode conter **N Produtos** (N:M) ← precisa tabela intermediária
- **1 Produto** pode estar em **N Pedidos** (N:M)

## **📊 EXEMPLO DE DADOS:**
```
CLIENTES: (1, 'João Silva', 'joao@email.com')
PEDIDOS: (1, '2024-01-15', 1)
PRODUTOS: (1, 'Notebook', 2500.00), (2, 'Mouse', 50.00)
PEDIDOS_PRODUTOS: (1, 1, 1), (1, 2, 2)  -- Pedido 1 tem 1 Notebook e 2 Mouses
```

## **💡 JUSTIFICATIVA DOS TIPOS:**
- **SERIAL**: IDs auto-incrementáveis
- **VARCHAR(100)**: Nomes com limite razoável
- **DECIMAL(10,2)**: Preços até 10 dígitos, 2 decimais
- **DATE**: Apenas data, sem hora
- **INTEGER**: Quantidades inteiras

**✅ MODELO PRONTO PARA IMPLEMENTAÇÃO!**
