use escola;

-- passo 1
insert into matriculas (aluno_id, turma_id) values
(1, 7),
(2, 7),
(3, 7),
(4, 7),
(5, 8),
(6, 8),
(7, 8),
(8, 9),
(9, 9),
(10, 9);

insert into notas (matricula_id, nota) values
(21, 8.5),
(22, 5.2),
(23, 7.0),
(24, 9.4),
(25, 4.8),
(26, 6.0),
(27, 7.9),
(28, 3.5),
(29, 8.1),
(30, 6.8);

-- passo 2
set sql_safe_updates = 0;

update notas
set nota = nota * 10;

set sql_safe_updates = 1;

select
    c.nome as curso,
    t.ano as ano_turma,
    p.nome as professor
from turmas t
inner join cursos c on t.curso_id = c.id
inner join professores p on t.professor_id = p.id;

select
    c.nome as curso,
    t.ano as ano_turma,
    p.nome as professor,
    a.nome as aluno
from matriculas m
inner join alunos a on m.aluno_id = a.id
inner join turmas t on m.turma_id = t.id
inner join cursos c on t.curso_id = c.id
inner join professores p on t.professor_id = p.id
where t.ano = 2025;

select
    a.nome as aluno,
    c.nome as curso,
    t.ano as ano_turma,
    n.nota
from matriculas m
inner join alunos a on m.aluno_id = a.id
inner join turmas t on m.turma_id = t.id
inner join cursos c on t.curso_id = c.id
inner join notas n on n.matricula_id = m.id;

select
    a.nome as aluno,
    c.nome as curso,
    t.ano as ano_turma,
    n.nota,
    case
        when n.nota >= 60.0 then 'Aprovado'
        else 'Reprovado'
    end as situacao
from matriculas m
inner join alunos a on m.aluno_id = a.id
inner join turmas t on m.turma_id = t.id
inner join cursos c on t.curso_id = c.id
inner join notas n on n.matricula_id = m.id;

-- passo 3
delete from notas
where matricula_id in (
    select id from matriculas where aluno_id = 5
);

delete from matriculas
where aluno_id = 5;

delete from alunos
where id = 5;