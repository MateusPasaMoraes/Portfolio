<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    boolean logado = session.getAttribute("usuarioLogado") != null;
    String uri = request.getRequestURI();
    // Marca o item de menu da página atual
    boolean noInicio    = uri.endsWith("/index") || uri.endsWith("index.jsp") || uri.endsWith("/");
    boolean naHome      = uri.endsWith("/home") || uri.endsWith("home.jsp");
    boolean nosContatos = uri.endsWith("/contatos") || uri.endsWith("contatos.jsp");
    boolean nasNoticias = uri.endsWith("/postagens");
%>
<!doctype html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="description" content="Portfólio com projetos, notícias e artigos – IFC Campus Videira.">
        <meta name="theme-color" content="#008080">
        <title>Portfólio | Postagens e Notícias</title>

        <link rel="shortcut icon" href="assets/img/cursos.png" type="image/png">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:wght@400;500;700&family=Pixelify+Sans:wght@500;700&display=swap">
        <link rel="stylesheet" href="assets/css/bootstrap.min.css">
        <link rel="stylesheet" href="assets/css/estilos.css">

        <script src="assets/js/jquery-3.7.1.min.js" defer></script>
        <script src="assets/js/bootstrap.bundle.min.js" defer></script>
    </head>
    <body>
        <a class="pular-conteudo" href="#conteudo">Pular para o conteúdo</a>

        <header class="site-header">
            <nav class="navbar navbar-expand-lg" aria-label="Navegação principal">
                <div class="container">
                    <a class="navbar-brand" href="index">
                        <img src="assets/img/cursos.png" alt="">
                        <span>Portfólio</span>
                    </a>

                    <button class="navbar-toggler" type="button"
                            data-bs-toggle="collapse" data-bs-target="#menuPrincipal"
                            aria-controls="menuPrincipal" aria-expanded="false"
                            aria-label="Abrir ou fechar o menu">
                        <span class="navbar-toggler-icon"></span>
                    </button>

                    <div class="collapse navbar-collapse" id="menuPrincipal">
                        <ul class="navbar-nav ms-auto align-items-lg-center">
                            <% if (!logado) { %>
                                <li class="nav-item">
                                    <a class="nav-link <%= noInicio ? "active" : "" %>" <%= noInicio ? "aria-current=\"page\"" : "" %> href="index">Início</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link <%= naHome ? "active" : "" %>" <%= naHome ? "aria-current=\"page\"" : "" %> href="home">Home</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link <%= nosContatos ? "active" : "" %>" <%= nosContatos ? "aria-current=\"page\"" : "" %> href="contatos">Contatos</a>
                                </li>
                            <% } %>
                            <li class="nav-item">
                                <a class="nav-link <%= nasNoticias ? "active" : "" %>" <%= nasNoticias ? "aria-current=\"page\"" : "" %> href="postagens">Notícias e artigos</a>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" role="button"
                                   data-bs-toggle="dropdown" aria-expanded="false">
                                    Opções
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    <% if (logado) { %>
                                        <li><a class="dropdown-item" href="cadastroProjeto">Inserir projetos</a></li>
                                        <li><a class="dropdown-item" href="listaProjeto">Listar projetos</a></li>
                                        <li><hr class="dropdown-divider"></li>
                                        <li><a class="dropdown-item" href="minhasPostagens">Minhas postagens</a></li>
                                        <li><a class="dropdown-item" href="logout">Sair</a></li>
                                    <% } else { %>
                                        <li><a class="dropdown-item" href="login">Iniciar sessão</a></li>
                                    <% } %>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
        </header>

        <main id="conteudo">
