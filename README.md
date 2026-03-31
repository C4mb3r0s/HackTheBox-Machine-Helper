<div align=center>

# HTBMachines

<img src="https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white"/>
<img src="https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black"/>

Script en Bash para buscar y consultar información sobre máquinas de [Hack The Box](https://www.hackthebox.com/) directamente desde la terminal.
</div>

---

## Requisitos

- `curl`
- `js-beautify`
- `moreutils` (para el comando `sponge`)

## Instalación

```bash
git clone https://github.com/C4mb3r0s/HackTheBox-Machine-Helper.git
cd HTBMachines
chmod +x htbmachines.sh
```

## Uso

```bash
./htbmachines.sh [opciones]
```

## Opciones

| Opción | Descripción | Ejemplo |
|--------|-------------|---------|
| `-u` | Descargar o actualizar los archivos necesarios | `./htbmachines.sh -u` |
| `-m <nombre>` | Buscar una máquina por su nombre | `./htbmachines.sh -m Lame` |
| `-i <ip>` | Buscar una máquina por dirección IP | `./htbmachines.sh -i 10.10.10.3` |
| `-y <nombre>` | Obtener el link de resolución (YouTube) de una máquina | `./htbmachines.sh -y Lame` |
| `-o <sistema>` | Buscar máquinas por sistema operativo | `./htbmachines.sh -o Linux` |
| `-s <skill>` | Buscar máquinas por skill/técnica | `./htbmachines.sh -s "SQL Injection"` |
| `-d <dificultad>` | Buscar máquinas por dificultad | `./htbmachines.sh -d Fácil` |
| `-h` | Mostrar el panel de ayuda | `./htbmachines.sh -h` |

### Valores válidos para `-d`

- `Fácil`
- `Media`
- `Difícil`
- `Insane`

### Combinación de opciones

Se pueden combinar `-d` y `-o` para filtrar máquinas por dificultad **y** sistema operativo al mismo tiempo:

```bash
./htbmachines.sh -d Fácil -o Linux
```

## Ejemplos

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
