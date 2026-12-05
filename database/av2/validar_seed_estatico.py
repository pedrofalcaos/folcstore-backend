"""Validacao estatica independente do Docker; NAO substitui os testes PostgreSQL.
Executar: python database/av2/validar_seed_estatico.py
"""
from pathlib import Path
from collections import Counter, defaultdict
from decimal import Decimal
import re

BASE = Path(__file__).resolve().parent
DDL = (BASE / 'ddl.sql').read_text(encoding='utf-8')
SEED = (BASE / 'seed_dml.sql').read_text(encoding='utf-8')
EXPECTED = {
    'usuarios', 'compradores', 'artesaos', 'administradores', 'enderecos',
    'produtos', 'pedidos', 'itens_vendidos', 'avaliacoes'
}


def split_sql_csv(text):
    parts, cur, quoted, i = [], [], False, 0
    while i < len(text):
        ch = text[i]
        if ch == "'":
            cur.append(ch)
            if quoted and i + 1 < len(text) and text[i + 1] == "'":
                cur.append("'")
                i += 2
                continue
            quoted = not quoted
        elif ch == ',' and not quoted:
            parts.append(''.join(cur).strip())
            cur = []
        else:
            cur.append(ch)
        i += 1
    assert not quoted, 'String SQL nao fechada'
    parts.append(''.join(cur).strip())
    return parts


def split_values(text):
    rows, quoted, depth, start, i = [], False, 0, None, 0
    while i < len(text):
        ch = text[i]
        if ch == "'":
            if quoted and i + 1 < len(text) and text[i + 1] == "'":
                i += 2
                continue
            quoted = not quoted
        elif not quoted and ch == '(':
            if depth == 0:
                start = i + 1
            depth += 1
        elif not quoted and ch == ')':
            depth -= 1
            assert depth >= 0
            if depth == 0:
                rows.append(split_sql_csv(text[start:i]))
        i += 1
    assert depth == 0 and not quoted
    return rows


def decode(v):
    if v.upper() == 'NULL':
        return None
    if v.startswith("'") and v.endswith("'"):
        return v[1:-1].replace("''", "'")
    if re.fullmatch(r'-?\d+', v):
        return int(v)
    if re.fullmatch(r'-?\d+\.\d+', v):
        return Decimal(v)
    raise AssertionError(f'Valor nao suportado: {v}')


def parse_inserts(sql):
    result = {}
    pattern = r'INSERT INTO\s+(\w+)\s*\(([^()]*)\)\s*VALUES\s*(.*?);'
    for match in re.finditer(pattern, sql, flags=re.I | re.S):
        table, cols, values = match.groups()
        cols = [c.strip() for c in cols.split(',')]
        records = [dict(zip(cols, map(decode, fields))) for fields in split_values(values)]
        assert all(len(cols) == len(row) for row in split_values(values))
        assert table not in result, f'INSERT repetido em {table}'
        result[table] = records
    return result


