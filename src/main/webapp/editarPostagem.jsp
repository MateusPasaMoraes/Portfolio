<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="tituloPagina" value="Editar postagem" scope="request" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <h1 class="pagina__titulo">Editar postagem</h1>
    </div>

    <form class="form form--largo" action="editarPostagem" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="${postagem.id}">
        <div class="campo">
            <label class="campo__rotulo" for="titulo">Título</label>
            <input class="controle" type="text" id="titulo" name="titulo" maxlength="180" value="${fn:escapeXml(postagem.titulo)}" required>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="conteudo">Conteúdo</label>
            <textarea class="controle" id="conteudo" name="conteudo" rows="10" required>${fn:escapeXml(postagem.conteudo)}</textarea>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="imagem">Trocar imagem</label>
            <c:if test="${not empty postagem.imagem}">
                <div class="imagem-atual">
                    <img src="${fn:escapeXml(postagem.imagem)}" alt="Imagem atual da postagem">
                    <p>Imagem atual. Envie outro arquivo para substituir.</p>
                </div>
            </c:if>
            <input class="controle" type="file" id="imagem" name="imagem" accept=".jpg,.jpeg,.png,.gif">
        </div>
        <div class="acoes">
            <button class="btn btn--primario" type="submit">Salvar alterações</button>
            <a class="btn btn--secundario" href="minhasPostagens">Cancelar</a>
        </div>
    </form>
</div>

<jsp:include page="footer.jsp" />
