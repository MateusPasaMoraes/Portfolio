<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="tituloPagina" value="Sobre o site" scope="request" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <h1 class="pagina__titulo">Sobre o site</h1>
    </div>

    <div class="leitura">
        <p class="leitura__abertura">
            Este portfólio nasceu na disciplina de Programação I do Ensino Médio Integrado em Informática
            do IFC Campus Videira. Ele reúne os projetos da turma e um mural de notícias e artigos.
        </p>

        <section class="leitura__bloco">
            <h2>O que você encontra aqui</h2>
            <ul class="lista-simples">
                <li><strong>Notícias e artigos</strong><span>Publicações escritas por quem tem conta no site, abertas para todo mundo ler.</span></li>
                <li><strong>Projetos</strong><span>Cadastro dos trabalhos com descrição, link, tecnologias e data. Disponível depois de entrar.</span></li>
                <li><strong>Minhas postagens</strong><span>Você escreve, edita e exclui suas próprias publicações.</span></li>
            </ul>
        </section>

        <section class="leitura__bloco">
            <h2>Sobre quem fez</h2>
            <p>
                Conte aqui quem você é, o que gosta de programar e o que quer aprender nos próximos meses.
                Troque este parágrafo pelo seu texto.
            </p>
        </section>
    </div>
</div>

<jsp:include page="footer.jsp" />
