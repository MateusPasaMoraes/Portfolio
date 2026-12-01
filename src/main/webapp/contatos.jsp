<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="tituloPagina" value="Contatos" scope="request" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <div>
            <h1 class="pagina__titulo">Contatos</h1>
            <p class="pagina__desc">Dúvidas sobre o site, sugestões de pauta ou projetos para divulgar? Escreva para a gente.</p>
        </div>
    </div>

    <dl class="contatos">
        <div class="contatos__linha">
            <dt>E-mail</dt>
            <dd><a href="mailto:seu.email@exemplo.com">seu.email@exemplo.com</a></dd>
        </div>
        <div class="contatos__linha">
            <dt>GitHub</dt>
            <dd><a href="https://github.com/seu-usuario" target="_blank" rel="noopener noreferrer">github.com/seu-usuario</a></dd>
        </div>
        <div class="contatos__linha">
            <dt>Instituição</dt>
            <dd>Instituto Federal Catarinense, Campus Videira</dd>
        </div>
        <div class="contatos__linha">
            <dt>Curso</dt>
            <dd>Ensino Médio Integrado em Informática, disciplina de Programação I</dd>
        </div>
    </dl>
</div>

<jsp:include page="footer.jsp" />
