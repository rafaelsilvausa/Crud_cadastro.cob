       IDENTIFICATION DIVISION.
       PROGRAM-ID. CADASTRO-PESSOAS.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       EXEC SQL
           INCLUDE SQLCA
       END-EXEC.

      * Variáveis para conexão
       01  WS-DB-NAME        PIC X(30) VALUE "cadastro_db".
       01  WS-DB-USER        PIC X(30) VALUE "root".
       01  WS-DB-PASS        PIC X(30) VALUE "senha".

      * Variáveis da tabela
       01  WS-ID             PIC 9(5).
       01  WS-NOME           PIC X(100).
       01  WS-CPF            PIC X(14).
       01  WS-DATA-NASC      PIC X(10).
       01  WS-EMAIL          PIC X(150).
       01  WS-TELEFONE       PIC X(20).

       PROCEDURE DIVISION.

       MAIN-SECTION.

           PERFORM CONECTAR-BANCO
           PERFORM INSERIR-PESSOA
           PERFORM CONSULTAR-PESSOA
      *     PERFORM DESCONECTAR-BANCO

           STOP RUN.

       CONECTAR-BANCO.
           EXEC SQL
               CONNECT TO :WS-DB-NAME
               USER :WS-DB-USER
               USING :WS-DB-PASS
           END-EXEC.

           IF SQLCODE NOT = 0
               DISPLAY "ERRO AO CONECTAR: " SQLCODE
               STOP RUN
           END-IF.

           DISPLAY "CONECTADO COM SUCESSO.".

       INSERIR-PESSOA.

           DISPLAY "Digite o Nome: "
           ACCEPT WS-NOME

           DISPLAY "Digite o CPF: "
           ACCEPT WS-CPF

           DISPLAY "Data Nascimento (YYYY-MM-DD): "
           ACCEPT WS-DATA-NASC

           DISPLAY "Email: "
           ACCEPT WS-EMAIL

           DISPLAY "Telefone: "
           ACCEPT WS-TELEFONE

           EXEC SQL
               INSERT INTO pessoas
               (nome, cpf, data_nascimento, email, telefone)
               VALUES
               (:WS-NOME, :WS-CPF, :WS-DATA-NASC, :WS-EMAIL, 
               :WS-TELEFONE)
           END-EXEC.

           IF SQLCODE = 0
               DISPLAY "REGISTRO INSERIDO COM SUCESSO."
           ELSE
               DISPLAY "ERRO AO INSERIR: " SQLCODE
           END-IF.

       CONSULTAR-PESSOA.

           DISPLAY "Digite o CPF para consulta: "
           ACCEPT WS-CPF

           EXEC SQL
               SELECT id, nome, email, telefone
               INTO :WS-ID, :WS-NOME, :WS-EMAIL, :WS-TELEFONE
               FROM pessoas
               WHERE cpf = :WS-CPF
           END-EXEC.

           IF SQLCODE = 0
               DISPLAY "ID: " WS-ID
               DISPLAY "Nome: " WS-NOME
               DISPLAY "Email: " WS-EMAIL
               DISPLAY "Telefone: " WS-TELEFONE
           ELSE
               DISPLAY "Registro não encontrado."
           END-IF.

      *DESCONECTAR-BANCO.
      *     EXEC SQL
      *        DISCONNECT ALL
      *    END-EXEC.

      *     DISPLAY "DESCONECTADO.".