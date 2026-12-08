// RBAC (P3): la pagina le pregunta a Prolog que puede hacer el usuario.
// Aqui no hay nombres ni roles escritos: todo llega de Prolog.
// Cada boton protegido dice en data-permiso el permiso que necesita.
const selectorUsuario = document.getElementById("usuario");
const resumenPermisos = document.getElementById("rbac-resumen");

function aplicarPermisos(permisos) {
  document.querySelectorAll("[data-permiso]").forEach(boton => {
    boton.disabled = !permisos.includes(boton.dataset.permiso);
  });
  // si la pestaña abierta quedo apagada, se pasa al mapa
  const activa = document.querySelector(".tab.active");
  if (activa && activa.disabled && permisos.includes("ver")) irAVista("map");
}

async function mostrarPermisos() {
  aplicarPermisos([]); // mientras Prolog no conteste, todo apagado
  const elegido = selectorUsuario.value;
  try {
    const res = await fetch("/rbac/permisos?usuario=" + encodeURIComponent(elegido));
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const datos = await res.json();
    if (elegido !== selectorUsuario.value) return;
    resumenPermisos.textContent = `${datos.usuario} puede: ${datos.permisos.join(", ")}`;
    aplicarPermisos(datos.permisos);
  } catch (e) {
    console.error(e);
    resumenPermisos.textContent = "No se pudo preguntar a Prolog.";
  }
}

async function cargarUsuarios() {
  try {
    const res = await fetch("/rbac/usuarios");
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const usuarios = await res.json();
    selectorUsuario.replaceChildren(
      ...usuarios.map(u => new Option(`${u.usuario} (${u.rol})`, u.usuario))
    );
    await mostrarPermisos();
  } catch (e) {
    console.error(e);
    aplicarPermisos([]);
    resumenPermisos.textContent = "No se pudo preguntar a Prolog.";
  }
}

selectorUsuario.addEventListener("change", mostrarPermisos);
cargarUsuarios();
