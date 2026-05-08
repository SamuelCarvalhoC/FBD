create schema if not exists MMO;
set search.path to MMO;

create table conta(
    id serial primary key --criação da id da conta
    usernome varchar(15) unique, --criação do nome com unique para que não se repita
    email varchar(50) unique,   --igualmente para o e-mail
    data_criacao int, 
    telefone varchar(11) null,  --null pois o telefone é opcional
    constraint fk_id_personagem foreign key(id_personagem) references personagem(id)
)

create table reinos(
    id serial primary key --criação da id dos reinos
    nome varchar(50) unique, --nome dos reinos deve ser único
    capacidade int not null check (capacidade >= 0) --para que a capacidade não deve ser negativa  
    constraint fk_id_personagem foreign key(id_personagem) references personagem(id) --para identificar qualpersonagem pertente aquele reino
)

create table personagem(
    id serial primary key --id do personagem, deve ser linkada a conta principal
    nome varchar(20) not null, --nome do personagem como é obrigatório, not null
    nivel int check(nivel between 1 and 999), --nível, que deve estar entre 1 e 999 pois não tem como ser menor que 1
    classe varchar(20) check (casse in('Arqueiro', 'Guerreiro', 'Mago' )), --opção de classe que não pode ser diferente das existentes no jogo
    id_reino int, -- para saber qual reino aquele personagem pertence
    constraint fk_id_reino foreign key(id_reino) references reinos(id) --para linkar o id_reino ao personagem
)

create table guilda(
    id serial primary key --criação do id da guilda
    nome varchar(30) unique, --nome da guilda deve ser único
    data_fundacao timestamp default_current_timestamp, --data de fundação é dada no momento da sua criação 

)
--chave composta registro para que o mesmo personagem não entre 2x na mesma guilda
-- faz o relacionamento entre guilda e o personagem
create table registro(
    id_guilda int, --para podermos escolher qual guilda a conta irá pertencer
    id_personagem int, --para identificar qual personagem entrará na guilda
    data_registro timestamp default_current_timestamp,
    cargo varchar(15) not null,
    constraint fk_id_personagem foreign key(id_personagem) references personagem(id) --para identificar o id daquele personagem e imperdir que ele entre mais de uma vez na mesma guilda
    constraint fk_id_guilda foreign key(id_guilda) references guilda(id) 
)

create table item(
    id serial primary key  
    nome varchar(50) not null, --nome não deve ser 
    raridade varchar(20) check(raridade in('Comum', 'Raro', 'Epico')) --para garantir que os itens sejam criados nas raridades certas
)
--tabela da mochila que é uma chave composta para fazer o relacionamento do personagem com os itens que ele possui guardado
create table mochila(
    id_personagem int, --para saber de qual personagem pertence essa mochila
    id_item int, --para saber quais itenns temos na mochila
    quantidade int not null check(quantidade > 0), --para impedir que a quantidade de itens seja negativa
    primary key (id_personagem, id_item), --para ligar o id da mochila ao personagem e ao item ao mesmo tempo
    constraint fk_id_personagem foreign key(id_personagem) references personagem(id), --criação das chaves que irão fazer o link entre o item, personagem e a mochila
    constraint fk_id_item foreign key(id_item) references item(id)
    
)


