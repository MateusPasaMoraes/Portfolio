<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="tituloPagina" value="Notícias e artigos" scope="request" />
<fmt:setLocale value="pt_BR" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <div>
            <h1 class="pagina__titulo">Notícias e artigos</h1>
            <p class="pagina__desc">Publicações da comunidade.</p>
        </div>
        <c:if test="${not empty sessionScope.usuarioLogado}">
            <a class="btn btn--primario" href="novaPostagem">Nova postagem</a>
        </c:if>
    </div>

    <c:choose>
        <c:when test="${empty postagens}">
            <div class="vazio">
                <h2>Ainda não há publicações</h2>
                <c:choose>
                    <c:when test="${not empty sessionScope.usuarioLogado}">
                        <p>Que tal escrever a primeira?</p>
                        <a class="btn btn--primario" href="novaPostagem">Escrever postagem</a>
                    </c:when>
                    <c:otherwise>
                        <p>Entre na sua conta para publicar a primeira notícia ou artigo.</p>
                        <a class="btn btn--primario" href="login">Entrar</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:when>
        <c:otherwise>
            <div class="feed">
                <c:forEach var="postagem" items="${postagens}">
                    <article class="post">
                        <div class="post__autor">
                            <span class="avatar" aria-hidden="true">${fn:escapeXml(fn:toUpperCase(fn:substring(postagem.autorNome, 0, 1)))}</span>
                            <span class="post__nome">${fn:escapeXml(postagem.autorNome)}</span>
                            <time class="post__data" datetime="<fmt:formatDate value="${postagem.dataPublicacao}" pattern="yyyy-MM-dd'T'HH:mm" />">
                                <fmt:formatDate value="${postagem.dataPublicacao}" pattern="d 'de' MMMM 'de' yyyy" />
                            </time>
                        </div>

                        <div class="post__corpo">
                            <h2 class="post__titulo">${fn:escapeXml(postagem.titulo)}</h2>
                            <c:if test="${not empty postagem.imagem}">
                                <img class="post__imagem" src="${fn:escapeXml(postagem.imagem)}" alt="Imagem da postagem “${fn:escapeXml(postagem.titulo)}”">
                            </c:if>
                            <p class="post__texto">${fn:escapeXml(postagem.conteudo)}</p>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="footer.jsp" />
