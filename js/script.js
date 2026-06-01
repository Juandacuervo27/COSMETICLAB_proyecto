// ==========================================================================
// CONTROLADOR LOGICO DE INTERFACES - COSMETICLAB
// ==========================================================================

document.addEventListener('DOMContentLoaded', () => {

    // 1. CAPTURA DE COMPONENTES DEL DOM
    const btnOpenLogin = document.getElementById('btn-open-login');
    const navInicio = document.getElementById('nav-inicio');
    const navLogo = document.getElementById('nav-logo');
    
    const viewHome = document.getElementById('view-home');
    const viewLogin = document.getElementById('view-login');

    // 2. LOGICA DE INTERCAMBIO DE PANTALLAS
    const enableLoginView = (event) => {
        event.preventDefault();
        // Oculta el Home y muestra la interfaz del Login
        viewHome.classList.add('hide-view');
        viewLogin.classList.remove('hide-view');
        
        // Quita la línea de estado activo visual del menú Inicio
        navInicio.classList.remove('active');
    };

    const enableHomeView = (event) => {
        event.preventDefault();
        // Oculta el Login y regresa a la visualización del Home
        viewLogin.classList.add('hide-view');
        viewHome.classList.remove('hide-view');
        
        // Restablece el estado activo al botón de Inicio
        navInicio.classList.add('active');
    };

    // Asignación de oyentes de eventos a los gatillos de navegación
    btnOpenLogin.addEventListener('click', enableLoginView);
    navInicio.addEventListener('click', enableHomeView);
    navLogo.addEventListener('click', enableHomeView);


    // 3. COMPORTAMIENTO INTERACTIVO DEL FORMULARIO DE LOGIN
    const btnTogglePassword = document.getElementById('btn-toggle-pwd');
    const passwordInput = document.getElementById('password');

    btnTogglePassword.addEventListener('click', () => {
        // Intercambia dinámicamente el tipo de entrada del input de contraseña
        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            btnTogglePassword.textContent = '🔒'; // Cambia el icono opcionalmente
        } else {
            passwordInput.type = 'password';
            btnTogglePassword.textContent = '👁️';
        }
    });

    // Captura de envío de credenciales
    const loginForm = document.getElementById('form-login-element');
    loginForm.addEventListener('submit', (event) => {
        event.preventDefault(); // Detiene el refresco automático de la página
        
        const emailValue = document.getElementById('email').value;
        
        // Alerta de confirmación de sesión funcional
        alert(`¡Bienvenido de nuevo a CosmeticLAB!\nSesión iniciada correctamente con: ${emailValue}`);
        
        // Retorno automático controlado al Home tras autenticarse con éxito
        viewLogin.classList.add('hide-view');
        viewHome.classList.remove('hide-view');
        navInicio.classList.add('active');
        
        loginForm.reset(); // Resetea las cajas de texto limpiando los datos
    });
});