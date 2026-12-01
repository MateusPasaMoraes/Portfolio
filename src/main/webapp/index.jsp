<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- Cabeçalho e rodapé entram automaticamente (include-prelude e include-coda no web.xml). --%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<section class="capa">
    <div class="wrap">
        <h1 class="capa__titulo">Projetos, notícias e artigos da turma de Informática do IFC Videira.</h1>
        <p class="capa__texto">
            Um portfólio feito na disciplina de Programação I. Aqui ficam os projetos
            desenvolvidos pela turma e as publicações da comunidade.
        </p>
    </div>
</section>

<div class="wrap">
<nav class="indice" aria-label="Neste site">
    <a class="indice__item" href="${ctx}/postagens">
        <span class="indice__nome">Notícias e artigos</span>
        <span class="indice__fio" aria-hidden="true"></span>
        <span class="indice__desc">O que a comunidade publicou</span>
    </a>
    <a class="indice__item" href="${ctx}/home">
        <span class="indice__nome">Sobre o site</span>
        <span class="indice__fio" aria-hidden="true"></span>
        <span class="indice__desc">Como o projeto funciona</span>
    </a>
    <a class="indice__item" href="${ctx}/contatos">
        <span class="indice__nome">Contatos</span>
        <span class="indice__fio" aria-hidden="true"></span>
        <span class="indice__desc">Como falar com a gente</span>
    </a>
    <c:choose>
        <c:when test="${not empty sessionScope.usuarioLogado}">
            <a class="indice__item" href="${ctx}/listaProjeto">
                <span class="indice__nome">Projetos</span>
                <span class="indice__fio" aria-hidden="true"></span>
                <span class="indice__desc">Cadastre e edite seus projetos</span>
            </a>
            <a class="indice__item" href="${ctx}/minhasPostagens">
                <span class="indice__nome">Minhas postagens</span>
                <span class="indice__fio" aria-hidden="true"></span>
                <span class="indice__desc">Escreva e gerencie suas publicações</span>
            </a>
        </c:when>
        <c:otherwise>
            <a class="indice__item" href="${ctx}/login">
                <span class="indice__nome">Entrar</span>
                <span class="indice__fio" aria-hidden="true"></span>
                <span class="indice__desc">Para publicar e cadastrar projetos</span>
            </a>
        </c:otherwise>
    </c:choose>
</nav>
</div>