def main():
    tables = set(re.findall(r'(?m)^CREATE TABLE (\w+)\s*\(', DDL))
    assert tables == EXPECTED, f'Tabelas divergentes: {tables ^ EXPECTED}'
    assert 'PRIMARY KEY (id_comprador, numerador)' in DDL
    assert 'PRIMARY KEY (id_item_vendido)' in DDL
    assert 'UNIQUE (id_pedido, id_produto)' in DDL
    assert 'UNIQUE (id_pedido)' in DDL
    assert re.search(r'\bstatus\s+VARCHAR\(30\)\s+NOT NULL', DDL)
    assert not re.search(r'\bid_endereco\b', DDL)
    assert not re.search(r'\bid_artesao\s+INTEGER', DDL.split('CREATE TABLE pedidos (')[1].split(');')[0])
    assert len(re.findall(r'CONSTRAINT\s+fk_', DDL)) == 9
    assert len(re.findall(r'CONSTRAINT\s+pk_', DDL)) == 9
    assert len(re.findall(r'CONSTRAINT\s+uq_', DDL)) == 3

    data = parse_inserts(SEED)
    assert set(data) == EXPECTED, f'INSERTs nao correspondem as tabelas: {set(data) ^ EXPECTED}'
    counts = {name: len(data[name]) for name in sorted(EXPECTED)}
    assert min(counts.values()) >= 3, counts
    assert sum(counts.values()) == 54, f'Esperados 54 registros, encontrados {counts}'

    usuarios = {r['id']: r for r in data['usuarios']}
    compras = {r['id_usuario']: r for r in data['compradores']}
    artesaos = {r['id_usuario']: r for r in data['artesaos']}
    administradores = {r['id_usuario']: r for r in data['administradores']}
    produtos = {r['id']: r for r in data['produtos']}
    pedidos = {r['id']: r for r in data['pedidos']}
    assert len(usuarios) == len(data['usuarios'])
    assert len({u['email'] for u in usuarios.values()}) == len(usuarios)
    assert all(uid in usuarios for uid in set(compras)|set(artesaos)|set(administradores))
    assert set(usuarios) == set(compras)|set(artesaos)|set(administradores), 'Usuario sem papel'
    assert 201 in compras and 201 in artesaos, 'Sobreposicao nao demonstrada'

    enderecos = {(r['id_comprador'], r['numerador']) for r in data['enderecos']}
    assert len(enderecos) == len(data['enderecos']), 'PK de Endereco duplicada'
    assert len({r['numerador'] for r in data['enderecos']}) < len(data['enderecos']), 'Seed nao exercita PK composta de Endereco'
    assert all(r['id_comprador'] in compras for r in data['enderecos'])
    assert all(r['id_artesao'] in artesaos for r in produtos.values())
    assert all(r['id_comprador'] in compras for r in pedidos.values())
    assert all(p['status'] in {'PENDENTE','CONFIRMADO','EM_PREPARACAO','ENVIADO','ENTREGUE','CANCELADO'} for p in pedidos.values())

    subtotals = defaultdict(Decimal)
    por_pedido = Counter()
    pares = set()
    ids_itens = set()
    for item in data['itens_vendidos']:
        pid, prd = item['id_pedido'], item['id_produto']
        assert pid in pedidos and prd in produtos
        assert item['id_item_vendido'] not in ids_itens, 'id_item_vendido repetido'
        ids_itens.add(item['id_item_vendido'])
        assert (pid, prd) not in pares, 'Item repetido no pedido'
        pares.add((pid, prd))
        assert item['quantidade'] > 0 and item['valor_unitario'] > 0
        por_pedido[pid] += 1
        subtotals[pid] += item['quantidade'] * item['valor_unitario']
    assert set(por_pedido) == set(pedidos), f'Pedidos sem itens: {set(pedidos)-set(por_pedido)}'
    assert all(p['valor_total'] == subtotals[pid] for pid,p in pedidos.items()), 'Valor total incorreto'

    avaliacoes = data['avaliacoes']
    assert len({a['id'] for a in avaliacoes}) == len(avaliacoes)
    assert len({a['id_pedido'] for a in avaliacoes}) == len(avaliacoes)
    assert all(a['id_pedido'] in pedidos and 1 <= a['nota'] <= 5 for a in avaliacoes)

    tp = (BASE / 'testes_povoamento.sql').read_text(encoding='utf-8')
    ti = (BASE / 'testes_integridade.sql').read_text(encoding='utf-8')
    vm = (BASE / 'verificar_modelo.sql').read_text(encoding='utf-8')
    vp = (BASE / 'verificar_povoamento.sql').read_text(encoding='utf-8')
    assert 'comprador01@example.test' in tp
    assert '1301,1003,0' in tp
    assert 'GET STACKED DIAGNOSTICS' in tp and 'GET STACKED DIAGNOSTICS' in ti
    assert 'NOT EXISTS' in vp and '201' in vp
    assert 'PRIMARY KEY (id_comprador, numerador)' in vm

    print('VALIDACAO ESTATICA PASSOU - MODELO REVISTO 9 TABELAS')
    print('Tabelas:', len(tables), '/ Registros:', sum(counts.values()))
    print('PK:', len(re.findall(r'CONSTRAINT\s+pk_', DDL)),
          '/ FK:', len(re.findall(r'CONSTRAINT\s+fk_', DDL)),
          '/ CHECK:', len(re.findall(r'CONSTRAINT\s+ck_', DDL)),
          '/ UNIQUE:', len(re.findall(r'CONSTRAINT\s+uq_', DDL)))
    print('Contagem por tabela:', counts)
    print('PKs, FKs do seed, valores dos pedidos e sobreposicao Usuario 201: OK')
    print('AVISO: NAO substitui os testes reais no PostgreSQL 17.')


if __name__ == '__main__':
    main()
