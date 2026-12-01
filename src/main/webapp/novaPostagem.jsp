<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="tituloPagina" value="Nova postagem" scope="request" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <h1 class="pagina__titulo">Nova postagem</h1>
    </div>

    <form class="form form--largo" action="novaPostagem" method="post" enctype="multipart/form-data">
        <div class="campo">
            <label class="campo__rotulo" for="titulo">Título</label>
            <input class="controle" type="text" id="titulo" name="titulo" maxlength="180" required>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="conteudo">Conteúdo</label>
            <textarea class="controle" id="conteudo" name="conteudo" rows="10" required></textarea>
        </div>
        <div class="campo">
            <label class="campo__rotulo" for="imagem">Imagem</label>
            <input class="controle" type="file" id="imagem" name="imagem" accept=".jpg,.jpeg,.png,.gif" aria-describedby="dica-imagem">
            <span class="campo__dica" id="dica-imagem">Opcional. Formatos JPG, PNG ou GIF.</span>
        </div>
        <div class="acoes">
            <button class="btn btn--primario" type="submit">Publicar</button>
            <a class="btn btn--secundario" href="minhasPostagens">Cancelar</a>
        </div>
    </form>
</div>

<jsp:include page="footer.jsp" />
