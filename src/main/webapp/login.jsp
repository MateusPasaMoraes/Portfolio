<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="tituloPagina" value="Entrar" scope="request" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="entrada">
        <div>
            <h1 class="pagina__titulo">Entrar</h1>
            <p class="pagina__desc">Use o e-mail e a senha do seu cadastro.</p>

            <div class="entrada__form">
                <jsp:include page="mensagens.jsp" />

                <form class="form" action="login" method="post">
                    <div class="campo">
                        <label class="campo__rotulo" for="email">E-mail</label>
                        <input class="controle" type="email" id="email" name="email" autocomplete="email" required>
                    </div>
                    <div class="campo">
                        <label class="campo__rotulo" for="senha">Senha</label>
                        <input class="controle" type="password" id="senha" name="senha" autocomplete="current-password" required>
                    </div>
                    <div class="acoes">
                        <button class="btn btn--primario" type="submit">Entrar</button>
                    </div>
                </form>

                <p class="entrada__troca">Ainda não tem conta? <a href="cadastroUsuario">Criar usuário</a></p>
            </div>
        </div>

        <aside class="entrada__lado">
            <h2>Com uma conta você pode</h2>
            <ul>
                <li><strong>Publicar notícias e artigos</strong><span>com imagem e edição depois de publicado.</span></li>
                <li><strong>Cadastrar projetos</strong><span>com link, tecnologias e data.</span></li>
                <li><strong>Gerenciar o que é seu</strong><span>editar ou excluir suas postagens e projetos.</span></li>
            </ul>
        </aside>
    </div>
</div>

<jsp:include page="footer.jsp" />
