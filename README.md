<div align="center">

# 🎯 HTBMachines

<img src="https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white"/>
<img src="https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black"/>
<img src="https://img.shields.io/badge/HackTheBox-9FEF00?style=for-the-badge&logo=hackthebox&logoColor=black"/>

**Script en Bash para buscar y consultar información sobre máquinas de [Hack The Box](https://www.hackthebox.com/) directamente desde la terminal.**

</div>

---

### 📸 Preview

```
[+] Opciones:
     -u -> Actualizar los archivos necesarios
     -m -> Buscar una maquina por su nombre
     -i -> Buscar una maquina por IP
     -y -> Buscar por link de resolución de la máquina
     -o -> Buscar máquina por sistema operativo
     -s -> Buscar por skill
     -d -> Buscar por la dificultad de la máquina {Fácil, Media, Difícil, Insane}
     -h -> Mostrar este panel de ayuda
```

---

## ⚡ Características

- 🎨 Salida con colores ANSI para identificar resultados rápidamente
- 🔍 Búsqueda por nombre, IP, sistema operativo, dificultad y skill
- 🔗 Obtención de links de resolución (YouTube) de cada máquina
- 🔄 Sistema de actualización con verificación MD5 para detectar cambios
- 🪶 Ligero — solo requiere `curl`, `js-beautify` y `sponge`

---

## 🚀 Uso

```bash
git clone https://github.com/C4mb3r0s/HackTheBox-Machine-Helper.git
cd HTBMachines
chmod +x htbmachines.sh
./htbmachines.sh [opciones]
```

---

## 🛠️ Requisitos

| Herramienta | Descripción |
|-------------|-------------|
| `bash` | Intérprete de shell |
| `curl` | Descarga del archivo de máquinas |
| `js-beautify` | Formateado del bundle JavaScript |
| `moreutils` | Proporciona el comando `sponge` |

---

## 📋 Opciones

| Opción | Descripción | Ejemplo |
|--------|-------------|---------|
| `-u` | Descargar o actualizar los archivos necesarios | `./htbmachines.sh -u` |
| `-m <nombre>` | Buscar una máquina por su nombre | `./htbmachines.sh -m Lame` |
| `-i <ip>` | Buscar una máquina por dirección IP | `./htbmachines.sh -i 10.10.10.3` |
| `-y <nombre>` | Obtener el link de resolución (YouTube) | `./htbmachines.sh -y Lame` |
| `-o <sistema>` | Buscar máquinas por sistema operativo | `./htbmachines.sh -o Linux` |
| `-s <skill>` | Buscar máquinas por skill/técnica | `./htbmachines.sh -s "SQL Injection"` |
| `-d <dificultad>` | Buscar máquinas por dificultad | `./htbmachines.sh -d Fácil` |
| `-h` | Mostrar el panel de ayuda | `./htbmachines.sh -h` |

### Valores válidos para `-d`

- `Fácil`
- `Media`
- `Difícil`
- `Insane`

### 🔗 Combinación de opciones

Se pueden combinar `-d` y `-o` para filtrar máquinas por dificultad **y** sistema operativo al mismo tiempo:

```bash
./htbmachines.sh -d Fácil -o Linux
```

---

## 💡 Ejemplos

```bash
# Actualizar la base de datos de máquinas
./htbmachines.sh -u

# Buscar información de la máquina "Blue"
./htbmachines.sh -m Blue

# Buscar la máquina con IP 10.10.10.40
./htbmachines.sh -i 10.10.10.40

# Obtener el link de resolución de "Shocker"
./htbmachines.sh -y Shocker

# Listar máquinas de dificultad Insane en Windows
./htbmachines.sh -d Insane -o Windows

# Buscar máquinas relacionadas con Buffer Overflow
./htbmachines.sh -s "Buffer Overflow"
```

---

## 📁 Estructura

```
HTBMachines/
├── htbmachines.sh   # Script principal
└── bundle.js        # Base de datos de máquinas (generado con -u)
```

---

## ⚠️ Aviso legal

Este script es de uso **educativo**. Úsalo únicamente con máquinas de HTB a las que tengas acceso legítimo.

---

## 👤 Autor

<div align="center">

**Eduardo Camberos**

[![GitHub](https://img.shields.io/badge/GitHub-C4mb3r0s-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/C4mb3r0s)

</div>
