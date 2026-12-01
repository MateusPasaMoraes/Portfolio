<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="tituloPagina" value="Minhas postagens" scope="request" />
<fmt:setLocale value="pt_BR" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <div>
            <h1 class="pagina__titulo">Minhas postagens</h1>
            <p class="pagina__desc">Edite ou exclua o que você já publicou.</p>
        </div>
        <a class="btn btn--primario" href="novaPostagem">Nova postagem</a>
    </div>

    <jsp:include page="mensagens.jsp" />

    <c:choose>
        <c:when test="${empty postagens}">
            <div class="vazio">
                <h2>Você ainda não publicou nada</h2>
                <p>Suas publicações aparecem aqui e também em Notícias e artigos.</p>
                <a class="btn btn--primario" href="novaPostagem">Escrever postagem</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="caixa">
                <table class="tabela">
                    <thead>
                        <tr>
                            <th scope="col">Título</th>
                            <th scope="col">Publicada em</th>
                            <th scope="col">Status</th>
                            <th scope="col"><span class="somente-leitor">Ações</span></th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="postagem" items="${postagens}">
                            <tr>
                                <td class="tabela__titulo">${fn:escapeXml(postagem.titulo)}</td>
                                <td class="tabela__data"><fmt:formatDate value="${postagem.dataPublicacao}" pattern="dd/MM/yyyy 'às' HH:mm" /></td>
                                <td><span class="status status--${fn:toLowerCase(fn:escapeXml(postagem.status))}">${fn:escapeXml(fn:toLowerCase(postagem.status))}</span></td>
                                <td class="tabela__acoes">
                                    <a class="btn btn--secundario btn--pequeno" href="editarPostagem?id=${postagem.id}">Editar</a>
                                    <form id="formExcluirPostagem${postagem.id}" action="excluirPostagem" method="post">
                                        <input type="hidden" name="id" value="${postagem.id}">
                                        <button class="btn btn--perigo-suave btn--pequeno" type="button" onclick="confirmDeletePostagem(${postagem.id})">Excluir</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<dialog class="dialogo" id="confirmDeletePostagemModal" aria-labelledby="tituloExcluirPostagem">
    <h2 id="tituloExcluirPostagem">Excluir esta postagem?</h2>
    <p>Ela some de Notícias e artigos e não dá para desfazer.</p>
    <div class="dialogo__acoes">
        <button class="btn btn--secundario" type="button" data-fechar>Cancelar</button>
        <button class="btn btn--perigo" type="button" id="confirmDeletePostagemButton">Excluir</button>
    </div>
</dialog>

<script src="assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
