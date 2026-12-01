<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="tituloPagina" value="Novo projeto" scope="request" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <h1 class="pagina__titulo">Novo projeto</h1>
    </div>

    <jsp:include page="mensagens.jsp" />

    <form class="form form--largo" action="cadastroProjeto" method="post">
        <div class="campo">
            <label class="campo__rotulo" for="titulo">Título</label>
            <input class="controle" type="text" id="titulo" name="titulo" maxlength="100" required>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="descricao">Descrição</label>
            <textarea class="controle" id="descricao" name="descricao" rows="4" required></textarea>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="link">Link</label>
            <input class="controle" type="text" inputmode="url" id="link" name="link" maxlength="250" placeholder="github.com/usuario/projeto" required>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="tecnologias">Tecnologias</label>
            <input class="controle" type="text" id="tecnologias" name="tecnologias" maxlength="250" placeholder="Java, JSP, MySQL" required aria-describedby="dica-tec">
            <span class="campo__dica" id="dica-tec">Separe com vírgulas.</span>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="data">Data</label>
            <input class="controle" type="text" id="data" name="data" maxlength="10" placeholder="dd/mm/aaaa" required>
        </div>
        <div class="acoes">
            <button class="btn btn--primario" type="submit">Cadastrar projeto</button>
            <a class="btn btn--secundario" href="listaProjeto">Ver projetos</a>
        </div>
    </form>
</div>

<jsp:include page="footer.jsp" />
