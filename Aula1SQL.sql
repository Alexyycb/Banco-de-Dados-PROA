create database db_clinica_odontologica;
use db_clinica_odontologica;

create table tb_dentista(
	id_dentista int auto_increment primary key,
    nome_dentista varchar(100) not null,
    cro_dentista varchar(10) not null,
    telefone_dentista char(14) not null,
    endereco_dentista varchar(255) not null,
    especialidade_dentista varchar(50) not null,
    estado_civil_dentista enum("casado(a)", "solteiro(a)", "divorciado(a)", "viuvo(a)") not null,
    data_admissao_dentista date not null,
    data_nascimento_dentista date not null,
    email_dentista varchar(100) not null
    );
    
    create table tb_consulta(
    id_consulta int auto_increment primary key,
    data_hora_consulta datetime not null,
    procedimento_consulta varchar(255) not null,
    id_dentista int,
    id_paciente int
    );
    
    create table tb_sala(
    id_sala int auto_increment primary key,
    numero_sala int not null,
    tipo_sala varchar(100) not null
    );
    
    create table tb_paciente(
    id_paciente int auto_increment primary key,
    nome_paciente varchar(100) not null,
    cpf_paciente char(14) not null,
    endereco_paciente varchar(100) not null,
    telefone_paciente char(14) not null,
    genero_paciente enum("f", "m", "outro"),
    data_nascimento date not null,
    email_paciente varchar(100) not null,
    convenio_paciente varchar(150) not null,
    obs_paciente varchar(255) not null
    );
    
    
    describe tb_dentista;
    describe tb_consulta;
    describe tb_sala;
    describe tb_paciente; 
    
    select * from tb_dentista;
    select * from tb_consulta;
    select * from tb_sala;
    select * from tb_paciente;
    
    insert into tb_paciente(nome_paciente, cpf_paciente, endereco_paciente, telefone_paciente, genero_paciente, data_nascimento, email_paciente, convenio_paciente, obs_paciente) values 
    ("Maria Joaquina", "25461323143123", "Rua Cristina Pererina", "5511958692831", "f", "30-11-1988", "mariajoaquininhadocirilo@gmail.com", "Bradesco Plus Master Classe SS", "Alérgica a pobreza"),
    ("Cirilo", "25461323143123", "Rua Cristina Pereirão", "5511933692831", "m", "30-11-1989", "cirilodamariajoaquininha@gmail.com", "Não tem", "Alérgico a camarão"),
    ("Jaime", "55461323143120", "Avenica Madeiro Pererina", "5511988692831", "m", "30-11-1978", "jaime_oimenso@gmail.com", "Não tem", "Sem observações"),
    ("Valéria", "65461323143125", "Rua Cristina Pererina", "5511958592831", "f", "30-11-1980", "valeria_gatinha135@gmail.com", "Não tem", "Sem observações"),
    ("Davi", "15461323143121", "Rua Mandeirada Pererina", "5511959772831", "m", "30-11-1980", "amo_a_minha_mulher@gmail.com", "Não tem", "Sem observações"),
    ("Paulo", "85461323143127", "Rua Paloma Pererina", "5511958692001", "m", "30-11-1981", "comioc_dequemtalendo@gmail.com", "Metlife", "Sem observações"),
    ("Helena", "75461323143123", "Rua Cristina Pereira", "5511958272831", "f", "30-11-1998", "helena.carreira@gmail.com", "Seusorriso", "Sangue raro"),
    ("Marcelina", "35461323143123", "Rua Pururuca Purerina", "5511977692831", "f", "30-11-1999", "marcelinabonitinhas2@gmail.com", "Não tem", "Sem observações"),
    ("Carmem", "33461323143123", "Don Cristine Pararina", "5511958691531", "f", "30-11-2000", "carmem.pobre@gmail.com", "Não tem", "Sem observações"),
    ("Paloma", "62461323143126", "Rua Dona Mãe", "5511958092831", "outro", "30-11-1988", "coadjuvante.extraterrestre@gmail.com", "Melife", "Sem observações");
    
    insert into tb_dentista(nome_dentista, cro_dentista, telefone_dentista, endereco_dentista, especialidade_dentista, estado_civil_dentista, data_admissao_dentista, data_nascimento_dentista, email_dentista) values
    ("Thayna Mateus", "9997775867", "5511993827304", "Rua Almeida João Dório", "Cirurgião", "Casado(a)", "12-02-1560", "01-01-1530", "thaylindinha.proa@gmail.com"),
    ("Kauê Siqueira", "9327575167", "5511911822304", "Rua Almeida João Dórie", "Redondez", "Casado(a)", "22-02-1580", "01-12-1050", "reidoredondo.proa@gmail.com"),
    ("Gustavo Bozzo", "0497775867", "5511952727302", "Rua Almeida João Dória", "Radiologia", "Casado(a)", "10-02-1560", "05-01-1500", "equipedoanderson.proa@gmail.com"),
    ("Ismaiara Vieira", "2397775867", "5511988827301", "Rua Almeida João Dória", "Odontologia", "Casado(a)", "18-02-1560", "20-01-1570", "prefeita.proa@gmail.com"),
    ("Ryan Silva", "7597775867", "5511982827394", "Rua Pereira João Dório", "Cirurgião", "Solteiro(a)", "01-02-2000", "22-11-1580", "bebedogrupo.proa@gmail.com");
    
    insert into tb_sala(numero_sala, tipo_sala) values
    ("02", "Radiologia");