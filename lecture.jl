### A Pluto.jl notebook ###
# v0.20.21

using Markdown
using InteractiveUtils

# ╔═╡ e5719e92-ced1-11f0-9010-b1edeb94e527
md"""
# Язык программирования Julia

## Установка

Следуем инструкции по ссылке [https://julialang.org/install/]( https://julialang.org/install/)

## Запуск

Зависит от системы, можно запустить нажав на ярлык, в можно вызвать в командной строке

```bash
$ julia
```

и откроется интепретатор

```julia

               _
   _       _ _(_)_     |  Documentation: https://docs.julialang.org
  (_)     | (_) (_)    |
   _ _   _| |_  __ _   |  Type "?" for help, "]?" for Pkg help.
  | | | | | | |/ _` |  |
  | | |_| | | | (_| |  |  Version 1.12.2 (2025-11-20)
 _/ |\__'_|_|_|\__'_|  |  Official https://julialang.org release
|__/                   |


julia> 1 + 2
3

julia> ans
3
```

Выход из интепретатора: `Ctrl+D` или вызов `exit()`

Выполнение кода из файла в интерпретаторе 

```julia
julia> include("local/path/to/file/example.jl")
```

```julia
julia> include("/global/path/to/file/example.jl")
```

Запуск скрипта без входа в интерпретатор 

```
$ julia script.jl
```
"""

# ╔═╡ c9c5636b-acc3-4fd3-af7f-ce8b3f662aa2
md"""
## Pluto.jl -- аналог Jupyter

Итерактивный блокнот

### Установка

```julia
julia> import Pkg; Pkg.add("Pluto")
```

### Запуск 

```julia
julia> import Pluto; Pluto.run()

```
"""

# ╔═╡ 400cd225-dfe4-4767-92d6-1d35ff0dd20b
md"""
## Почему Julia

Кратко: проста как Python, быстра как С. Большим плюсом является и то, что яхык изначально разрабатывался для чего-то научного. Этим обусловлена общая парадигма языка: функции (расчеты) важнее какой-то ООП-подобной структуры.


"""

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.12.2"
manifest_format = "2.0"
project_hash = "71853c6197a6a7f222db0f1978c7cb232b87c5ee"

[deps]
"""

# ╔═╡ Cell order:
# ╠═e5719e92-ced1-11f0-9010-b1edeb94e527
# ╠═c9c5636b-acc3-4fd3-af7f-ce8b3f662aa2
# ╠═400cd225-dfe4-4767-92d6-1d35ff0dd20b
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
