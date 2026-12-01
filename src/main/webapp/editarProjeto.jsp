<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="tituloPagina" value="Editar projeto" scope="request" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <h1 class="pagina__titulo">Editar projeto</h1>
    </div>

    <form class="form form--largo" action="editarProjeto" method="post">
        <input type="hidden" id="id" name="id" value="${fn:escapeXml(id)}">
        <div class="campo">
            <label class="campo__rotulo" for="titulo">Título</label>
            <input class="controle" type="text" id="titulo" name="titulo" maxlength="100" value="${fn:escapeXml(titulo)}" required>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="descricao">Descrição</label>
            <textarea class="controle" id="descricao" name="descricao" rows="4" required>${fn:escapeXml(descricao)}</textarea>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="link">Link</label>
            <input class="controle" type="text" inputmode="url" id="link" name="link" maxlength="250" value="${fn:escapeXml(link)}" required>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="tecnologias">Tecnologias</label>
            <input class="controle" type="text" id="tecnologias" name="tecnologias" maxlength="250" value="${fn:escapeXml(tecnologias)}" required aria-describedby="dica-tec">
            <span class="campo__dica" id="dica-tec">Separe com vírgulas.</span>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="data">Data</label>
            <input class="controle" type="text" id="data" name="data" maxlength="10" value="${fn:escapeXml(data_criacao)}" placeholder="dd/mm/aaaa" required>
        </div>
        <div class="acoes">
            <button class="btn btn--primario" type="submit">Salvar alterações</button>
            <a class="btn btn--secundario" href="listaProjeto">Cancelar</a>
        </div>
    </form>
</div>

<jsp:include page="footer.jsp" />
