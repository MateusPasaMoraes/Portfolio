<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- Cabeçalho e rodapé entram automaticamente (jsp-property-group de /WEB-INF/* no web.xml). --%>
<div class="wrap erro">
    <h1 class="erro__titulo">Não encontramos essa página</h1>
    <p class="erro__texto">O endereço pode ter mudado ou ter sido digitado errado. Volte ao início ou veja as publicações mais recentes.</p>
    <div class="acoes">
        <a class="btn btn--primario" href="${pageContext.request.contextPath}/">Voltar ao início</a>
        <a class="btn btn--secundario" href="${pageContext.request.contextPath}/postagens">Ver notícias e artigos</a>
    </div>
</div>
