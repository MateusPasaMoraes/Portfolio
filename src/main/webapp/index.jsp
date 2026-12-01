<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<div class="container livre">

    <section class="janela janela-hero" aria-labelledby="titulo">
        <h2 class="janela-barra">Início</h2>
        <div class="janela-corpo">
            <div class="row align-items-center g-4">
                <div class="col-md-8">
                    <h1 id="titulo">Seja muito bem&#8209;vindo neste site!</h1>
                    <p class="lead">
                        Um espaço para estudar, compartilhar projetos e acompanhar as novidades do mundo
                        da informática: programação, banco de dados, redes e muito mais.
                    </p>
                    <div class="d-flex flex-wrap gap-2 mt-4">
                        <a class="btn btn-destaque btn-lg" href="postagens">Ver notícias e artigos</a>
                        <a class="btn btn-contorno btn-lg" href="contatos">Fale conosco</a>
                    </div>
                </div>
                <div class="col-md-4">
                    <img class="hero-imagem" src="assets/img/cursos.png"
                         alt="Logotipo do portfólio" width="200" height="200">
                </div>
            </div>
        </div>
    </section>

    <h2>Assuntos que você encontra neste site</h2>

    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <article class="janela inativa h-100">
                <h3 class="janela-barra">Programação</h3>
                <div class="janela-corpo">
                    <span class="icone" aria-hidden="true">💻</span>
                    <p>Algoritmos, lógica e linguagens como Java, JavaScript e Python: é assim que uma ideia vira um programa que funciona.</p>
                </div>
            </article>
        </div>
        <div class="col-md-4">
            <article class="janela inativa h-100">
                <h3 class="janela-barra">Banco de dados</h3>
                <div class="janela-corpo">
                    <span class="icone" aria-hidden="true">🗄️</span>
                    <p>Os dados de um sistema ficam organizados em tabelas. Com a linguagem SQL é possível consultar, inserir e atualizar tudo isso.</p>
                </div>
            </article>
        </div>
        <div class="col-md-4">
            <article class="janela inativa h-100">
                <h3 class="janela-barra">Redes e internet</h3>
                <div class="janela-corpo">
                    <span class="icone" aria-hidden="true">🌐</span>
                    <p>Computadores conversam por meio de protocolos como HTTP e TCP/IP. É assim que uma página chega até o seu navegador.</p>
                </div>
            </article>
        </div>
    </div>

    <section class="janela inativa" aria-labelledby="sobre">
        <h2 class="janela-barra" id="sobre">Sobre a informática</h2>
        <div class="janela-corpo">
            <p>
                A informática está presente em quase tudo o que fazemos: no celular, no banco, na escola e até nos eletrodomésticos. Por trás de cada aplicativo existe um conjunto de programas, dados e equipamentos trabalhando juntos.
            </p>
            <p>
                Neste site você encontra projetos desenvolvidos pelos alunos, além de notícias e artigos sobre tecnologia. Use o menu para navegar e fique à vontade para ler, aprender e compartilhar.
            </p>
        </div>
    </section>

</div>

