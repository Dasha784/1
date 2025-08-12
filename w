<!DOCTYPE html>
<html lang="uk">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>RXD Burger Menu</title>
<style>
  body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f4f4;
  }

  .navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px 20px;
    background: rgba(0, 0, 0, 0.9);
    position: relative;
    z-index: 1000;
  }

  .logo img {
    height: 45px;
  }

  .burger {
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    width: 28px;
    height: 22px;
    cursor: pointer;
    z-index: 1101; /* чуть выше overlay */
  }

  .burger span {
    display: block;
    height: 3px;
    background: white;
    border-radius: 2px;
    transition: all 0.3s ease;
  }

  .burger.active span:nth-child(1) {
    transform: rotate(45deg) translate(5px, 5px);
    background: orange;
  }

  .burger.active span:nth-child(2) {
    opacity: 0;
  }

  .burger.active span:nth-child(3) {
    transform: rotate(-45deg) translate(6px, -6px);
    background: orange;
  }

  /* Полупрозрачный оверлей на весь экран */
  .overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100vw;
    height: 100vh;
    background: rgba(0, 0, 0, 0.8); /* 80% чёрного */
    opacity: 0;
    pointer-events: none;
    transition: opacity 0.3s ease;
    z-index: 1100;
  }

  .overlay.active {
    opacity: 1;
    pointer-events: auto;
  }

  /* Боковое меню */
  .menu {
    position: fixed;
    top: 0;
    right: -300px; /* изначально спрятано справа */
    height: 100vh;
    width: 300px;
    background: #222; /* можно сделать чуть светлее, если хочешь */
    display: flex;
    flex-direction: column;
    align-items: center;
    padding-top: 80px;
    transition: right 0.3s ease;
    z-index: 1102; /* выше overlay и бургера */
  }

  .menu.active {
    right: 0;
  }

  .menu a {
    color: white;
    text-decoration: none;
    font-size: 28px;
    margin: 30px 0;
    transition: color 0.3s ease;
    font-weight: 600;
  }

  .menu a:hover {
    color: orange;
  }
</style>
</head>
<body>

<header class="navbar">
  <div class="logo">
    <img src="logo.png" alt="RXD Logo" />
  </div>

  <div class="burger" id="burger" aria-label="Toggle menu" role="button" tabindex="0">
    <span></span>
    <span></span>
    <span></span>
  </div>
</header>

<!-- Оверлей -->
<div class="overlay" id="overlay"></div>

<!-- Меню -->
<nav class="menu" id="menu" aria-hidden="true">
  <a href="#">Головна</a>
  <a href="#">Про нас</a>
  <a href="#">Послуги</a>
  <a href="#">Контакти</a>
</nav>

<script>
  const burger = document.getElementById('burger');
  const menu = document.getElementById('menu');
  const overlay = document.getElementById('overlay');

  function toggleMenu() {
    burger.classList.toggle('active');
    menu.classList.toggle('active');
    overlay.classList.toggle('active');

    const isActive = menu.classList.contains('active');
    menu.setAttribute('aria-hidden', !isActive);
  }

  burger.addEventListener('click', () => {
    toggleMenu();
  });

  burger.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      toggleMenu();
    }
  });

  // Закрытие меню при клике на ссылки
  document.querySelectorAll('.menu a').forEach(link => {
    link.addEventListener('click', () => {
      burger.classList.remove('active');
      menu.classList.remove('active');
      overlay.classList.remove('active');
      menu.setAttribute('aria-hidden', 'true');
    });
  });

  // Закрытие меню при клике на оверлей
  overlay.addEventListener('click', () => {
    burger.classList.remove('active');
    menu.classList.remove('active');
    overlay.classList.remove('active');
    menu.setAttribute('aria-hidden', 'true');
  });
</script>

</body>
</html>
