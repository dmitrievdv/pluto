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

Кратко: проста как Python, быстра как С. Большим плюсом является и то, что язык изначально разрабатывался для чего-то научного. Этим обусловлена общая парадигма языка: функции (расчеты) важнее классов (ООП-структуры).

То есть в Julia не предполагается, что методы принадлежат типам. Скорее наоборот, у функций есть различные реализации для разных методов. Такой подход позволяет на первом этапе разработки не продумывать высокоуровневые сттруктуры, а сосредоточиться на численной реализации, которую позднее можно будет обернуть в красивый интерфейс.

Более того, если функция определена для типа, для него автоматически определяются (при условии отсутствия ограничени на типы аргументов) все остальные функции, которые её используют

"""

# ╔═╡ 005a0619-55fd-4f96-b74d-aa5c04f50595
md"""
Небольшой пример
"""

# ╔═╡ 4c2614da-2075-4b03-abfe-761b550a3b3d
struct Foo
    a :: Int
    b :: Int
end

# ╔═╡ abcbce42-091d-4d96-9e33-d2a7548f428a
Base.:+(a :: Foo, b :: Foo) = Foo(a.a*a.b + b.a*b.b, a.b + b.b)

# ╔═╡ 101c560a-971e-428c-834a-3ff7b17521d3
Foo(1,1) + Foo(2,2)

# ╔═╡ 1b1cec7a-e48a-4b11-afff-f3950a7c9baf
md"""
Определив только один оператор + (=функция двух аргументов) для нового типа `Foo` мы сразу получили:
"""

# ╔═╡ 33acd7e5-d035-4969-a505-cede8aa4bb4c
md"""
Тот же оператор для любого числа аргументов
"""

# ╔═╡ 8d8b603a-cdc6-475f-a689-8a492498dfb4
+(Foo(1,1), Foo(2,2), Foo(3,3))

# ╔═╡ 045b04fe-81ab-4e04-be7f-e89b3f6b02e7
md"""
Сложение массивов этого типа
"""

# ╔═╡ 8fdfd7d6-888b-4b31-b440-8bcdca101e99
[Foo(1,1), Foo(2,2)] + [Foo(3,3), Foo(4,4)]

# ╔═╡ 15507b6d-0166-45df-886c-27030ddc83da
md"""
Сумму элементов массива
"""

# ╔═╡ 7d9cee96-4674-44b4-a696-b792299b47d2
sum([Foo(1,1), Foo(2,2), Foo(3,3)])

# ╔═╡ ba7ef1cc-0da5-4b33-9b6d-ce51fb3cf2af
md"""
## Оcновы
Подробная документация здесь: [https://docs.julialang.org/en/v1/manual/strings/](https://docs.julialang.org/en/v1/manual/strings/)
### Переменные
"""

# ╔═╡ 9efa0d59-2674-4f7d-9779-42f313f36ef8
x = 10

# ╔═╡ 5f5deeef-ea89-4578-b093-a1efca8aaa75
x + 1.0

# ╔═╡ 656dbec9-0d63-40d0-aad4-503457b5f1ff
md"""
Тип переменной не статичен. Однако, лучше так не делать, так как это может замедлять код
"""

# ╔═╡ 62672915-c346-4081-98e0-cf32e5e45a49
begin # begin .... end позволяет выполнять многострочные выражения
y = 1
println(y, " :: ", typeof(y)) 
y = "Hello!"
println(y, " :: ", typeof(y)) 
end

# ╔═╡ 254d86d9-3209-4c62-8eef-8609c833af53
md"""
Julia поддерживает юникод, поэтому это вполне валидный код
"""

# ╔═╡ d9940de8-fcbd-4a8b-b840-ea4e56116368
begin
🦖 = 1
🌴 = 2
🦖 + 🌴
end

# ╔═╡ a235a7e2-613c-4fb4-8edb-e9fcc7e6bb0b
md"""
Символы юникода можно ввести в интерпретатор через обратный слэш 

```julia
\:t-rex: + TAB # 🦖
```

Так же можно делать внутри vscode, с уcтановленным расширением Julia
"""

# ╔═╡ 1ce456f7-8df5-46c2-a34d-daa73b72d27c
md"""
Так как имена переменных не могут начинаться с цифр, при умножении на число можно не писать `*`
"""

# ╔═╡ 9e7d3ae5-ff3e-43c8-b4ab-e2418a70f6fc
2π

# ╔═╡ 6f14c8d5-9fb8-4f6d-a5c9-e74fcb0ac541
md"""
Со скобками тоже работает
"""

# ╔═╡ 2569d27f-f27f-4552-87a0-b93b9f10b38a
2(π + 1)

# ╔═╡ c3b931d7-ebeb-4328-aafc-428a0df27f46
md"""
### Числа
"""

# ╔═╡ 3593c6d5-1384-4e50-89b2-21362806d451
md"""
#### Целые
"""

# ╔═╡ e6d96987-6b45-4615-81f9-909016bfcddc
Int8, UInt8, Int16, UInt16, Int32, UInt32, Int64, UInt64, Int128, UInt128, Bool

# ╔═╡ 63f02025-fe36-47b5-9235-3b0150d50ef9
Int

# ╔═╡ 2c661a8f-d09d-486f-935e-44a4d7ec2afe
BigInt(typemax(UInt128))*1000

# ╔═╡ 0f328b17-f643-4476-b20a-8847faa6dfa5
md"""
#### Не целые
"""

# ╔═╡ 1cd61120-ffc6-4f5b-9707-8fb586c664ea
Float16, Float32, Float64

# ╔═╡ 3903aa77-1965-4f1b-b84c-b20b95ebe15f
Float

# ╔═╡ 278345fa-a082-4fd8-8a59-948336834997
typeof(1.1)

# ╔═╡ 5e6f8082-3b4a-40a0-9016-a485f0610382
BigFloat(1.1)

# ╔═╡ 72c115b2-cd3c-4a4b-ae3b-2d2f36cb12d4
BigFloat("1.1")

# ╔═╡ d1a59ad6-d8c9-470c-92ef-ff3135a9476b
BigFloat(1) + big"0.1"

# ╔═╡ e1102a8d-84b7-470e-b674-9272f8d9b145

BigFloat(1, precision = 256) + BigFloat("0.1", precision = 256)

# ╔═╡ 0dd163d0-667a-4f84-b666-b5c1dbf3fce9
md"""
#### Комплексные
"""

# ╔═╡ 9eba4d01-3101-4c30-bb12-0facf200e855
z = 1 + 2im

# ╔═╡ 8b1ac527-3087-46bc-a825-10f5062c15a0
real(z), imag(z)

# ╔═╡ 0bb77ceb-435e-4f2b-87ba-3ee500db2950
md"""
#### Рациональные
"""

# ╔═╡ d943beb6-b5ca-40f2-bd06-e736dbff04be
q = 1//2

# ╔═╡ 96814a70-c85b-46cd-ac0c-34aa213f51f2
typeof(q)

# ╔═╡ 6d90e39a-d5e1-409f-b3a0-f1f365afba0d
numerator(q), denominator(q)

# ╔═╡ 83762dd5-2a9e-4482-9e93-9e7a47acac27
qz = 1//2 + 2im//3

# ╔═╡ 9abf6876-2040-4fd0-a942-071d898985e3
typeof(qz)

# ╔═╡ 8d21c7a8-526b-4e4f-80cd-7e5a0f9f29cd
1//2 + 2//3im

# ╔═╡ 8158e809-2d4e-4c92-9e50-e389e18c8b53
md"""
### Арифметика
"""

# ╔═╡ cd36bd73-6ba0-4f89-b50d-ffff5aeb0b3e
1+2

# ╔═╡ d2616d05-21db-4d11-be56-622e630a53cc
1*2

# ╔═╡ 88ba6de9-157c-4441-923a-287e6d3e1ef0
-1

# ╔═╡ a2f7e3bb-273b-472b-88b8-23117f60e625
+1

# ╔═╡ 40e6ed98-6397-48fb-9f55-4dac91bf0342
3 / 2

# ╔═╡ 13890547-3d1f-454b-8f28-62bdde06da22
3 \ 6 # деление "наоборот" 

# ╔═╡ d1b1440a-7339-4849-ae04-34114dd63daf
6 / 3 == 3 \ 6

# ╔═╡ f92f2912-4105-48ec-b385-fbdc75131d3b
md"""
Особый тип -- рациональные числа
"""

# ╔═╡ 24d88fd5-7c79-48b8-8d69-eaac0343f5e3
3 // 2 # НЕ целочисленное деление

# ╔═╡ 66770401-fec0-4a58-b4fc-d1ebb380221e
typeof(3//2)

# ╔═╡ a2809079-ef13-4b2e-9eed-4beafb3adeb8
md"""
Целочисленное деление
"""

# ╔═╡ 61121154-65ee-4f47-bc0f-8dab258545ae
7 ÷ 3 # целочисленное деление (\div)

# ╔═╡ a3436731-03b9-4c73-ae05-cdf9368af562
md"""
Остаток
"""

# ╔═╡ 04d8ac10-02fb-48dc-b3f2-0f2323cc5115
7 % 3

# ╔═╡ 928df157-0d7a-4452-897f-fa1d07db9025
-5 % 3

# ╔═╡ 9e307f13-d2fa-4a09-9da1-5c8afac973a4
rem(-5, 3) # то же что -5 % 3

# ╔═╡ b924e234-ef28-4ffb-91b8-3f58897faec4
mod(-5, 3)

# ╔═╡ 9a488bca-f576-49ca-aca7-7e703e8d623c
md"""
### Строки
"""

# ╔═╡ 24f92a7b-c9ae-46ff-8b44-3a4d76eb0a32
s = "Hello"*" world!"

# ╔═╡ 67e34166-fb03-43d0-8ac7-4aa29d8df544
s^3

# ╔═╡ 318ec5ef-ee69-4b22-86f5-8ab3e3c066be
s[3]

# ╔═╡ be864525-ad46-44d7-9175-a5614f0e7152
s2 = "🦖 🌴"

# ╔═╡ 495604c5-8fef-4855-87af-6cb675b24e29
s2[3]

# ╔═╡ 82e246f3-7a22-4b33-8218-63b90ffc48ab
s2[5]

# ╔═╡ fadeb03b-958e-4c28-93b4-5668abfd9906
x1 = 1.5

# ╔═╡ 5f82d7a1-e305-4e3c-931c-fb039b30106f
s3 = "x1 = $x1"

# ╔═╡ f81c7d74-0294-4657-a44c-4317561181af
s4 = """
Очень
длинная
строка \
...
"""

# ╔═╡ caefe288-def2-4277-90b1-c10f76f06d19
print(s4)

# ╔═╡ deb0b006-0dc3-456a-825b-cffb113ae1fa
md"""
## Условия, циклы
"""

# ╔═╡ e6128384-f3a8-4896-a769-b64080377e5e
for i = 1:5
	if i > 2
		println(i)
	elseif i > 1
		println(-i)
	else
		println("start")
	end
end

# ╔═╡ 153c8bc3-ace9-4828-856c-09ecb3416cc0
begin
	local i = 0 # некоторый каприз Pluto (пространства имён)
	while i < 5
		println(i)
		i += 1
	end
end

# ╔═╡ bd6e8e9c-9b53-45f3-b843-84f2353ce706
md"""
## Массивы
"""

# ╔═╡ 2db91770-1b28-4cdb-a47a-74a00d547ca3
A = [1,2,3]

# ╔═╡ 5c4869b5-66ed-4cb7-bcb8-a8cddd2b5478
M = [1 2 3; 4 5 6; 7 8 9]

# ╔═╡ 99240c83-c083-47b5-a201-fef742e3e42a
A + A

# ╔═╡ 25990e05-9280-4d31-b91b-19c14b79ff91
M*A

# ╔═╡ aac4ca30-b598-4eaa-b31d-a148ec078e1c
M*M

# ╔═╡ 81d08b86-abf2-4f3a-b846-4dd738e9f920
times2(x) = 2x

# ╔═╡ 4e0c2355-7e0f-47e2-95af-94e162a02ea3
times2.(A)

# ╔═╡ f5835dfb-bf4c-45fc-99d7-2bb063c3b1c9
(*).(2, A)

# ╔═╡ f716b0db-b4fe-4527-b396-eb004ab09ea8
(*).(A, A)

# ╔═╡ 2e0e58d0-fb72-43ef-822f-8861e15af5b4
(*).(A, Ref(A))

# ╔═╡ 22e1b04d-a0a8-47cc-bbd8-a04d2250ea25
zeros(3)

# ╔═╡ 4b86f720-c08e-4b5c-a7c6-2eb5601780b4
zeros(3,4)

# ╔═╡ 5aafcf54-ebdd-4b4a-b4d6-d3978d4bfa64
zeros(1,2,3)

# ╔═╡ ff336585-bed5-4c98-ba4e-bbd4ae05affb
fill(1.0, 1,2,3)

# ╔═╡ c7de7c27-4525-464e-a23f-cb94fd445d75
B = [k*3*3 + j*3 + i for i = 1:3, j=0:2, k=0:2]

# ╔═╡ d2610f28-5281-4275-b829-1ad4968a8b3f
B[:]

# ╔═╡ 18f00f2c-f5cc-4d97-bd99-f3478757f96a
B[1:2, 1:2, 1]

# ╔═╡ d0c5bb3d-6fe9-4b6f-acac-ae2f52816fb7
reshape(B, (3,9))

# ╔═╡ d68f570f-89e1-4f2d-ac61-6c26db0b53b5
push!(A, 4)

# ╔═╡ decc4796-690d-491c-bab7-cad1c824044a
append!(A, A)

# ╔═╡ 9096f1ec-32fe-4ab1-8a26-27f50ce93d28
vcat(A, A)

# ╔═╡ 44080d67-96de-41a1-b88d-ffa9227740d4
hcat(A, A)

# ╔═╡ d5078495-5492-459e-89aa-c9596b9e6100
md"""
### Функции
"""

# ╔═╡ ef4fe61b-9487-444a-ac94-0a3350b3d36e
function f(x, y)
	x + y
end

# ╔═╡ deca25bb-d793-45e4-bd6c-846e23492d33
md"""
по умолчанию возвращается результат последнего выражения, но можно было и написать 

```julia
return x + y
```
"""

# ╔═╡ c953f955-f555-4342-b1fb-41fce93d55f9
md"""
Передача "по ссылке"
"""

# ╔═╡ 5fc32134-9a32-4fe9-8a23-d4adfbd1c609
begin
x_arr = [1, 2]; y_2 = 3
function g(x, y)
	x[1] = 42
	y += 1
	return y
end
g(x_arr, y_2)
end

# ╔═╡ 7a9f48ed-24b6-4b0c-aca9-db171aa96404
x_arr, y_2

# ╔═╡ 71bfe669-6488-45de-b7fd-3ab2a9694153
md"""
`y += 1` не модифицирует значение переменной, так как это новая декларация внутри функции
"""

# ╔═╡ 66a35284-630a-45d4-aaed-8ace9ddd86aa
md"""
Принято называть функции, меняющие свои аргументы, добавляя восклицательный знак в конце. Меняющийся аргумент обычно идет первым. То есть более правильно было бы написать
```julia
function g!(x, y)
	x[1] = 42
	y += 1
	return y
end
```
"""

# ╔═╡ b6cef726-8cdc-4801-8613-64f95ebd3fdf
md"""
Перегрузка:
"""

# ╔═╡ 8bfa9129-34c0-44c4-9680-367536d84c1e
f(x, y, z) = x + y + z

# ╔═╡ cb3abf5e-92d5-452c-856d-2e89c71f4c4e
md"""
Явное указание типа:
"""

# ╔═╡ be631877-2df3-487b-99be-434d7b00cb41
f(x :: Int, y :: Int) = x*y

# ╔═╡ 7b923930-03d4-4693-b27e-79af003827e4
md"""
Использование "абстрактного типа" `Real`
"""

# ╔═╡ 2d4a27f7-9a3c-42c9-a82d-bfcfb7d6fe2f
f(x :: Real, y :: Int) = x^y

# ╔═╡ 2caf0b55-af4b-4c82-888f-68052a8309ea
md"""
### Произвольное число аргументов
"""

# ╔═╡ 022f1c8c-b527-4758-9817-39add8084a68
f(args...) = sum(args)

# ╔═╡ 1e73bdcb-a818-482e-9318-278aa8948f4e
md"""
Может быть удобно, если нужно изменить поведение функции с большим количеством аргументов в зависимости от типа
"""

# ╔═╡ 7c5f8110-6be2-4c25-91d3-fd06a041b461
f(z :: Pair, args...) = z.first + z.second*im + f(args...)

# ╔═╡ 897833d8-58fc-47db-a846-c11a6295a034
f(x, z :: Pair, args...) = f(x, z.first + z.second * im, args...)

# ╔═╡ 1c8c2bf3-274c-4dff-acd1-52e0f7e9efb5
f(1, 2)

# ╔═╡ b8651bce-eee7-42f8-b570-00ff250f1c37
f(3.0, 2), f(3,2)

# ╔═╡ 59c44c61-dc02-496d-9766-dc51a24ecbe6
f(2.0, 3)

# ╔═╡ 6a608375-4484-4de6-9d9c-d899e4ba66ea
f(1,2,3,4)

# ╔═╡ 85d2b33d-6219-4cb6-a2cd-70b057b486f9
f(-1 + 2im, 2, 3, 4)

# ╔═╡ 0cc88b9e-8f75-4130-ba99-75a350edc82b
f(Pair(-1,2),2,3,4)

# ╔═╡ 917d981a-966a-4707-80d0-e28ef23b395f
f(2, Pair(-1,2), 3, 4)

# ╔═╡ f52f0bf9-7cba-42c9-b259-cc9cf54435ea
md"""
### Опциональные аргументы
"""

# ╔═╡ df318419-d954-4e49-9eb1-d66524e52379
f2(x, y = 1) = x*y

# ╔═╡ a729f74e-fda2-4abe-90a1-ddfb38540bf9
f2(2), f(2, 2)

# ╔═╡ e7ec1419-77e5-4605-a5c2-4f7c260865b5
md"""
Немного другой подтип опциональных аргументов -- keyword arguments
"""

# ╔═╡ 06fc214f-3536-4c21-8853-9b1c5219d2f2
f3(x; y = 1, z = 1) = x*y*z

# ╔═╡ c9b2d9fc-e527-4bb4-b707-fb56b338871e
f3(2; y = 1, z = 2)

# ╔═╡ dacf5a1c-14b8-4c00-b0c9-f09e40449b1c
f4(x; a = 0, kwargs...) = f3(x; kwargs...) + a

# ╔═╡ 3a1a854d-80b0-4c47-b6a6-3c5bcbfff3cc
f4(2; a = -10, y = 1, z = 2)

# ╔═╡ 30fd3cfe-ac48-4cc1-85ad-521fd4f2333d
md"""
### Безымянные функции
"""

# ╔═╡ 496ae67c-a692-46b3-9af9-7af27d2def68
md"""
На примере функции `map(f :: Function, A :: Array)`, которая применяет `f` к `A` поэлементно 
"""

# ╔═╡ 850fd09e-a450-458b-a870-e838ca709bdd
map(x -> x^2, [1,2,3,4])

# ╔═╡ afa9bc58-6a44-42ef-a093-e9ae69226b0d
md"""
Несколько аргументов на примере `foldl(f :: Function, A :: Array) = f(A[1], f(A[2], f(A[3], ...))` 
"""

# ╔═╡ 3dd3f02b-8b65-4ed1-b568-ed3a89dbe024
foldl((x,y) -> y^x, [1,2,3,4]) # 4^(3^(2^1)) = 4^9

# ╔═╡ 474e82d7-8b1b-4d73-b161-81fde84ccc73
md"""
### Блок do ... end
"""

# ╔═╡ 32e98dbf-793e-48b0-8800-cda066519859
map(x -> begin
			if x > 0
				return x^2
			else
				return -x
			end
end, [-1,-2,3,4])

# ╔═╡ 0f09f6aa-6346-48ec-bf21-44afc3a5bf6c
md"""
Плохо читаемо.
"""

# ╔═╡ 88d5e6fa-64e9-4895-8875-ac60008c4c26
map([-1, -2, 3, 4]) do x
	if x > 0
		return x^2
	else
		return -x
	end
end

# ╔═╡ 6283681c-ebc6-4881-a91c-eafdd897f081
md"""
Читается лучше. Особенно удобно для записи в файл/чтения из файла

```julia
first_line = open("example.file", "r") do io
	first_line = readline(io)
end
```
"""

# ╔═╡ 4c696ba5-0a13-4669-abe0-b352745c1053
md"""
## Типы
"""

# ╔═╡ 81b1e32e-4c58-4583-92fe-030669a8ad62
md"""
### Абстрактные типы

Не типы, а скорее их объединения. На примере чисел:

```
Number  (Abstract Type)
├─ Complex
└─ Real  (Abstract Type)
   ├─ AbstractFloat  (Abstract Type)
   │  ├─ Float16
   │  ├─ Float32
   │  ├─ Float64
   │  └─ BigFloat
   ├─ Integer  (Abstract Type)
   │  ├─ Bool
   │  ├─ Signed  (Abstract Type)
   │  │  ├─ Int8
   │  │  ├─ Int16
   │  │  ├─ Int32
   │  │  ├─ Int64
   │  │  ├─ Int128
   │  │  └─ BigInt
   │  └─ Unsigned  (Abstract Type)
   │     ├─ UInt8
   │     ├─ UInt16
   │     ├─ UInt32
   │     ├─ UInt64
   │     └─ UInt128
   ├─ Rational
   └─ AbstractIrrational  (Abstract Type)
      └─ Irrational
```

Реализация этой иерархии:

```julia
abstract type Number end
abstract type Real          <: Number end
abstract type AbstractFloat <: Real end
abstract type Integer       <: Real end
abstract type Signed        <: Integer end
abstract type Unsigned      <: Integer end
```

Любой тип (абстрактный или нет) принадлежит абстрактному типу `Any`

Оператор `<:` проверяет, принадлежит ли тип абстрактному типу
"""

# ╔═╡ c6a8e9af-06bb-4ad0-b930-da390e5308fc
Int <: Real

# ╔═╡ 1426ce47-8564-4d78-bc57-0483fe9ac603
Int <: AbstractFloat

# ╔═╡ 97296500-ce63-411d-8fcc-842cba887340
md"""
`Int` -- конкретный тип, `Integer` -- абстрактный
"""

# ╔═╡ 60e82f77-9974-441d-9b2d-4f4c51b9c69d
Signed <: Int

# ╔═╡ 2da9e463-263b-4533-91a9-87191708525d
Signed >: Int

# ╔═╡ a21e1ffb-7567-4a75-8da1-5b117053b0b8
Signed <: Integer

# ╔═╡ bf51d68d-2748-407b-8d26-d8a7a77c78d0
md"""
Абстрактные типы нужны для ограничивания аргументов функций (как мы уже делали выше).
"""

# ╔═╡ e24289e8-8f74-46de-b71f-a7c443c58830
md"""
#### Union

Особый абстрактный тип
"""

# ╔═╡ 1336fc1e-08f5-4069-ae64-13a20e534ec5
String <: Union{Int, String}

# ╔═╡ 0f9b31da-9d11-41c1-8949-9d09ba2f3549
Int <: Union{Int, String}

# ╔═╡ f72c1524-f954-4da6-b196-03bb7385b5b0
Float64 <: Union{Int, String}

# ╔═╡ 13a945f8-d037-42ff-a585-05899cf375b3
md"""
### Структуры (обычные типы)
"""

# ╔═╡ 397f6589-03ba-4eea-85f9-ee63e0112cd6
struct FooBar
    bar
    baz::Int
    qux::Float64
end

# ╔═╡ 78de889a-e981-4b39-a12a-776405b606bf
md"""
У любой структуры сразу есть конструктор -- простое перечисление всех её полей
"""

# ╔═╡ 1e291fd9-4f23-4eca-94bb-c5867dc246ff
foo = FooBar("Hi!", 3, 4.5)

# ╔═╡ 1d46b089-610f-43df-898c-17cd207a6417
foo.baz

# ╔═╡ 382aa36e-0810-45bc-bb9e-796df3a90f95
md"""
По умолчанию изменять поля типа нельзя. Если очень надо, пишем `mutable`
"""

# ╔═╡ e01d5e6b-8da6-448d-a66e-5864647f6b75
mutable struct MutableFooBar
	bar
	baz :: Int
	qux :: Float64
end

# ╔═╡ 85edf32f-4826-41c1-9c7e-1f76ea3f5ac2
mut_foo = MutableFooBar("Hi!", 3, 4.5)

# ╔═╡ 0a0d3d26-299c-400a-a157-c105d6725ea9
mut_foo.baz = 2

# ╔═╡ 3c025dde-1844-4467-833d-392660ff10ad
md"""
Для лучшей производительности лучше избегать `mutable`. Тогда компилятору легче выделить память.

Но как компилятору выделить память под FooBar, если тип `FooBar.bar <: Any`?

Никак. Поэтому такого тоже желательно избегать. Но что если мы хотим, чтобы была возможность иметь разные типы у FooBar.bar?
"""

# ╔═╡ b6c4aae5-e5ae-4886-80ce-ae0034548a68
struct ParametricFooBar{T}
	bar :: T
	baz :: Int
	qux :: Float64
end

# ╔═╡ c132f4b3-5fca-476f-ac39-ecf8ffa036a5
par_foo_str = ParametricFooBar("Hi!", 3, 4.5)

# ╔═╡ b60a45ac-b878-4a69-904a-9e07476473dd
md"""
Разница в том, что теперь мы создали не один тип, а целое множество
"""

# ╔═╡ e2e6da6b-ad0f-4ef8-80d1-335a6b01d8cd
par_foo_float = ParametricFooBar(1.0, 3, 4.5)

# ╔═╡ 7a4f257c-9efc-4fdd-bff3-aaf1196a5d3b
md"""
и, например, тип `ParametricFooBar{Float64}` имеет вполне конкретный размер в памяти.
"""

# ╔═╡ 85cfd80d-3778-40ef-941f-1ce7266d6450
sizeof(ParametricFooBar{Float64})

# ╔═╡ 1e82e7c4-2af4-4f08-affe-a6e05405986e
ParametricFooBar{Float64} <: ParametricFooBar

# ╔═╡ cc87fa5a-28da-4a63-b5b4-819441336717
ParametricFooBar{Int} <: ParametricFooBar{Real}

# ╔═╡ 30fbae6c-be6c-427e-b8d3-e43bf93b67cf
md"""
Можно ещё писать так
"""

# ╔═╡ 4ac0ee28-fbbc-4932-a9b8-53a6d8828c04
ParametricFooBar{Int} <: ParametricFooBar{<:Real}

# ╔═╡ 00d7a87b-e51d-4fc2-bb7f-34580a9065f1
md"""
что есть сокращение от
"""

# ╔═╡ 8867a075-46ad-4383-a098-ebd2bd8349dc
ParametricFooBar{Int} <: ParametricFooBar{T} where T <: Real

# ╔═╡ afbdf7f6-77a0-408e-ab50-4d26f7044a96
md"""
Ключевое слово `where` создает особый тип `UnionAll`, чем-то похожий на `Union`. Тип `ParametricFooBar` это на самом деле `ParametricFooBar{T} where T` (`<: Any` не пишется)
"""

# ╔═╡ 0fd0bacd-fa0b-4880-b6e3-c42c4a5847de
md"""
# Компиляция

Julia использует JIT -- Just In Time compilation. То есть во время одной сессии интерпретатора или когда запускается скрипт функции компилируются только при их вызове в первый раз. Из-за этого первый вызов функции может быть существенно медленнее последующих. 

Также это означает, что если написать очень большой скрипт, с большим количеством расчетов и не обернуть его в функцию он будет работать очень медленно. Потому что никогда не скомпилируется.

C этим аспектом связан и главный минус Julia -- тяжелые пакеты и функции (например графика) могут исполняться первый раз достаточно долго. Но, в последних версиях эта проблема стала значительно меньше засчет прекомпиляции функций из пакетов.
"""

# ╔═╡ 69005c71-8dc8-4bde-a323-82a09ec50f93
md"""
# Общие парадигмы разработки на Julia

1. Оборачиваем всё в функции. Программа -- вызов какой-то функции в интепретаторе

2. Работать стоит внутри сессии интерпретатора. Тогда функции не будут перекомпилироваться. Но в случае расчетов дольше 10 минут это и не особо важно, так как время компиляции скорее всего значительно меньше

3. Cначала делаем расчеты на уровне чисел, затем добавляем интерфейсы с помощью типов

5. Не ограничиваем типы аргументов функции без надобности

"""

# ╔═╡ bc8a94fb-faf8-4d38-8367-336c57b29859
md"""
# Итог и небольшой пример
"""

# ╔═╡ 6cfd436e-59d2-46df-a6b9-afe724d757d6
calc_kepler_orbital_period(a, m1, m2) = 2π*√(a^3/(6.67e-11*(m1+m2)))

# ╔═╡ 5c09fc2b-f54c-46c0-9824-dd5ce4332ac8
abstract type Body end

# ╔═╡ a8303ff2-dad5-488a-8a83-ab437e5881f8
struct Star{T} <: Body
	mass :: T
end

# ╔═╡ 7a996cac-ec8a-4e24-bc56-e304d20ad8ff
calc_kepler_orbital_period(a, b1 :: Body, b2 :: Body) = calc_kepler_orbital_period(a, b1.mass, b2.mass)

# ╔═╡ a25f516e-39b9-4986-baec-da420089436d
struct Planet{T} <: Body
	mass :: T
	star :: Star
end

# ╔═╡ 4d491b26-971c-4431-9bfe-6f8542738e82
calc_kepler_orbital_period(a, p :: Planet) = calc_kepler_orbital_period(a, p, p.star)

# ╔═╡ d45df6b4-01c0-4c38-bda5-5ed78607f33c
sun = Star(2e30)

# ╔═╡ 38ab6503-d187-4b0f-86d9-ef7e289ace5a
earth = Planet(6e24, sun)

# ╔═╡ e952feed-769c-403e-8d40-fadb321373e9
calc_kepler_orbital_period(1.5e11, earth)

# ╔═╡ b24abc69-a1fa-4a59-a962-685b3b1dd34a
md"""
Скрипт целиком

```julia
calc_kepler_orbital_period(a, m1, m2) = 2π*√(a^3/(6.67e-11*(m1+m2)))

abstract type Body end

calc_kepler_orbital_period(a, b1 :: Body, b2 :: Body) = calc_kepler_orbital_period(a, b1.mass, b2.mass)

struct Star{T} <: Body
	mass :: T
end

struct Planet{T} <: Body
	mass :: T
	star :: Star
end

calc_kepler_orbital_period(a, p :: Planet) = calc_kepler_orbital_period(a, p, p.star)

sun = Star(2e30)

earth = Planet(6e24, sun)

calc_kepler_orbital_period(1.5e11, earth)
```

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
# ╟─e5719e92-ced1-11f0-9010-b1edeb94e527
# ╟─c9c5636b-acc3-4fd3-af7f-ce8b3f662aa2
# ╟─400cd225-dfe4-4767-92d6-1d35ff0dd20b
# ╟─005a0619-55fd-4f96-b74d-aa5c04f50595
# ╠═4c2614da-2075-4b03-abfe-761b550a3b3d
# ╠═abcbce42-091d-4d96-9e33-d2a7548f428a
# ╠═101c560a-971e-428c-834a-3ff7b17521d3
# ╟─1b1cec7a-e48a-4b11-afff-f3950a7c9baf
# ╟─33acd7e5-d035-4969-a505-cede8aa4bb4c
# ╠═8d8b603a-cdc6-475f-a689-8a492498dfb4
# ╟─045b04fe-81ab-4e04-be7f-e89b3f6b02e7
# ╠═8fdfd7d6-888b-4b31-b440-8bcdca101e99
# ╟─15507b6d-0166-45df-886c-27030ddc83da
# ╠═7d9cee96-4674-44b4-a696-b792299b47d2
# ╠═ba7ef1cc-0da5-4b33-9b6d-ce51fb3cf2af
# ╠═9efa0d59-2674-4f7d-9779-42f313f36ef8
# ╠═5f5deeef-ea89-4578-b093-a1efca8aaa75
# ╟─656dbec9-0d63-40d0-aad4-503457b5f1ff
# ╠═62672915-c346-4081-98e0-cf32e5e45a49
# ╠═254d86d9-3209-4c62-8eef-8609c833af53
# ╠═d9940de8-fcbd-4a8b-b840-ea4e56116368
# ╟─a235a7e2-613c-4fb4-8edb-e9fcc7e6bb0b
# ╟─1ce456f7-8df5-46c2-a34d-daa73b72d27c
# ╠═9e7d3ae5-ff3e-43c8-b4ab-e2418a70f6fc
# ╟─6f14c8d5-9fb8-4f6d-a5c9-e74fcb0ac541
# ╠═2569d27f-f27f-4552-87a0-b93b9f10b38a
# ╟─c3b931d7-ebeb-4328-aafc-428a0df27f46
# ╟─3593c6d5-1384-4e50-89b2-21362806d451
# ╠═e6d96987-6b45-4615-81f9-909016bfcddc
# ╠═63f02025-fe36-47b5-9235-3b0150d50ef9
# ╠═2c661a8f-d09d-486f-935e-44a4d7ec2afe
# ╟─0f328b17-f643-4476-b20a-8847faa6dfa5
# ╠═1cd61120-ffc6-4f5b-9707-8fb586c664ea
# ╠═3903aa77-1965-4f1b-b84c-b20b95ebe15f
# ╠═278345fa-a082-4fd8-8a59-948336834997
# ╠═5e6f8082-3b4a-40a0-9016-a485f0610382
# ╠═72c115b2-cd3c-4a4b-ae3b-2d2f36cb12d4
# ╠═d1a59ad6-d8c9-470c-92ef-ff3135a9476b
# ╠═e1102a8d-84b7-470e-b674-9272f8d9b145
# ╟─0dd163d0-667a-4f84-b666-b5c1dbf3fce9
# ╠═9eba4d01-3101-4c30-bb12-0facf200e855
# ╠═8b1ac527-3087-46bc-a825-10f5062c15a0
# ╟─0bb77ceb-435e-4f2b-87ba-3ee500db2950
# ╠═d943beb6-b5ca-40f2-bd06-e736dbff04be
# ╠═96814a70-c85b-46cd-ac0c-34aa213f51f2
# ╠═6d90e39a-d5e1-409f-b3a0-f1f365afba0d
# ╠═83762dd5-2a9e-4482-9e93-9e7a47acac27
# ╠═9abf6876-2040-4fd0-a942-071d898985e3
# ╠═8d21c7a8-526b-4e4f-80cd-7e5a0f9f29cd
# ╟─8158e809-2d4e-4c92-9e50-e389e18c8b53
# ╠═cd36bd73-6ba0-4f89-b50d-ffff5aeb0b3e
# ╠═d2616d05-21db-4d11-be56-622e630a53cc
# ╠═88ba6de9-157c-4441-923a-287e6d3e1ef0
# ╠═a2f7e3bb-273b-472b-88b8-23117f60e625
# ╠═40e6ed98-6397-48fb-9f55-4dac91bf0342
# ╠═13890547-3d1f-454b-8f28-62bdde06da22
# ╠═d1b1440a-7339-4849-ae04-34114dd63daf
# ╟─f92f2912-4105-48ec-b385-fbdc75131d3b
# ╠═24d88fd5-7c79-48b8-8d69-eaac0343f5e3
# ╠═66770401-fec0-4a58-b4fc-d1ebb380221e
# ╟─a2809079-ef13-4b2e-9eed-4beafb3adeb8
# ╠═61121154-65ee-4f47-bc0f-8dab258545ae
# ╟─a3436731-03b9-4c73-ae05-cdf9368af562
# ╠═04d8ac10-02fb-48dc-b3f2-0f2323cc5115
# ╠═928df157-0d7a-4452-897f-fa1d07db9025
# ╠═9e307f13-d2fa-4a09-9da1-5c8afac973a4
# ╠═b924e234-ef28-4ffb-91b8-3f58897faec4
# ╟─9a488bca-f576-49ca-aca7-7e703e8d623c
# ╠═24f92a7b-c9ae-46ff-8b44-3a4d76eb0a32
# ╠═67e34166-fb03-43d0-8ac7-4aa29d8df544
# ╠═318ec5ef-ee69-4b22-86f5-8ab3e3c066be
# ╠═be864525-ad46-44d7-9175-a5614f0e7152
# ╠═495604c5-8fef-4855-87af-6cb675b24e29
# ╠═82e246f3-7a22-4b33-8218-63b90ffc48ab
# ╠═fadeb03b-958e-4c28-93b4-5668abfd9906
# ╠═5f82d7a1-e305-4e3c-931c-fb039b30106f
# ╠═f81c7d74-0294-4657-a44c-4317561181af
# ╠═caefe288-def2-4277-90b1-c10f76f06d19
# ╠═deb0b006-0dc3-456a-825b-cffb113ae1fa
# ╠═e6128384-f3a8-4896-a769-b64080377e5e
# ╠═153c8bc3-ace9-4828-856c-09ecb3416cc0
# ╠═bd6e8e9c-9b53-45f3-b843-84f2353ce706
# ╠═2db91770-1b28-4cdb-a47a-74a00d547ca3
# ╠═5c4869b5-66ed-4cb7-bcb8-a8cddd2b5478
# ╠═99240c83-c083-47b5-a201-fef742e3e42a
# ╠═25990e05-9280-4d31-b91b-19c14b79ff91
# ╠═aac4ca30-b598-4eaa-b31d-a148ec078e1c
# ╠═81d08b86-abf2-4f3a-b846-4dd738e9f920
# ╠═4e0c2355-7e0f-47e2-95af-94e162a02ea3
# ╠═f5835dfb-bf4c-45fc-99d7-2bb063c3b1c9
# ╠═f716b0db-b4fe-4527-b396-eb004ab09ea8
# ╠═2e0e58d0-fb72-43ef-822f-8861e15af5b4
# ╠═22e1b04d-a0a8-47cc-bbd8-a04d2250ea25
# ╠═4b86f720-c08e-4b5c-a7c6-2eb5601780b4
# ╠═5aafcf54-ebdd-4b4a-b4d6-d3978d4bfa64
# ╠═ff336585-bed5-4c98-ba4e-bbd4ae05affb
# ╠═c7de7c27-4525-464e-a23f-cb94fd445d75
# ╠═d2610f28-5281-4275-b829-1ad4968a8b3f
# ╠═18f00f2c-f5cc-4d97-bd99-f3478757f96a
# ╠═d0c5bb3d-6fe9-4b6f-acac-ae2f52816fb7
# ╠═d68f570f-89e1-4f2d-ac61-6c26db0b53b5
# ╠═decc4796-690d-491c-bab7-cad1c824044a
# ╠═9096f1ec-32fe-4ab1-8a26-27f50ce93d28
# ╠═44080d67-96de-41a1-b88d-ffa9227740d4
# ╟─d5078495-5492-459e-89aa-c9596b9e6100
# ╠═ef4fe61b-9487-444a-ac94-0a3350b3d36e
# ╟─deca25bb-d793-45e4-bd6c-846e23492d33
# ╟─c953f955-f555-4342-b1fb-41fce93d55f9
# ╠═5fc32134-9a32-4fe9-8a23-d4adfbd1c609
# ╠═7a9f48ed-24b6-4b0c-aca9-db171aa96404
# ╟─71bfe669-6488-45de-b7fd-3ab2a9694153
# ╠═66a35284-630a-45d4-aaed-8ace9ddd86aa
# ╟─b6cef726-8cdc-4801-8613-64f95ebd3fdf
# ╠═8bfa9129-34c0-44c4-9680-367536d84c1e
# ╠═1c8c2bf3-274c-4dff-acd1-52e0f7e9efb5
# ╟─cb3abf5e-92d5-452c-856d-2e89c71f4c4e
# ╠═be631877-2df3-487b-99be-434d7b00cb41
# ╠═b8651bce-eee7-42f8-b570-00ff250f1c37
# ╟─7b923930-03d4-4693-b27e-79af003827e4
# ╠═2d4a27f7-9a3c-42c9-a82d-bfcfb7d6fe2f
# ╠═59c44c61-dc02-496d-9766-dc51a24ecbe6
# ╟─2caf0b55-af4b-4c82-888f-68052a8309ea
# ╠═022f1c8c-b527-4758-9817-39add8084a68
# ╠═6a608375-4484-4de6-9d9c-d899e4ba66ea
# ╟─1e73bdcb-a818-482e-9318-278aa8948f4e
# ╠═7c5f8110-6be2-4c25-91d3-fd06a041b461
# ╠═85d2b33d-6219-4cb6-a2cd-70b057b486f9
# ╠═0cc88b9e-8f75-4130-ba99-75a350edc82b
# ╠═897833d8-58fc-47db-a846-c11a6295a034
# ╠═917d981a-966a-4707-80d0-e28ef23b395f
# ╟─f52f0bf9-7cba-42c9-b259-cc9cf54435ea
# ╠═df318419-d954-4e49-9eb1-d66524e52379
# ╠═a729f74e-fda2-4abe-90a1-ddfb38540bf9
# ╟─e7ec1419-77e5-4605-a5c2-4f7c260865b5
# ╠═06fc214f-3536-4c21-8853-9b1c5219d2f2
# ╠═c9b2d9fc-e527-4bb4-b707-fb56b338871e
# ╠═dacf5a1c-14b8-4c00-b0c9-f09e40449b1c
# ╠═3a1a854d-80b0-4c47-b6a6-3c5bcbfff3cc
# ╟─30fd3cfe-ac48-4cc1-85ad-521fd4f2333d
# ╟─496ae67c-a692-46b3-9af9-7af27d2def68
# ╠═850fd09e-a450-458b-a870-e838ca709bdd
# ╟─afa9bc58-6a44-42ef-a093-e9ae69226b0d
# ╠═3dd3f02b-8b65-4ed1-b568-ed3a89dbe024
# ╟─474e82d7-8b1b-4d73-b161-81fde84ccc73
# ╠═32e98dbf-793e-48b0-8800-cda066519859
# ╟─0f09f6aa-6346-48ec-bf21-44afc3a5bf6c
# ╠═88d5e6fa-64e9-4895-8875-ac60008c4c26
# ╟─6283681c-ebc6-4881-a91c-eafdd897f081
# ╟─4c696ba5-0a13-4669-abe0-b352745c1053
# ╟─81b1e32e-4c58-4583-92fe-030669a8ad62
# ╠═c6a8e9af-06bb-4ad0-b930-da390e5308fc
# ╠═1426ce47-8564-4d78-bc57-0483fe9ac603
# ╟─97296500-ce63-411d-8fcc-842cba887340
# ╠═60e82f77-9974-441d-9b2d-4f4c51b9c69d
# ╠═2da9e463-263b-4533-91a9-87191708525d
# ╠═a21e1ffb-7567-4a75-8da1-5b117053b0b8
# ╟─bf51d68d-2748-407b-8d26-d8a7a77c78d0
# ╠═e24289e8-8f74-46de-b71f-a7c443c58830
# ╠═1336fc1e-08f5-4069-ae64-13a20e534ec5
# ╠═0f9b31da-9d11-41c1-8949-9d09ba2f3549
# ╠═f72c1524-f954-4da6-b196-03bb7385b5b0
# ╠═13a945f8-d037-42ff-a585-05899cf375b3
# ╠═397f6589-03ba-4eea-85f9-ee63e0112cd6
# ╟─78de889a-e981-4b39-a12a-776405b606bf
# ╠═1e291fd9-4f23-4eca-94bb-c5867dc246ff
# ╠═1d46b089-610f-43df-898c-17cd207a6417
# ╟─382aa36e-0810-45bc-bb9e-796df3a90f95
# ╠═e01d5e6b-8da6-448d-a66e-5864647f6b75
# ╠═85edf32f-4826-41c1-9c7e-1f76ea3f5ac2
# ╠═0a0d3d26-299c-400a-a157-c105d6725ea9
# ╟─3c025dde-1844-4467-833d-392660ff10ad
# ╠═b6c4aae5-e5ae-4886-80ce-ae0034548a68
# ╠═c132f4b3-5fca-476f-ac39-ecf8ffa036a5
# ╟─b60a45ac-b878-4a69-904a-9e07476473dd
# ╠═e2e6da6b-ad0f-4ef8-80d1-335a6b01d8cd
# ╟─7a4f257c-9efc-4fdd-bff3-aaf1196a5d3b
# ╠═85cfd80d-3778-40ef-941f-1ce7266d6450
# ╠═1e82e7c4-2af4-4f08-affe-a6e05405986e
# ╠═cc87fa5a-28da-4a63-b5b4-819441336717
# ╠═30fbae6c-be6c-427e-b8d3-e43bf93b67cf
# ╠═4ac0ee28-fbbc-4932-a9b8-53a6d8828c04
# ╟─00d7a87b-e51d-4fc2-bb7f-34580a9065f1
# ╠═8867a075-46ad-4383-a098-ebd2bd8349dc
# ╟─afbdf7f6-77a0-408e-ab50-4d26f7044a96
# ╠═0fd0bacd-fa0b-4880-b6e3-c42c4a5847de
# ╠═69005c71-8dc8-4bde-a323-82a09ec50f93
# ╠═bc8a94fb-faf8-4d38-8367-336c57b29859
# ╠═6cfd436e-59d2-46df-a6b9-afe724d757d6
# ╠═5c09fc2b-f54c-46c0-9824-dd5ce4332ac8
# ╠═a8303ff2-dad5-488a-8a83-ab437e5881f8
# ╠═7a996cac-ec8a-4e24-bc56-e304d20ad8ff
# ╠═a25f516e-39b9-4986-baec-da420089436d
# ╠═4d491b26-971c-4431-9bfe-6f8542738e82
# ╠═d45df6b4-01c0-4c38-bda5-5ed78607f33c
# ╠═38ab6503-d187-4b0f-86d9-ef7e289ace5a
# ╠═e952feed-769c-403e-8d40-fadb321373e9
# ╠═b24abc69-a1fa-4a59-a962-685b3b1dd34a
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
