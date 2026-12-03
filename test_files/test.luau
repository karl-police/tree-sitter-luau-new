-- A comment!

--[[
    Block comment
]]

--[=[
    Nested...
    --[==[
        comments!
    ]==]
]=]



local foo
local foo = "bar"
print(1, 2, 3)
print(
    nil,
    true, false,
    1,
    "text",
    foo,
    {}, {1,2,3,4},
    { entry1 = "value1" }, { ["space text"] = "value" },
    math.random(),
    game.Workspace:GetDescendants(),
    game.Workspace.Baseplate:GetDescendants()
)

function func() end
local function func() end
function func()
end
function func(...)
    return ...
end
function func(p1, p2)
    local test = "test"
    return p1, p2
end

do
    print(foo)
end

while (false) do print(foo) end

repeat
    print("test")
until false

for i=0,1,5 do end
for k,v in pairs({}) do end
for k,v in {} do end

for k,v in {} do
    if false then break end
    if false then continue end
end

if (math.random() > 0.5) then end
if (math.random() < 0.5) then end

--

local foo: unknown
local foo: customType
local foo: (unknown | never) & string
local foo = 0 :: number
local foo: number = 0 :: number
local foo = (0 :: number)
local foo = if true then 0 else 1
const foo = ""
local foo, bar

function func(p1: number, ...) end
function func(p1: number, ...): string end
function func(p1: customType, ...) end
function func<T, U>(p1: T, p2: U) end
const function func() end

function func(p1: number, ...) return end
function func() return; end
function func(): (number, ...string) return 1, "str" end


function func() end

@native function func() end

@[native, deprecated { reason = "test", use = "foo()" }]
function func() end

function func(self) end

func()
foo.func()
string.match("123", "%d+")

func<<>>(foo)
func<<string>>(foo)
func<<string, number>>(foo)
func<<>>()<<>>()
local foo = func<<string>>() < 5
local foo = func<<Foo>>
foo["bar"]<<Foo>>()
local foo = foo.bar<<Foo>>.bar2

;(func)();
;(print)();
;(foo.foo2.func)();


type Foo = "Bar"
type Foo = Bar
type Foo = unknown
type Foo<T> = unknown
type Foo<T,V> = unknown
type Foo = (p1: string) -> ()
type Foo = (number, p2: number, ...string) -> unknown
type Foo_tbl = {
    read [typeof("field1")]: string,
    write field2: string
}
type Foo = { x: number, y: string }
type Foo = { x: number, y: string, } -- trailing


export --[[open]] class CTest --extends CBase
    public X: number
    --private _privateField: number

    function new()

    end

    function method1(self) print(self) end
end

class.isinstance()