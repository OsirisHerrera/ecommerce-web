const loginForm = document.getElementById('loginForm');
const loginMessage = document.getElementById('loginMessage');
const togglePassword = document.querySelector('.toggle-password');
const passwordInput = loginForm.querySelector('input[name="password"]');

// Mostrar / ocultar contraseña
togglePassword.addEventListener('click', () => {
    if (passwordInput.type === 'password') passwordInput.type = 'text';
    else passwordInput.type = 'password';
});

// Login
loginForm.addEventListener('submit', async (e) => {
    e.preventDefault();
    const formData = new FormData(loginForm);
    const data = Object.fromEntries(formData.entries());

    try {
        const res = await fetch('/api/login', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
        });
        const result = await res.json();

        if (result.success) {
            loginMessage.style.color = 'green';
            loginMessage.textContent = '¡Login exitoso!';
            localStorage.setItem('usuario_id', result.user.id);
            setTimeout(() => { window.location.href = 'productos.html'; }, 1000);
        } else {
            loginMessage.style.color = 'red';
            loginMessage.textContent = result.message;
        }
    } catch (err) {
        loginMessage.style.color = 'red';
        loginMessage.textContent = 'Error al conectarse al servidor';
        console.error(err);
    }
});
